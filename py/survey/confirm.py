"""標本の指摘を確かめる: 二次読解 (別のモデル) と、それが残したものへの反証の試み (さらに別のモデル)。

    python3 py/survey/confirm.py [--verifier anthropic/claude-sonnet-5.5] [--refuter google/gemini-3.1-pro-preview]

1. 二次読解: パイロットの py/pilot/verify.py と同じ依頼文・同じ本文の添え方で、1 件ずつ読み直す
2. 反証: 二次読解が real_error か spent_provision としたものを、別のモデルに「この指摘を崩せるか」として読ませる。
   崩れなかった (upheld) ものだけを確定とする。精度を優先し、unsure も確定に入れない

応答は data/survey/verify/<モデル>/ と data/survey/refute/<モデル>/ に保存する。結果は data/survey/confirmed.json。
"""
import argparse
import hashlib
import json
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pilot"))
from openrouter import chat, load_key  # noqa: E402
import family as F  # noqa: E402
F.FILL_TITLES = False  # 期間 1 の依頼文を変えない (py/pilot/family.py)
from read import refs_by_unit, target_text, parse_json  # noqa: E402
from verify import verify_candidate, article_text, whole_article, related_arts, claim_of  # noqa: E402

FAM = "survey"

REFUTE = """あなたは日本の法令に詳しい審査役です。「{title}」の条文について、別の校閲者 2 人が「誤り」と判断した指摘があります。
基準日は 2026 年 12 月 8 日、条文はこの日の現行版です。この判断を崩せるかを、原文に照らして厳しく確かめてください。

指摘:
{claim}
直し方の案: {fix}
二人目の校閲者の判断: {verdict} ({severity}) — {reason}

次の観点で反証を試みてください:
1. 本文の照合: 引用は原文どおりか。指摘の前提 (参照先の内容、番号、語の有無) は、下の本文で本当に成り立つか
2. 法制執務の慣行: 書き方の慣行 (準用・読み替え、「及び・並びに」、括弧書、経過措置の書き方、旧仮名・旧字体) として正しいのではないか
3. 制度の趣旨: その文言のままで意味が通り、意図どおりに働くのではないか
4. 示されていない事情: 示されていない条項・他の法令・改正の経緯によって正しくなる可能性はないか

判定:
- upheld: どの観点でも崩れない。条文 (現行版) の誤り・不整合と言い切れる
- refuted: いずれかの観点で崩れた (誤りではない、または指摘の前提が成り立たない)
- unsure: 与えられた本文だけでは決められない

出力は次の形の JSON だけにしてください:
{{"verdict": "upheld", "reason": "根拠 (日本語、300 字以内)", "decisive": "決め手になった観点の番号 (1〜4、無ければ空文字)"}}

該当する条の全文:
{article}

その条が参照している条項の本文:
{refs}

関係する条の全文:
{related}
"""


def context(c, units, rbu, by_law):
    n = c["unit"]
    art = article_text(units, n)
    refs = "\n".join(f"{F.titles().get(tl, tl)} {k}: {target_text(units, by_law, tl, k)}"
                     for tl, k in dict.fromkeys(rbu.get(n, [])))[:8000]
    rel = []
    if c["check"] == "broken_ref":
        rel.append(f"{F.titles().get(c['target_law'], c['target_law'])} 第{c['key'].split('/')[0]}条:\n"
                   + whole_article(units, c["target_law"], c["key"].split("/")[0]))
    rel += [f"{F.titles()[c['law']]} 第{ra}条:\n" + whole_article(units, c["law"], ra)
            for ra in related_arts(c.get("related", "") + " " + c.get("explanation", ""))]
    return art, refs or "(なし)", "\n\n".join(rel)[:12000] or "(なし)"


