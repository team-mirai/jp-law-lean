"""全条文の読解 (1 回目): 誤り (論理・字句・失効・参照の取り違え) と規範を、区分ごとに LLM に書き出させる。

    python3 py/pilot/read.py appi [--model openai/gpt-6.1-terra] [--workers 8]

条ごとにまとめて 1 依頼 (おおむね CHUNK_CHARS 字まで) にする。応答は data/pilot/<系統>/read/<モデル>/ に
そのまま保存し、再実行時は保存済みの依頼を飛ばす。引用が原文に無い規範・誤りは捨て、規範の無い区分が残ったら、
その区分だけを再依頼する (最大 RETRIES 回)。結果は reading.json にまとめる。
"""
import argparse
import hashlib
import json
import re
import sys
from concurrent.futures import ThreadPoolExecutor
from functools import lru_cache
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from openrouter import chat, load_key  # noqa: E402
import family as F  # noqa: E402

CHUNK_CHARS = 5000
RETRIES = 2
NORM_KINDS = ["purpose", "definition", "scope", "obligation", "prohibition", "permission", "power", "procedure",
              "delegation", "penalty", "effective", "transitional", "amendment", "deleted", "other"]
FAULT_TYPES = {
    "logic": ["contradiction", "circular_definition", "overlapping_definition", "dead_provision", "uncovered_case",
              "inverted_wording"],
    "wording": ["typo", "wrong_word", "missing_word", "numeric_mismatch", "bracket"],
    "outdated": ["expired_deadline", "abolished_body", "abolished_law", "obsolete_system"],
    "reference": ["wrong_target", "wrong_law", "stale_numbering"],
}

PROMPT = """あなたは日本の法令の校閲者です。以下は「{title}」の条文の一部で、[U番号] ごとに 1 つの区分 (項・号・細分) です。
基準日は 2026 年 12 月 8 日、条文はこの日の現行版です。

次の 2 つを JSON で返してください。

1. norms: すべての区分について、その区分が定める規範を 1 件以上。
   - kind は次のどれか: {kinds}
     (purpose=目的, definition=定義, scope=適用範囲, obligation=義務, prohibition=禁止, permission=許可・できる,
      power=権限, procedure=手続, delegation=政令等への委任, penalty=罰則, effective=施行期日, transitional=経過措置,
      amendment=他法令の改正, deleted=「削除」, other=規範を含まない区分 (柱書の導入句、列挙の項目名など))
   - subject は規範の名宛人・主体 (無ければ空文字)
   - quote は、その区分の本文からそのまま写した部分文字列 (80 字以内)。一字でも変えたり省略記号を入れたりしないこと

2. faults: 条文の誤りと判断できるものだけ。確信が持てないものは書かない。誤りが無ければ空のリスト。
   category と type は次から選ぶ:
   - logic: contradiction (両立しない規定), circular_definition (循環定義), overlapping_definition (範囲が重なる・食い違う同じ用語の定義),
     dead_provision (適用されることのない規定), uncovered_case (どの場合分けにも入らない場合), inverted_wording (以上/以下、含む/除くなど向きが逆)
   - wording: typo (誤字・脱字), wrong_word (誤った語), missing_word (欠けた語), numeric_mismatch (数値・合計・件数の不一致), bracket (括弧の不整合)
   - outdated: expired_deadline (期限が過ぎたのに現役の言い方のまま), abolished_body (廃止された機関名), abolished_law (廃止された法令名), obsolete_system (無くなった制度)
   - reference: wrong_target (参照先の条項は存在するが内容が文脈に合わない), wrong_law (別の法令を指すべき), stale_numbering (改正で条番号がずれたのに追従していない)
   - quote は誤りの箇所を含む、その区分の本文からそのまま写した部分文字列 (10〜60 字)
   - explanation は根拠 (日本語、200 字以内)。related には関係する区分の U 番号か条番号を書く (無ければ空文字)
   - severity は strong (意味が変わる・適用を誤らせる) か weak (意味は通じる書き誤り)
   附則の経過措置で、旧法令名や過去の日付が当時の状態を指すために使われているのは誤りではありません。
   法令番号の中の旧省名 (例: 「昭和五十年労働省令第三号」) も誤りではありません。

出力は次の形の JSON だけにしてください (前後に説明文を付けない):
{{"norms": [{{"u": "U12", "kind": "obligation", "subject": "...", "quote": "..."}}],
  "faults": [{{"u": "U12", "category": "logic", "type": "contradiction", "quote": "...", "explanation": "...", "related": "", "severity": "strong"}}]}}

参照の誤り (reference) と、他の条との関係に関わる論理の誤りは、下の「参照先の本文」か「条文」に根拠があるときだけ書いてください。
本文が示されていない条項について、見出しだけから推測して誤りとしないこと。

参考: この法令の章立てと条の見出し
{toc}

参照先の本文 (この依頼の区分が参照している条項):
{refs}

条文:
{body}
"""


