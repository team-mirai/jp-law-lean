"""標本の 1 回目の読解: 不整合だけを、確信のあるものに絞って書き出させる (規範は抜き出さない)。

    python3 py/survey/reading.py [--model openai/gpt-6.1-terra] [--workers 16]

区分の切り出し・依頼のまとめ方・参照先の本文の添え方はパイロット (py/pilot/read.py) と同じ。
応答は data/survey/read/<モデル>/ に保存し、再実行時は保存済みの依頼を使う。
引用が原文に無い指摘は捨てる。結果は data/survey/reading.json。
"""
import argparse
import hashlib
import json
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pilot"))
from openrouter import chat, load_key  # noqa: E402
import family as F  # noqa: E402
F.FILL_TITLES = False  # 期間 1 の依頼文を変えない (py/pilot/family.py)
from read import label, chunks, toc, ref_context, refs_by_unit, parse_json, unit_no  # noqa: E402
from taxonomy import of_reading  # noqa: E402

FAM = "survey"
TYPES = {
    "reference": ["missing_target", "wrong_target", "wrong_law", "stale_numbering"],
    "numbering": ["duplicate", "skipped"],
    "wording": ["typo", "wrong_word", "missing_word", "extra_word", "numeric_mismatch", "bracket", "punctuation"],
    "logic": ["contradiction", "circular_definition", "overlapping_definition", "dead_provision", "uncovered_case",
              "inverted_wording"],
    "outdated": ["expired_deadline", "abolished_body", "abolished_law", "obsolete_system"],
}

PROMPT = """あなたは日本の法令の校閲者です。以下は「{title}」の条文の一部で、[U番号] ごとに 1 つの区分 (項・号・細分・別表) です。
基準日は 2026 年 12 月 8 日、条文はこの日の現行版です。

この条文の中から、条文そのものの誤り・不整合だけを探してください。見つけた指摘は、別の校閲者が原文と照らして 1 件ずつ確かめます。
誤った指摘は確かめる側の手間になるので、**確信の持てるものだけ** を書いてください。誤りが無いのはふつうのことで、その場合は空のリストを返します。

category と type は次から選ぶ:
- reference (参照が正しい先を指しているか):
  missing_target (参照先の条項が存在しない・削除されている), wrong_target (参照先は存在するが内容が文脈に合わない),
  wrong_law (別の法令を指すべき), stale_numbering (改正で条番号がずれたのに追従していない)
- numbering (番号の付け方): duplicate (同じ番号が 2 つある), skipped (番号が飛んでいる)
- wording (書き誤り。意味は読み取れる): typo (誤字), wrong_word (誤った語・送り仮名), missing_word (脱字・脱語),
  extra_word (衍字・語の重複), numeric_mismatch (数値・合計・件数の不一致), bracket (括弧の対応), punctuation (句読点)
- logic (意図どおりに読んでも働かない): contradiction (両立しない規定), circular_definition (自分に依存して意味が決まらない定義),
  overlapping_definition (範囲が重なり食い違う同じ用語の定義), dead_provision (適用されることのない規定),
  uncovered_case (どの場合分けにも入らない場合), inverted_wording (以上/以下、含む/除くなど向きが逆)
- outdated (時代に追い越された): expired_deadline (期限が過ぎたのに現役の言い方のまま), abolished_body (廃止された機関名),
  abolished_law (廃止された法令名), obsolete_system (無くなった制度)

誤りでないもの (書かないこと):
- 附則の経過措置・適用区分の規定で、旧法令名・旧条番号・過去の日付が、当時の状態を指すために使われているもの
- 法令番号の中の旧省名 (「昭和五十年労働省令第三号」) や、改正法令の題名の中の旧名称
- 準用・読み替えによって当然に読み替わる字句、「この場合において…と読み替える」で手当てされているもの
- 努力義務 (「努めなければならない」) と義務の違い、法令の書き方の慣行 (「及び」「並びに」「若しくは」「又は」の使い分けなど) に沿ったもの
- 旧字体・旧仮名遣い (「つて」「ゐ」など) や、カタカナ書きの古い法令の表記
- 示された本文に根拠が無いもの。本文が示されていない条項の内容を、見出しや記憶から推測して誤りとしないこと

各指摘に次を書く:
- u: 区分の U 番号
- quote: 誤りの箇所を含む、その区分の本文からそのまま写した部分文字列 (10〜60 字)。一字でも変えないこと
- fix: 直した後の文言 (quote を直したもの)。直し方が決まらないなら、何が欠けているかを短く
- explanation: 根拠 (日本語、200 字以内)。related には関係する区分の U 番号か条番号 (無ければ空文字)
- severity: strong (意味が変わる・適用を誤らせる) か weak (意味は通じる書き誤り)
- confidence: high (原文だけで誤りと言い切れる) か medium (ほぼ確かだが、示されていない事情で正しい可能性がある)

出力は次の形の JSON だけにしてください (前後に説明文を付けない):
{{"faults": [{{"u": "U12", "category": "wording", "type": "missing_word", "quote": "...", "fix": "...", "explanation": "...", "related": "", "severity": "weak", "confidence": "high"}}]}}

参考: この法令の章立てと条の見出し
{toc}

参照先の本文 (この依頼の区分が参照している条項):
{refs}

条文:
{body}
"""


