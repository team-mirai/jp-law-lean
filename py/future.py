import json
import glob
import sys
import collections
import xml.etree.ElementTree as ET
from functools import lru_cache
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import extract as E
from resolve import parse_key, BAD

ROOT = Path(__file__).resolve().parent.parent
XML = ROOT / "data" / "xml"
CUTOFF = "20261208"


@lru_cache(maxsize=None)
def future_versions():
    out = collections.defaultdict(list)
    for d in XML.iterdir():
        law_id, date = d.name.split("_")[:2]
        if date > CUTOFF:
            out[law_id].append(d)
    return {k: sorted(v) for k, v in out.items()}


@lru_cache(maxsize=4096)
def future_tree(law_id):
    vs = future_versions().get(law_id)
    if not vs:
        return None
    path = next(vs[-1].glob("*.xml"))
    main = ET.parse(path).getroot().find(".//MainProvision")
    return [a for a, _ in E.build_articles(main)] if main is not None else None


def resolves_in_future(law_id, target):
    t = future_tree(law_id)
    if t is None or not isinstance(target, str) or "/" not in target:
        return False
    return E.resolve_in_tree(t, parse_key(target)) not in BAD


def target_law(d, r):
    if r["kind"] == "external":
        return r.get("law")
    if r["kind"] in ("internal", "relative", "suppl_to_main"):
        return d["law_id"]
    return None


def main():
    hits = {}
    per_kind = collections.Counter()
    for f in sorted(glob.glob(str(ROOT / "data" / "extracted" / "*.json"))):
        d = json.load(open(f))
        for i, r in enumerate(d["refs"]):
            if r["status"].startswith("missing_"):
                tl = target_law(d, r)
                if tl and resolves_in_future(tl, r["target"]):
                    hits[f"{d['law_id']}#{i}"] = {"tgt_law": tl, "target": r["target"], "raw": r["raw"]}
                    per_kind[(r["kind"], r["status"])] += 1
    (ROOT / "data" / "future_ok.json").write_text(json.dumps(hits, ensure_ascii=False))
    print("not_yet_in_force", len(hits))
    for k, v in per_kind.most_common():
        print(k, v)


if __name__ == "__main__":
    main()
