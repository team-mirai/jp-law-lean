"""二次読解: 機械チェックの候補と、1 回目の読解が誤りとしたものを、別のモデルで 1 件ずつ読み直す。

    python3 py/pilot/verify.py appi [--model anthropic/claude-sonnet-5.5]

1 件ごとに、その条の全文、その条が参照している条項の本文、関係するとされた条の全文を添える。
応答は data/pilot/<系統>/verify/<モデル>/ に保存し、結果を verified.json にまとめる。
"""
import argparse
import hashlib
import json
import re
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from openrouter import chat, load_key  # noqa: E402
import family as F  # noqa: E402
from read import label, refs_by_unit, target_text, parse_json, other_units  # noqa: E402
from extract import kanji_num  # noqa: E402

PROMPT = """あなたは日本の法令の校閲者です。「{title}」の条文について、次の指摘が本当に条文の誤りかを判断してください。
基準日は 2026 年 12 月 8 日、条文はこの日の現行版です。指摘は機械的な検査か別のモデルによるもので、誤検出を多く含みます。

指摘:
{claim}

判断の基準:
- real_error: 条文の誤り。現行の条文として直すべきもの
- spent_provision: 書かれた当時は正しかったが、改正で参照先や前提が変わり、今は意味を失った規定 (役目を終えた附則の経過措置など) に残った不整合
- not_error: 誤りではない (指摘の読み違い、法令の書き方の慣行どおり、抽出の誤りなど)
- unsure: 与えられた本文だけでは判断できない

出力は次の形の JSON だけにしてください:
{{"verdict": "real_error", "severity": "strong", "category": "{category}", "type": "...", "reason": "根拠 (日本語、300 字以内)", "fix": "直し方の案 (無ければ空文字)"}}
severity は strong (意味が変わる・適用を誤らせる)、weak (意味は通じる書き誤り)、none (誤りでない) のどれか。
category は reference, wording, logic, outdated のどれか。

該当する条の全文:
{article}

その条が参照している条項の本文:
{refs}

関係する条の全文:
{related}
"""


def article_text(units, n):
    u = units[n]
    sel = [x for x in units if x["law"] == u["law"] and x["scope"] == u["scope"] and x["art"] == u["art"]]
    head = f"{F.titles()[u['law']]} {label(sel[0]).split('第')[0]}"
    return head + "\n" + "\n".join(f"{label(x)}: {x['text']}" for x in sel)[:8000]


def whole_article(units, lid, art):
    sel = [x for x in units if x["law"] == lid and x["scope"] == "main" and x["art"] == art]
    if not sel:
        try:
            sel = [x for x in other_units(lid) if x["scope"] == "main" and x["art"] == art]
        except Exception:  # noqa: BLE001
            sel = []
    return "\n".join(f"{label(x)}: {x['text']}" for x in sel)[:5000]


ART_RE = re.compile(r"第([一二三四五六七八九十百千〇]+)条(?:の([一二三四五六七八九十百千〇]+))?|第?(\d+)条(?:の(\d+))?")


def related_arts(text):
    out = []
    for m in ART_RE.finditer(text or ""):
        if m.group(1):
            a = str(kanji_num(m.group(1))) + (f"_{kanji_num(m.group(2))}" if m.group(2) else "")
        else:
            a = m.group(3) + (f"_{m.group(4)}" if m.group(4) else "")
        if a not in out:
            out.append(a)
    return out[:4]


def claim_of(c, units):
    u = units[c["unit"]] if c.get("unit") is not None else None
    loc = f"{F.titles()[c['law']]} {label(u)}" if u else F.titles()[c["law"]]
    if c["check"] == "broken_ref":
        tl = F.titles().get(c["target_law"], c["target_law"])
        a, p, i = (c["key"].split("/") + ["", ""])[:3]
        return (f"{loc} の「{c['raw']}」(前後: {c['ctx']}) を、{tl} の第{a.replace('_', 'の')}条"
                f"{'第' + p + '項' if p else ''}{'第' + i.replace('_', 'の') + '号' if i else ''} と読んだが、"
                f"現行版にその区分が無い ({c['status']})。参照先の条文として下の「関係する条の全文」に {tl} 第{a.replace('_', 'の')}条を示す。")
    if c["check"] == "mech":
        return f"{loc} の「{c['raw']}」(前後: {c['ctx']}) について、機械的な検査の指摘: {c['claim']}"
    if c["check"] == "reading":
        return f"{loc} の「{c['quote']}」について: {c['explanation']} (分類 {c['category']}/{c['type']}、関係: {c['related']})"
    if c["check"] == "stale_name":
        return f"{loc} に廃止された名称「{c['name']}」が残っている (前後: {c['ctx']})"
    if c["check"] == "expired":
        return f"{loc} の期限「{c['text']}」が基準日より前で、現役の言い方のまま残っている (前後: {c['ctx']})"
    if c["check"] == "bracket":
        return f"{loc} の括弧が対応していない"
    if c["check"] == "item_gap":
        return f"{F.titles()[c['law']]} {c['art']} の号の番号が {c['prev']} から {c['next']} に飛んでいる"
    if c["check"] == "yomikae":
        tg = "、".join(f"{F.titles().get(x['law'], x['law'])} {x['raw']}" for x in c["targets"])
        return (f"{loc} の読み替え規定 (前後: {c['ctx']}) は、{tg} の中の「{c['phrase']}」を読み替えるとしているが、"
                f"その参照先 (現行版) の条文にこの文言が見当たらない。参照先の条文: {c['target_text']}")
    if c["check"] == "definition":
        defs = " / ".join(f"第{(d['art'] or '-').replace('_', 'の')}条 (範囲: {d['scope_text']}): {d['body'][:200]}" for d in c["defs"])
        if c.get("kind") == "cycle":
            return f"{F.titles()[c['law']]} の定義が循環している ({' → '.join(c['terms'])} → {c['terms'][0]}): {defs}"
        if c.get("kind") == "scope_leak":
            uses = " / ".join(f"{label(units[x['u']])}: …{x['ctx']}…" for x in c["uses"])
            return (f"{F.titles()[c['law']]} の用語「{c['term']}」は {defs} と定義されているが、その適用範囲の外で、"
                    f"覆う定義なしに使われている ({c['n_uses']} か所): {uses}。範囲外での使い方が定義と同じ意味なら、"
                    "読み手が定義を当てはめられないため誤り (定義の範囲の書き漏らし)。一般語として使っているだけ、"
                    "または他法令の同名の語を指しているなら誤りではない")
        return f"{F.titles()[c['law']]} で用語「{c['term']}」の定義が複数あり、適用範囲が重なり、内容が食い違う: {defs}"
    return json.dumps(c, ensure_ascii=False)


