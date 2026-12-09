import json
import glob
import random
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from textchecks import CTX_WINDOW

ROOT = Path(__file__).resolve().parent.parent
STJP = {"missing_article": "条が存在しない", "missing_paragraph": "項が存在しない", "missing_item": "号が存在しない",
        "deleted_article": "条が削除済み", "deleted_paragraph": "項が削除済み", "deleted_item": "号が削除済み"}
CLASSES = ("R-INT", "R-EXT", "R-SUP", "R-REL", "LNIF", "STRUCT", "TXT-DAI", "CITE", "TXT-BR", "TXT-REP")
REPEAT_NOT_ERROR = re.compile(r"(まで|から).{0,6}でで|でで(ない|なけ|ある|あつ|あっ|終了|ん)|のの(ど|れん|ぞ|り|こ)|おのおの|ととも")


def tgt_desc(k):
    a, p, i = k.split("/")
    s = "第" + a.split("_")[0] + "条" + "".join("の" + x for x in a.split("_")[1:])
    if p:
        s += f"第{p}項"
    if i:
        s += "第" + i.split("_")[0] + "号" + "".join("の" + x for x in i.split("_")[1:])
    return s


def repeat_not_error(x):
    hit, ctx = x["hit"], x["ctx"]
    at = CTX_WINDOW if ctx[CTX_WINDOW:CTX_WINDOW + len(hit)] == hit else ctx.find(hit)
    return any(m.start() < at + len(hit) and m.end() > at for m in REPEAT_NOT_ERROR.finditer(ctx))


def load_laws():
    laws = {}
    for f in sorted(glob.glob(str(ROOT / "data/extracted/*.json"))):
        d = json.load(open(f))
        laws[d["law_id"]] = d
    if not laws:
        raise SystemExit("data/extracted/ が空です。先に python3 py/extract.py を実行してください")
    return laws