def label(u):
    if u["scope"].startswith("appdx"):
        return f"{u['caption']}"
    sc = "" if u["scope"] == "main" else ("附則" if u["scope"] == "suppl" else f"附則({u['scope'][6:]})")
    a = "" if u["art"] == "-" else f"第{u['art'].replace('_', 'の')}条"
    s = f"{sc}{a}第{u['para']}項"
    if u["item"]:
        s += f"第{u['item'].replace('_', 'の')}号"
    if u["sub"]:
        s += "(" + "/".join(u["sub"]) + ")"
    return s


def chunks(units):
    groups = []
    for n, u in enumerate(units):
        key = (u["law"], u["scope"], u["art"])
        if groups and groups[-1][0] == key:
            groups[-1][1].append(n)
        else:
            groups.append((key, [n]))
    out, cur, size = [], [], 0
    for key, ns in groups:
        s = sum(len(units[n]["text"]) for n in ns)
        if cur and (size + s > CHUNK_CHARS or units[cur[0]]["law"] != key[0]):
            out.append(cur)
            cur, size = [], 0
        cur += ns
        size += s
    if cur:
        out.append(cur)
    return out


def toc(units, lid):
    seen, out, cur = set(), [], None
    for u in units:
        if u["law"] == lid and u["scope"] == "main" and u["art"] not in seen:
            seen.add(u["art"])
            if u.get("struct") != cur:
                cur = u.get("struct")
                out.append(f"\n【{cur}】")
            out.append(f"第{u['art'].replace('_', 'の')}条{u['caption']}")
    return " ".join(out)[:8000]


@lru_cache(maxsize=None)
def other_units(lid):
    from units import law_units
    return tuple(law_units(lid))


def target_text(units, by_law, lid, key):
    """参照先 (法令 lid の本則の番号 key) の本文。項まで指していれば項、条だけなら条全体"""
    a, p, i = (key.split("/") + ["", ""])[:3]
    us = by_law.get(lid)
    if us is None:
        try:
            us = [u for u in other_units(lid) if u["scope"] == "main"]
        except Exception:  # noqa: BLE001
            us = []
        by_law[lid] = us
    sel = [u for u in us if u["art"] == a and (not p or u["para"] == p) and (not i or u["item"] in (None, i))]
    return "".join((f"第{u['item']}号 " if u["item"] else "") + u["text"] for u in sel)[:700]


def ref_context(units, ns, refs_by_unit, by_law):
    out, seen, size = [], set(), 0
    for n in ns:
        for tl, key in refs_by_unit.get(n, []):
            if (tl, key) in seen:
                continue
            seen.add((tl, key))
            t = target_text(units, by_law, tl, key)
            if not t:
                continue
            a, p, i = (key.split("/") + ["", ""])[:3]
            name = F.titles().get(tl, tl)
            lab = f"{name} 第{a.replace('_', 'の')}条" + (f"第{p}項" if p else "") + (f"第{i.replace('_', 'の')}号" if i else "")
            line = f"[U{n} が参照] {lab}: {t}"
            if size + len(line) > 12000:
                return "\n".join(out)
            out.append(line)
            size += len(line)
    return "\n".join(out)


def refs_by_unit(units, fam):
    from checks import build_index, unit_of_loc
    idx = build_index(units)
    out = {}
    for lid in F.members(fam):
        for r in F.extracted(lid)["refs"]:
            if r["status"] not in ("ok", "ok_ambiguous") or r["kind"] not in ("internal", "external", "suppl_to_main"):
                continue
            n = unit_of_loc(idx, lid, r["loc"], units, r["ctx"])
            tl = r.get("law") if r["kind"] == "external" else lid
            if n is not None and tl:
                out.setdefault(n, []).append((tl, r["target"]))
    return out


def parse_json(text):
    m = re.search(r"\{.*\}", text, re.S)
    if not m:
        raise ValueError("JSON が見つからない")
    return json.loads(m.group(0))


