"""全法令の読解 (期間 3): 1 回目の読解 → 二次読解 → 反証 を、法令 1 本ずつ通す。

    python3 py/full/run.py [--workers 64] [--laws 24] [--budget 1300] [--only ID ...] [--limit-laws N]

- 区分の切り出し・依頼のまとめ方・参照先の本文の添え方・各段の依頼文は期間 1 (py/survey/) と同じ。
  1 回目の読解の依頼文だけ、期間 1 の抜き取り検査で誤りだった型 (定型表現、制定時の附則の条番号) を除く 2 行を足した
- 改正附則 (suppl:<改正法令番号>) は読まない。期間 1 の標本で字数の 22% を占め、確定は 1 Mchar あたり 7 件 (本則は 67 件)
- 確定した字句の誤り (wording) は、誤りの字句を同じ法令の全文で探し、ほかの区分の同じ字句も候補にして確かめる
- 法令ごとの結果を data/full/laws/<法令ID>.json に書く。依頼に失敗した法令は書かず、再実行で続きから進む
- 応答は data/full/{read,verify,refute}/<モデル>/<法令ID>/ に保存し、同じ依頼文なら保存済みを使う
- 費用の合計が --budget (ドル) を超えたら、新しい法令を始めずに止まる
- ログ: data/full/run.log (時刻つき)、done.jsonl (法令ごとの完了)、failures.jsonl (失敗と理由)、progress.json (最新の要約)。
  再開の手順は docs/full/RUNBOOK.md
"""
import argparse
import difflib
import hashlib
import json
import random
import re
import sys
import threading
import time
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent / "pilot"))
sys.path.insert(0, str(HERE.parent / "survey"))
sys.path.insert(0, str(HERE.parent / "census"))
from openrouter import load_key  # noqa: E402
import family as F  # noqa: E402
import reading as RD  # noqa: E402
from read import label, chunks, toc, ref_context  # noqa: E402
from verify import verify_candidate  # noqa: E402
from confirm import refute  # noqa: E402
from lawctx import Law, BoundedDict  # noqa: E402

F.FILL_TITLES = True  # survey のモジュールを読み込むと False になる (期間 1 用) ので戻す

D = F.DATA / "full"
LOG = D / "run.log"            # 時刻つきの実行ログ (追記)
DONE_LOG = D / "done.jsonl"    # 法令ごとの完了記録 (追記。1 行 1 法令)
FAIL_LOG = D / "failures.jsonl"  # 失敗した法令と理由 (追記。再実行で同じ法令をやり直す)
PROGRESS = D / "progress.json"  # 最新の進捗の要約 (上書き)
_log_lock = threading.Lock()


def log(msg):
    line = f"{time.strftime('%Y-%m-%d %H:%M:%S')} {msg}"
    with _log_lock:
        print(line, flush=True)
        with LOG.open("a") as f:
            f.write(line + "\n")


def append_jsonl(path, rec):
    with _log_lock:
        with path.open("a") as f:
            f.write(json.dumps(rec, ensure_ascii=False) + "\n")
EXTRA = """- 「申請は、…申請書を…に提出してしなければならない」のように、主語を受けて動詞を省く法令の定型表現や、同じ法令・手本の法令に同じ形で繰り返し出る書き方
- 制定時の附則 (原始附則) の経過措置は、制定当時の条番号・項番号で書かれていることが多い。今の条番号と合わないことだけを理由に誤りとしない
"""
PROMPT = RD.PROMPT.replace("- 示された本文に根拠が無いもの。", EXTRA + "- 示された本文に根拠が無いもの。")
assert PROMPT != RD.PROMPT


class Breaker:
    """依頼の失敗が続くとき (API 側の障害) に、新しい法令を始めるのを止めて待つ。
    直近 60 秒に失敗した法令が LIMIT を超えたら、PAUSE 秒待ってから再開する"""
    LIMIT, PAUSE = 20, 120

    def __init__(self):
        self.times, self.lock, self.until = [], threading.Lock(), 0.0

    def hit(self):
        now = time.time()
        with self.lock:
            self.times = [t for t in self.times if now - t < 60] + [now]
            if len(self.times) > self.LIMIT and now > self.until:
                self.until = now + self.PAUSE
                self.times = []
                log(f"依頼の失敗が 60 秒に {self.LIMIT} 法令を超えたので、{self.PAUSE} 秒待つ")

    def wait(self):
        while time.time() < self.until:
            time.sleep(5)