def ask(key, model, units, ns, cache_dir, tag, tocs, ctx=""):
    body = "\n".join(f"[U{n}] {label(units[n])}{('（' + units[n]['caption'] + '）') if units[n]['caption'] and not units[n]['scope'].startswith('appdx') else ''}: {units[n]['text']}" for n in ns)
    lid = units[ns[0]]["law"]
    prompt = PROMPT.format(title=F.titles()[lid], toc=tocs[lid] or "(なし)", body=body, refs=ctx or "(なし)")
    h = hashlib.sha1(prompt.encode()).hexdigest()[:10]
    path = cache_dir / f"{tag}_{h}.json"
    if path.exists():
        return json.loads(path.read_text())
    text, usage = chat(key, model, prompt, 16000, 900)
    rec = {"model": model, "units": ns, "usage": usage, "response": text}
    try:
        rec["parsed"] = parse_json(text)
    except (ValueError, json.JSONDecodeError) as e:
        rec["error"] = str(e)
    path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
    return rec


def collect(units, recs):
    faults, bad = [], {"quote": 0, "unit": 0, "type": 0}
    for rec in recs:
        allowed = set(rec["units"])
        for x in (rec.get("parsed") or {}).get("faults", []):
            n = unit_no(x.get("u"))
            q = x.get("quote") or ""
            if n not in allowed:
                bad["unit"] += 1
                continue
            off = units[n]["text"].find(q) if q else -1
            if off < 0:
                bad["quote"] += 1
                continue
            cat, typ = x.get("category"), x.get("type", "")
            if cat not in TYPES:
                bad["type"] += 1
                continue
            fam, kind = of_reading(cat, typ) if cat != "numbering" else ("numbering", typ)
            faults.append({"u": n, "law": units[n]["law"], "category": cat, "type": typ, "family": fam, "kind": kind,
                           "off": off, "quote": q, "fix": x.get("fix", ""), "explanation": x.get("explanation", ""),
                           "related": x.get("related", ""), "severity": x.get("severity", ""),
                           "confidence": x.get("confidence", ""), "model": rec["model"]})
    return faults, bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--model", default="openai/gpt-6.1-terra")
    ap.add_argument("--workers", type=int, default=16)
    ap.add_argument("--limit", type=int, default=0, help="試しに先頭の何依頼だけ送るか")
    a = ap.parse_args()
    d = F.out_dir(FAM)
    units = json.loads((d / "units.json").read_text())
    cache = d / "read" / a.model.replace("/", "_")
    cache.mkdir(parents=True, exist_ok=True)
    key = load_key()
    tocs = {lid: toc(units, lid) for lid in {u["law"] for u in units}}
    rbu = refs_by_unit(units, FAM)
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    cs = chunks(units)
    if a.limit:
        cs = cs[:a.limit]
    print("依頼", len(cs), "区分", sum(map(len, cs)), flush=True)
    done = [0]

    def run(args):
        tag, ns = args
        try:
            r = ask(key, a.model, units, ns, cache, tag, tocs, ref_context(units, ns, rbu, by_law))
        except Exception as e:  # noqa: BLE001
            print("失敗", tag, str(e)[:200], flush=True)
            r = {"model": a.model, "units": ns, "error": str(e)}
        done[0] += 1
        if done[0] % 50 == 0:
            print("済", done[0], flush=True)
        return r

    with ThreadPoolExecutor(a.workers) as ex:
        recs = list(ex.map(run, [(f"c{i:04d}", ns) for i, ns in enumerate(cs)]))
    faults, bad = collect(units, recs)
    cost = sum((r.get("usage") or {}).get("cost") or 0 for r in recs)
    errors = [r["units"][0] for r in recs if r.get("error")]
    out = {"model": a.model, "requests": len(recs), "errors": len(errors), "cost_usd": cost, "dropped": bad,
           "units_read": sum(len(r["units"]) for r in recs if not r.get("error")), "faults": faults}
    (d / "reading.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    from collections import Counter
    print(f"指摘 {len(faults)}  {dict(Counter(f['family'] for f in faults))}  確信 {dict(Counter(f['confidence'] for f in faults))}"
          f"  捨てた {bad}  失敗 {len(errors)}  費用 ${cost:.2f}")


if __name__ == "__main__":
    main()