def ask(key, model, units, ns, cache_dir, tag, tocs, ctx=""):
    body = "\n".join(f"[U{n}] {label(units[n])}{('（' + units[n]['caption'] + '）') if units[n]['caption'] and not units[n]['scope'].startswith('appdx') else ''}: {units[n]['text']}" for n in ns)
    lid = units[ns[0]]["law"]
    prompt = PROMPT.format(title=F.titles()[lid], kinds=", ".join(NORM_KINDS), toc=tocs[lid], body=body,
                           refs=ctx or "(なし)")
    h = hashlib.sha1(prompt.encode()).hexdigest()[:10]
    path = cache_dir / f"{tag}_{h}.json"
    if path.exists():
        return json.loads(path.read_text())
    text, usage = chat(key, model, prompt, 32000, 900)
    rec = {"model": model, "units": ns, "usage": usage, "response": text}
    try:
        rec["parsed"] = parse_json(text)
    except (ValueError, json.JSONDecodeError) as e:
        rec["error"] = str(e)
    path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
    return rec


def unit_no(s):
    m = re.fullmatch(r"U?(\d+)", str(s).strip())
    return int(m.group(1)) if m else None


def collect(units, recs):
    norms, faults, bad = [], [], {"norm_quote": 0, "fault_quote": 0, "unit": 0}
    for rec in recs:
        allowed = set(rec["units"])
        p = rec.get("parsed") or {}
        for x in p.get("norms", []):
            n = unit_no(x.get("u"))
            q = x.get("quote") or ""
            if n not in allowed:
                bad["unit"] += 1
                continue
            off = units[n]["text"].find(q) if q else -1
            if off < 0 or x.get("kind") not in NORM_KINDS:
                bad["norm_quote"] += 1
                continue
            norms.append({"u": n, "kind": x["kind"], "subject": x.get("subject") or "", "off": off, "quote": q})
        for x in p.get("faults", []):
            n = unit_no(x.get("u"))
            q = x.get("quote") or ""
            if n not in allowed:
                bad["unit"] += 1
                continue
            off = units[n]["text"].find(q) if q else -1
            if off < 0 or x.get("category") not in FAULT_TYPES:
                bad["fault_quote"] += 1
                continue
            faults.append({"u": n, "category": x["category"], "type": x.get("type", ""), "off": off, "quote": q,
                           "explanation": x.get("explanation", ""), "related": x.get("related", ""),
                           "severity": x.get("severity", ""), "model": rec["model"]})
    return norms, faults, bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("family", nargs="?", default="appi")
    ap.add_argument("--model", default="openai/gpt-6.1-terra")
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--limit", type=int, default=0, help="試しに先頭の何依頼だけ送るか")
    a = ap.parse_args()
    d = F.out_dir(a.family)
    units = json.loads((d / "units.json").read_text())
    cache = d / "read" / a.model.replace("/", "_")
    cache.mkdir(parents=True, exist_ok=True)
    key = load_key()
    tocs = {lid: toc(units, lid) for lid in {u["law"] for u in units}}
    rbu = refs_by_unit(units, a.family)
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    cs = chunks(units)
    if a.limit:
        cs = cs[:a.limit]
    print("依頼", len(cs), "区分", sum(map(len, cs)))

    def run(args):
        tag, ns = args
        try:
            return ask(key, a.model, units, ns, cache, tag, tocs, ref_context(units, ns, rbu, by_law))
        except Exception as e:  # noqa: BLE001
            print("失敗", tag, str(e)[:200])
            return {"model": a.model, "units": ns, "error": str(e)}

    with ThreadPoolExecutor(a.workers) as ex:
        recs = list(ex.map(run, [(f"c{i:03d}", ns) for i, ns in enumerate(cs)]))
    for r in range(RETRIES):
        norms, _, _ = collect(units, recs)
        covered = {x["u"] for x in norms}
        want = [n for ns in cs for n in ns]
        missing = [n for n in want if n not in covered]
        if not missing:
            break
        print(f"再依頼 {r + 1}: 規範の無い区分 {len(missing)}")
        groups = [missing[i:i + 25] for i in range(0, len(missing), 25)]
        with ThreadPoolExecutor(a.workers) as ex:
            recs += list(ex.map(run, [(f"r{r}_{i:03d}", ns) for i, ns in enumerate(groups)]))
    norms, faults, bad = collect(units, recs)
    seen, uniq = set(), []
    for x in norms:
        k = (x["u"], x["kind"], x["off"], x["quote"])
        if k not in seen:
            seen.add(k)
            uniq.append(x)
    cost = sum((r.get("usage") or {}).get("cost") or 0 for r in recs)
    want = {n for ns in cs for n in ns}
    out = {"model": a.model, "requests": len(recs), "cost_usd": cost, "dropped": bad,
           "uncovered": sorted(want - {x["u"] for x in uniq}), "norms": sorted(uniq, key=lambda x: (x["u"], x["off"])),
           "faults": faults}
    (d / "reading.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(f"規範 {len(uniq)}  誤りの指摘 {len(faults)}  規範の無い区分 {len(out['uncovered'])}  捨てた {bad}  費用 ${cost:.2f}")


if __name__ == "__main__":
    main()
