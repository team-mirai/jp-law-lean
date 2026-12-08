import json, glob, collections
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
OK = {"ok", "ok_alt", "ok_ambiguous"}
BAD = {"missing_article", "missing_paragraph", "missing_item", "deleted_article", "deleted_paragraph", "deleted_item"}
future = json.load(open(ROOT / "data" / "future_ok.json"))
titles, ext, status, kinds = {}, collections.Counter(), collections.Counter(), collections.Counter()
tot = tree_refs = 0
files = sorted(glob.glob(str(ROOT / "data" / "extracted" / "*.json")))
if not files:
    raise SystemExit("data/extracted/ が空です。先に python3 py/extract.py を実行してください")
for f in files:
    d = json.load(open(f))
    titles[d["law_id"]] = d.get("title")
    for i, r in enumerate(d["refs"]):
        tot += 1
        kinds[r["kind"]] += 1
        status[r["status"]] += 1
        tree_refs += r["kind"] in ("internal", "external", "suppl_to_main", "suppl_internal") and (r["status"] in OK or r["status"] in BAD)
        if r["status"] in BAD and f"{d['law_id']}#{i}" not in future and r["kind"] == "external":
            ext[r.get("law")] += 1
li = json.load(open(ROOT / "data" / "lean_index.json"))
lean = {"positive_keys": sum(li["positive"].values()), "positive_thms": len(li["positive"]),
        "alt_keys": sum(li["positive_alt"].values()), "alt_thms": len(li["positive_alt"]),
        "negative": len(li["negative"]), "noante": len(li["noante"]), "noante_unproven": len(li.get("noante_unproven", []))}
out = {"refs_total": tot, "tree_refs": tree_refs, "lean": lean, "status": dict(status), "kinds": dict(kinds),
       "hotspots": [{"law": titles.get(k, k), "n": v} for k, v in ext.most_common(12)]}
(ROOT / "data" / "viz_cache.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
print(json.dumps(out["hotspots"][:5], ensure_ascii=False), tot)