def build_pools(laws):
    T = lambda lid: laws[lid]["title"] if lid in laws else lid
    idx = json.load(open(ROOT / "data/lean_index.json"))
    noante_thm = {(n["src"], json.dumps(n["loc"], sort_keys=True), n["rel"], n["target"]): n["thm"] for n in idx["noante"]}
    pools = {cls: [] for cls in CLASSES}
    for n in idx["negative"]:
        kind = n["kind"]
        cls = {"internal": "R-INT", "external": "R-EXT", "suppl_internal": "R-SUP", "suppl_to_main": "R-SUP"}.get(kind)
        if not cls:
            continue
        pools[cls].append({
            "cls": cls, "src_law": n["src"], "src_title": T(n["src"]), "loc": n["loc"], "raw": n["raw"], "ctx": n["ctx"],
            "tgt_law": n["tgt"], "tgt_title": T(n["tgt"]), "tree": n["which"], "lean_thm": n["thm"],
            "key": n["target"], "status": n["status"],
            "claim": f"「{n['raw']}」は {T(n['tgt'])} の{'附則の' if n['which']=='suppl' else ''}{tgt_desc(n['target'])} を指すと解析したが、現行版では{STJP[n['status']]}（Lean 定理 {n['thm']} で証明済み）"})
    for lid, d in laws.items():
        for r in d["refs"]:
            if r["kind"] == "relative" and r["status"] == "no_antecedent":
                thm = noante_thm.get((lid, json.dumps(r["loc"], sort_keys=True), r["rel"], r["target"]))
                pools["R-REL"].append({"cls": "R-REL", "src_law": lid, "src_title": d["title"], "loc": r["loc"], "raw": r["rel"], "ctx": r["ctx"],
                                       "tgt_law": lid, "tgt_title": d["title"], "lean_thm": thm,
                                       "claim": f"「{r['rel']}」に対応する先行（後続）条項が同じ条・法令内に存在しない" + (f"（Lean 定理 {thm} で証明済み）" if thm else "")})
            if r["kind"] == "relative" and r["status"] == "deleted_article":
                pools["R-REL"].append({"cls": "R-REL", "src_law": lid, "src_title": d["title"], "loc": r["loc"], "raw": r["raw"], "ctx": r["ctx"],
                                       "tgt_law": lid, "tgt_title": d["title"], "claim": f"「{r['raw']}」が指す直前の条（{r['target']}）が削除済み"})
            if r["kind"] == "external" and r["status"] == "law_not_in_force_dataset" and r["loc"]["scope"] == "main":
                pools["LNIF"].append({"cls": "LNIF", "src_law": lid, "src_title": d["title"], "loc": r["loc"], "raw": r["raw"], "ctx": r["ctx"],
                                      "tgt_law": r["law"], "tgt_title": r["law"], "claim": f"引用された法令番号 {r['law'][3:]} の法令が現行法令データ（e-Gov 一括, 2026-12-08 時点で施行中の 8,999 法令）に存在しない"})
        for t in d.get("text_flags", []):
            pools["TXT-DAI"].append({"cls": "TXT-DAI", "src_law": lid, "src_title": d["title"], "loc": t["loc"], "raw": t["raw"], "ctx": t["ctx"],
                                     "claim": f"「{t['raw']}」で条番号の前の「第」が欠落（又は条番号の表記が崩れている）疑い"})
        for s in d["structural"]:
            pools["STRUCT"].append({"cls": "STRUCT", "src_law": lid, "src_title": d["title"], "loc": {"art": s["key"]}, "raw": s.get("title", s.get("shown", "")),
                                    "ctx": json.dumps(s, ensure_ascii=False), "claim": f"構造異常: {s['kind']}（{s}）"})
    for c in json.load(open(ROOT / "data/mis_titles.json")):
        pools["CITE"].append({"cls": "CITE", "src_law": c["law_id"], "src_title": c["title"], "loc": c["loc"], "raw": c["cited_name"], "ctx": c["ctx"],
                              "tgt_law": c["target_law"], "tgt_title": c["target_title"],
                              "claim": f"法令名「…{c['cited_name'][-30:]}」と法令番号 {c['lawnum']} が一致しない（その番号の現行題名は「{c['target_title']}」）"})
    for l in json.load(open(ROOT / "data/textchecks.json")):
        for x in l["repeats"]:
            if repeat_not_error(x):
                continue
            pools["TXT-REP"].append({"cls": "TXT-REP", "src_law": l["law_id"], "src_title": l["title"], "loc": {"art": x["art"], "para": x["para"], "item": x["item"]},
                                     "raw": x["hit"], "ctx": x["ctx"], "claim": f"語の重複「{x['hit']}」"})
        for x in l["brackets"]:
            pools["TXT-BR"].append({"cls": "TXT-BR", "src_law": l["law_id"], "src_title": l["title"], "loc": {"art": x["art"], "para": x["para"], "item": x["item"]},
                                    "raw": "", "ctx": x["sent"], "claim": f"括弧の対応不整合（「」外の（）: {x['paren']}, 「」: {x['quote']}）"})
    return pools


def main():
    random.seed(20261208)
    pools = build_pools(load_laws())
    SAMPLE = {"R-INT": 100, "R-EXT": 120, "R-SUP": 30, "R-REL": 999, "CITE": 60, "TXT-DAI": 999, "TXT-REP": 999, "TXT-BR": 40, "STRUCT": 30, "LNIF": 25}
    cands = []
    summary = {}
    for cls, pool in pools.items():
        k = min(SAMPLE.get(cls, 0), len(pool))
        pick = random.sample(pool, k)
        summary[cls] = {"population": len(pool), "sampled": k}
        cands.extend(pick)
    for i, c in enumerate(cands):
        c["id"] = f"C{i:04d}"
    (ROOT / "data/candidates.json").write_text(json.dumps(cands, ensure_ascii=False, indent=1))
    (ROOT / "data/candidates_summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1))
    print(json.dumps(summary, ensure_ascii=False), len(cands))


if __name__ == "__main__":
    main()
