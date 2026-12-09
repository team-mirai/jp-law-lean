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
from select_versions import CUTOFF, XML, versions

ROOT = Path(__file__).resolve().parent.parent


@lru_cache(maxsize=None)
def future_versions():
    return {law_id: [XML / name for date, name in vs if date > CUTOFF] for law_id, vs in versions().items()}


@lru_cache(maxsize=4096)
def future_tree(law_id, suppl):
    vs = future_versions().get(law_id)
    if not vs:
        return None
    root = ET.parse(next(vs[-1].glob("*.xml"))).getroot()
    if suppl:
        prov = next((sp for sp in root.findall(".//SupplProvision") if not sp.get("AmendLawNum")), None)
        if prov is not None and prov.get("Extract") == "true":
            return None
    else:
        prov = root.find(".//MainProvision")
    return [a for a, _ in E.provision_articles(prov)[0]] if prov is not None else None


def resolves_in_future(law_id, target, suppl):
    t = future_tree(law_id, suppl)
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
    files = sorted(glob.glob(str(ROOT / "data" / "extracted" / "*.json")))
    if not files:
        raise SystemExit("data/extracted/ が空です。先に python3 py/extract.py を実行してください")
    hits = {}
    per_kind = collections.Counter()
    for f in files:
        d = json.load(open(f))
        for i, r in enumerate(d["refs"]):
            if r["status"].startswith("missing_"):
                tl = target_law(d, r)
                if tl and resolves_in_future(tl, r["target"], bool(r.get("suppl"))):
                    hits[f"{d['law_id']}#{i}"] = {"tgt_law": tl, "target": r["target"], "raw": r["raw"]}
                    per_kind[(r["kind"], r["status"])] += 1
    (ROOT / "data" / "future_ok.json").write_text(json.dumps(hits, ensure_ascii=False))
    print("not_yet_in_force", len(hits))
    for k, v in per_kind.most_common():
        print(k, v)


if __name__ == "__main__":
    main()