def candidates(d):
    mech = json.loads((d / "mech.json").read_text())
    reading = json.loads((d / "reading.json").read_text()) if (d / "reading.json").exists() else {"faults": []}
    out = list(mech)
    for i, f in enumerate(reading["faults"]):
        out.append({"id": f"R{i:04d}", "check": "reading", "law": None, "unit": f["u"], **f})
    if (d / "logic.json").exists():
        units = json.loads((d / "units.json").read_text())
        for i, f in enumerate(json.loads((d / "logic.json").read_text())["candidates"]):
            rel = f"{label(units[f['other_u']])}「{f['other_quote']}」" if f.get("other_u") is not None else ""
            out.append({"id": f"L{i:04d}", "check": "reading", "law": None, "unit": f["u"], **f, "related": rel,
                        "model": "+".join(f["found_by"])})
    return out


def verify_candidate(key, model, c, units, rbu, by_law, cache):
    """候補 1 件を二次読解する (応答は cache に保存し、同じプロンプトなら保存済みを使う)"""
    n = c.get("unit")
    art = article_text(units, n) if n is not None else ""
    refs = "\n".join(f"{F.titles().get(tl, tl)} {k}: {target_text(units, by_law, tl, k)}"
                     for tl, k in dict.fromkeys(rbu.get(n, [])))[:8000] if n is not None else ""
    rel = []
    if c["check"] == "broken_ref":
        rel.append(f"{F.titles().get(c['target_law'], c['target_law'])} 第{c['key'].split('/')[0]}条:\n"
                   + whole_article(units, c["target_law"], c["key"].split("/")[0]))
    for ra in related_arts(c.get("related", "") + " " + c.get("explanation", "")):
        rel.append(f"{F.titles()[c['law']]} 第{ra}条:\n" + whole_article(units, c["law"], ra))
    prompt = PROMPT.format(title=F.titles()[c["law"]], claim=claim_of(c, units), category=c["category"],
                           article=art or "(なし)", refs=refs or "(なし)", related="\n\n".join(rel)[:12000] or "(なし)")
    h = hashlib.sha1(prompt.encode()).hexdigest()[:10]
    path = cache / f"{c['id']}_{h}.json"
    if path.exists():
        return json.loads(path.read_text())
    try:
        text, usage = chat(key, model, prompt, 4000, 600)
        rec = {"id": c["id"], "model": model, "usage": usage, "response": text}
        rec["parsed"] = parse_json(text)
    except Exception as e:  # noqa: BLE001
        return {"id": c["id"], "model": model, "error": str(e)}
    path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
    return rec



def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("family", nargs="?", default="appi")
    ap.add_argument("--model", default="anthropic/claude-sonnet-5.5")
    ap.add_argument("--workers", type=int, default=8)
    a = ap.parse_args()
    d = F.out_dir(a.family)
    units = json.loads((d / "units.json").read_text())
    cands = candidates(d)
    for c in cands:
        if c["law"] is None:
            c["law"] = units[c["unit"]]["law"]
    rbu = refs_by_unit(units, a.family)
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    cache = d / "verify" / a.model.replace("/", "_")
    cache.mkdir(parents=True, exist_ok=True)
    key = load_key()

    def run(c):
        return verify_candidate(key, a.model, c, units, rbu, by_law, cache)

    with ThreadPoolExecutor(a.workers) as ex:
        recs = list(ex.map(run, cands))
    out = []
    for c, r in zip(cands, recs):
        v = r.get("parsed") or {}
        out.append({**c, "verdict": v.get("verdict", "error" if r.get("error") else "unsure"),
                    "v_severity": v.get("severity"), "v_category": v.get("category"), "v_type": v.get("type"),
                    "reason": v.get("reason"), "fix": v.get("fix"), "verifier": a.model})
    cost = sum((r.get("usage") or {}).get("cost") or 0 for r in recs)
    (d / "verified.json").write_text(json.dumps({"model": a.model, "cost_usd": cost, "items": out}, ensure_ascii=False, indent=1))
    from collections import Counter
    print("二次読解", len(out), dict(Counter(x["verdict"] for x in out)), f"費用 ${cost:.2f}")


if __name__ == "__main__":
    main()