class Spend:
    def __init__(self, budget):
        self.budget, self.total, self.lock = budget, 0.0, threading.Lock()

    def add(self, rec):
        c = ((rec or {}).get("usage") or {}).get("cost") or 0
        with self.lock:
            self.total += c

    def over(self):
        return self.total > self.budget


def parse_loose(text):
    """応答から最初の JSON の値を読む。後ろに続く文字 (2 つ目の JSON や説明文) は捨てる"""
    try:
        return RD.parse_json(text)
    except (ValueError, json.JSONDecodeError):
        i = text.find("{")
        if i < 0:
            raise
        return json.JSONDecoder().raw_decode(text[i:])[0]


# 二次読解と反証の応答も同じく読む (失敗した依頼は保存されず、再実行で依頼し直すので、取りこぼしを減らす)
import verify as _V  # noqa: E402
import confirm as _C  # noqa: E402
_V.parse_json = _C.parse_json = parse_loose
from lawctx import chat_retry_long  # noqa: E402
_V.chat = _C.chat = chat_retry_long


def ask_read(key, model, units, ns, cache, tag, tocs, ctx):
    lid = units[ns[0]]["law"]
    body = "\n".join(f"[U{n}] {label(units[n])}{('（' + units[n]['caption'] + '）') if units[n]['caption'] and not units[n]['scope'].startswith('appdx') else ''}: {units[n]['text']}" for n in ns)
    prompt = PROMPT.format(title=F.titles()[lid], toc=tocs or "(なし)", body=body, refs=ctx or "(なし)")
    h = hashlib.sha1(prompt.encode()).hexdigest()[:10]
    path = cache / f"{tag}_{h}.json"
    if path.exists():
        rec = json.loads(path.read_text())
        if rec.get("error") and rec.get("response"):
            try:
                rec["parsed"] = parse_loose(rec["response"])
                del rec["error"]
                path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
            except (ValueError, json.JSONDecodeError):
                pass
        return rec, False
    from openrouter import chat
    text, usage = chat(key, model, prompt, 16000, 900)
    rec = {"model": model, "units": ns, "usage": usage, "response": text}
    try:
        rec["parsed"] = parse_loose(text)
    except (ValueError, json.JSONDecodeError) as e:
        rec["error"] = str(e)
    path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
    return rec, True


EXTEND_TYPES = ("typo", "wrong_word", "missing_word", "extra_word")


def wrong_segment(quote, fix):
    """quote のうち fix と違う部分を、前後を足して 6 字以上にしたもの (同じ誤りを全文で探す鍵)。決まらなければ None"""
    if not fix or fix == quote:
        return None
    ops = [o for o in difflib.SequenceMatcher(None, quote, fix, autojunk=False).get_opcodes() if o[0] != "equal"]
    if not ops:
        return None
    i1, i2 = ops[0][1], ops[-1][2]
    while i2 - i1 < 6 and (i1 > 0 or i2 < len(quote)):
        i1, i2 = max(0, i1 - 1), min(len(quote), i2 + 1)
    seg = quote[i1:i2]
    # 直した後の文言にも同じ字句が入るなら (挿入だけで、前後の字句が残る場合など) 誤りの鍵にならない
    return seg if len(seg) >= 6 and seg not in fix else None


def cand_id(law, u, quote, typ):
    return "F" + hashlib.sha1(f"{law.units[u]['id']}|{quote}|{typ}".encode()).hexdigest()[:10]