def refute(key, model, c, v, units, rbu, by_law, cache):
    art, refs, rel = context(c, units, rbu, by_law)
    prompt = REFUTE.format(title=F.titles()[c["law"]], claim=claim_of(c, units), fix=c.get("fix") or "(なし)",
                           verdict=v["verdict"], severity=v.get("v_severity"), reason=v.get("reason") or "",
                           article=art, refs=refs, related=rel)
    h = hashlib.sha1(prompt.encode()).hexdigest()[:10]
    path = cache / f"{c['id']}_{h}.json"
    if path.exists():
        return json.loads(path.read_text())
    try:
        text, usage = chat(key, model, prompt, 8000, 600)
        rec = {"id": c["id"], "model": model, "usage": usage, "response": text, "parsed": parse_json(text)}
    except Exception as e:  # noqa: BLE001
        return {"id": c["id"], "model": model, "error": str(e)}
    path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
    return rec


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--verifier", default="anthropic/claude-sonnet-5.5")
    ap.add_argument("--refuter", default="google/gemini-3.1-pro-preview")
    ap.add_argument("--workers", type=int, default=12)
    a = ap.parse_args()
    d = F.out_dir(FAM)
    units = json.loads((d / "units.json").read_text())
    reading = json.loads((d / "reading.json").read_text())
    cands = []
    for f in reading["faults"]:
        cid = "S" + hashlib.sha1((units[f["u"]]["id"] + "|" + f["quote"] + "|" + f["type"]).encode()).hexdigest()[:8]
        cands.append({**f, "id": cid, "check": "reading", "unit": f["u"]})
    rbu = refs_by_unit(units, FAM)
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    key = load_key()
    vcache = d / "verify" / a.verifier.replace("/", "_")
    rcache = d / "refute" / a.refuter.replace("/", "_")
    vcache.mkdir(parents=True, exist_ok=True)
    rcache.mkdir(parents=True, exist_ok=True)

    with ThreadPoolExecutor(a.workers) as ex:
        vrecs = list(ex.map(lambda c: verify_candidate(key, a.verifier, c, units, rbu, by_law, vcache), cands))
    items = []
    for c, r in zip(cands, vrecs):
        v = r.get("parsed") or {}
        items.append({**c, "verdict": v.get("verdict", "error" if r.get("error") else "unsure"),
                      "v_severity": v.get("severity"), "v_category": v.get("category"), "v_type": v.get("type"),
                      "reason": v.get("reason"), "v_fix": v.get("fix"), "verifier": a.verifier,
                      "v_cost": (r.get("usage") or {}).get("cost") or 0})
    print("二次読解", len(items), dict(Counter(x["verdict"] for x in items)), flush=True)

    todo = [x for x in items if x["verdict"] in ("real_error", "spent_provision")]
    with ThreadPoolExecutor(a.workers) as ex:
        rrecs = list(ex.map(lambda x: refute(key, a.refuter, x, x, units, rbu, by_law, rcache), todo))
    for x, r in zip(todo, rrecs):
        p = r.get("parsed") or {}
        x.update({"r_verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "r_reason": p.get("reason"),
                  "r_decisive": p.get("decisive"), "refuter": a.refuter, "r_cost": (r.get("usage") or {}).get("cost") or 0})
    for x in items:
        x["confirmed"] = x.get("r_verdict") == "upheld"
    cost = {"verify": sum(x["v_cost"] for x in items), "refute": sum(x.get("r_cost", 0) for x in items)}
    (d / "confirmed.json").write_text(json.dumps({"verifier": a.verifier, "refuter": a.refuter, "cost_usd": cost,
                                                  "items": items}, ensure_ascii=False, indent=1))
    print("反証", len(todo), dict(Counter(x["r_verdict"] for x in todo)))
    conf = [x for x in items if x["confirmed"]]
    print("確定", len(conf), dict(Counter((x["verdict"], x["family"]) for x in conf)),
          f"費用 二次読解 ${cost['verify']:.2f} 反証 ${cost['refute']:.2f}")


if __name__ == "__main__":
    main()