def process(lid, a, key, api, by_law, spend):
    law = Law(lid, skip_amend=True)
    units = law.units
    if not units:
        return {"law": lid, "units": 0, "chars": 0, "faults": [], "items": [], "cost": 0, "errors": 0}
    m = a.reader.replace("/", "_")
    rc = D / "read" / m / lid
    vc = D / "verify" / a.verifier.replace("/", "_") / lid
    fc = D / "refute" / a.refuter.replace("/", "_") / lid
    for c in (rc, vc, fc):
        c.mkdir(parents=True, exist_ok=True)
    tocs = toc(units, lid)
    errors = [0]
    cost = [0.0]

    msgs = []

    def track(rec):
        spend.add(rec)
        cost[0] += ((rec or {}).get("usage") or {}).get("cost") or 0
        if (rec or {}).get("error"):
            errors[0] += 1
            if len(msgs) < 3:
                msgs.append(str(rec["error"])[:300])
        return rec

    # 1. 読解
    def rd(args):
        tag, ns = args
        try:
            rec, _ = ask_read(key, a.reader, units, ns, rc, tag, tocs, ref_context(units, ns, law.rbu, by_law))
        except Exception as e:  # noqa: BLE001
            rec = {"model": a.reader, "units": ns, "error": str(e)}
        return track(rec)

    cs = chunks(units)
    recs = list(api.map(rd, [(f"c{i:04d}", ns) for i, ns in enumerate(cs)]))
    faults, dropped = RD.collect(units, recs)
    cands = []
    for f in faults:
        cands.append({**f, "id": cand_id(law, f["u"], f["quote"], f["type"]), "check": "reading", "unit": f["u"],
                      "law": lid, "origin": "reading"})

    # 2. 二次読解と 3. 反証
    def judge(cs_):
        def v(c):
            r = verify_candidate(key, a.verifier, c, units, law.rbu, by_law, vc)
            return track(r)
        vr = list(api.map(v, cs_))
        for c, r in zip(cs_, vr):
            p = r.get("parsed") or {}
            c.update({"verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "v_severity": p.get("severity"),
                      "v_category": p.get("category"), "v_type": p.get("type"), "reason": p.get("reason"),
                      "v_fix": p.get("fix"), "v_cost": (r.get("usage") or {}).get("cost") or 0})
        up = [c for c in cs_ if c["verdict"] in ("real_error", "spent_provision")]

        def r_(c):
            return track(refute(key, a.refuter, c, c, units, law.rbu, by_law, fc))
        rr = list(api.map(r_, up))
        for c, r in zip(up, rr):
            p = r.get("parsed") or {}
            c.update({"r_verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "r_reason": p.get("reason"),
                      "r_decisive": p.get("decisive"), "r_cost": (r.get("usage") or {}).get("cost") or 0})
        for c in cs_:
            c["confirmed"] = c.get("r_verdict") == "upheld"

    judge(cands)

    # 4. 確定した字句の誤りを、同じ法令の全文で広げる
    seen = {(c["u"], c["quote"]) for c in cands}
    ext = []
    full = "\n".join(u["text"] for u in units)
    for c in [c for c in cands if c["confirmed"] and c["family"] == "wording" and c["type"] in EXTEND_TYPES]:
        seg = wrong_segment(c["quote"], c.get("fix") or "")
        if not seg:
            continue
        # 誤りの字句が珍しく (5 回以下)、直した字句のほうが多く出るときだけ広げる。
        # 「製造業者」→「製造販売業者」のように、どちらも正しい語として普通に出るものは広げない
        n_wrong, n_fixed = full.count(seg), full.count(wrong_segment_fixed(c["quote"], c["fix"], seg))
        if n_wrong > 5 or n_fixed <= n_wrong:
            continue
        hits = 0
        for n, u in enumerate(units):
            if n == c["u"] or seg not in u["text"] or hits >= 20:
                continue
            if any(n == x["u"] and seg in x["quote"] for x in cands + ext):
                continue
            off = u["text"].find(seg)
            q = u["text"][max(0, off - 10):off + len(seg) + 10]
            if (n, q) in seen:
                continue
            seen.add((n, q))
            hits += 1
            ext.append({"u": n, "law": lid, "category": c["category"], "type": c["type"], "family": c["family"],
                        "kind": c["kind"], "off": u["text"].find(q), "quote": q,
                        "fix": q.replace(seg, wrong_segment_fixed(c["quote"], c["fix"], seg)),
                        "explanation": f"同じ法令の{label(units[c['u']])}で確かめた誤り (「{c['quote']}」→「{c['fix']}」) と同じ字句「{seg}」がここにもある。"
                                       f"元の指摘の根拠: {c['explanation']}",
                        "related": label(units[c["u"]]), "severity": c["severity"], "confidence": "high",
                        "model": "string-extension", "id": cand_id(law, n, q, c["type"]), "check": "reading", "unit": n,
                        "origin": "extension:" + c["id"]})
    if ext:
        judge(ext)

    items = []
    for c in cands + ext:
        u = units[c["u"]]
        items.append({k: v for k, v in c.items() if k not in ("off",)} | {"unit_id": u["id"], "unit_label": label(u),
                                                                          "scope": u["scope"]})
    return {"law": lid, "units": len(units), "chars": sum(len(u["text"]) for u in units), "requests": len(cs),
            "dropped": dropped, "items": items, "cost": cost[0], "errors": errors[0], "error_messages": msgs}


def wrong_segment_fixed(quote, fix, seg):
    """誤りの字句 seg を直した字句。quote の中の seg の範囲に対応する fix の範囲"""
    i = quote.find(seg)
    sm = difflib.SequenceMatcher(None, quote, fix, autojunk=False)
    j1 = j2 = None
    for tag, a1, a2, b1, b2 in sm.get_opcodes():
        if j1 is None and a2 > i:
            j1 = b1 + (i - a1 if tag == "equal" else 0)
        if a2 >= i + len(seg):
            j2 = b2 - (a2 - (i + len(seg)) if tag == "equal" else 0)
            break
    return fix[j1:j2] if j1 is not None and j2 is not None else seg


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--reader", default="openai/gpt-6.1-terra")
    ap.add_argument("--verifier", default="anthropic/claude-sonnet-5.5")
    ap.add_argument("--refuter", default="google/gemini-3.1-pro-preview")
    ap.add_argument("--workers", type=int, default=64, help="API の同時依頼数")
    ap.add_argument("--laws", type=int, default=24, help="同時に処理する法令の数")
    ap.add_argument("--budget", type=float, default=1300)
    ap.add_argument("--only", nargs="*")
    ap.add_argument("--limit-laws", type=int)
    a = ap.parse_args()
    (D / "laws").mkdir(parents=True, exist_ok=True)
    lids = a.only or sorted(F.current_paths())
    random.Random(20261209).shuffle(lids)
    if a.limit_laws:
        lids = lids[:a.limit_laws]
    todo = [lid for lid in lids if not (D / "laws" / f"{lid}.json").exists()]
    prev = sum(json.loads(p.read_text())["cost"] for p in (D / "laws").glob("*.json"))
    spend = Spend(a.budget)
    spend.total = prev
    log(f"開始 args={vars(a)}")
    log(f"法令 {len(lids)}  済 {len(lids) - len(todo)}  残り {len(todo)}  これまでの費用 ${prev:.2f}")
    key = load_key()
    by_law = BoundedDict()
    api = ThreadPoolExecutor(a.workers)
    done = Counter()
    t0 = time.time()
    lock = threading.Lock()

    breaker = Breaker()

    def snapshot():
        PROGRESS.write_text(json.dumps({
            "updated": time.strftime("%Y-%m-%d %H:%M:%S"), "laws_total": len(lids),
            "laws_done": len(list((D / "laws").glob("*.json"))), "this_run": dict(done),
            "cost_usd": round(spend.total, 2), "budget_usd": a.budget, "over_budget": spend.over(),
            "elapsed_s": round(time.time() - t0), "args": vars(a)}, ensure_ascii=False, indent=1))

    def one(lid):
        if spend.over():
            return
        breaker.wait()
        t1 = time.time()
        try:
            r = process(lid, a, key, api, by_law, spend)
        except Exception as e:  # noqa: BLE001
            import traceback
            log(f"例外 {lid} {type(e).__name__}: {str(e)[:200]}")
            append_jsonl(FAIL_LOG, {"time": time.strftime("%Y-%m-%d %H:%M:%S"), "law": lid, "kind": "exception",
                                    "error": f"{type(e).__name__}: {e}", "traceback": traceback.format_exc()[-2000:]})
            with lock:
                done["fail"] += 1
            return
        conf = sum(x["confirmed"] for x in r["items"])
        rec = {"time": time.strftime("%Y-%m-%d %H:%M:%S"), "law": lid, "units": r["units"], "chars": r["chars"],
               "requests": r.get("requests", 0), "items": len(r["items"]), "confirmed": conf,
               "cost": round(r["cost"], 4), "errors": r["errors"], "secs": round(time.time() - t1)}
        with lock:
            if r["errors"]:
                done["error"] += 1
            else:
                (D / "laws" / f"{lid}.json").write_text(json.dumps(r, ensure_ascii=False, indent=0))
                done["ok"] += 1
            done["confirmed"] += conf
            n = done["ok"] + done["error"] + done["fail"]
        if r["errors"]:
            append_jsonl(FAIL_LOG, {**rec, "kind": "request_errors", "messages": r.get("error_messages", [])})
            breaker.hit()
            log(f"依頼失敗あり {lid} errors={r['errors']} (結果は書かず、再実行でやり直す)")
        else:
            append_jsonl(DONE_LOG, rec)
        if n % 25 == 0:
            log(f"進捗 {n}/{len(todo)}  済 {done['ok']}  依頼失敗 {done['error']}  例外 {done['fail']}  "
                f"確定 {done['confirmed']}  費用 ${spend.total:.2f}  {time.time() - t0:.0f}s")
            snapshot()

    with ThreadPoolExecutor(a.laws) as ex:
        list(ex.map(one, todo))
    api.shutdown()
    snapshot()
    log(f"終了  済 {done['ok']}  依頼失敗 {done['error']}  例外 {done['fail']}  確定 {done['confirmed']}  "
        f"費用 ${spend.total:.2f}  予算超過 {spend.over()}")


if __name__ == "__main__":
    main()
