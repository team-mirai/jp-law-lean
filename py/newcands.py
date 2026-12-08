import json
import sys
import collections
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "py"))
import candidates as C

SCRATCH = ROOT / "data" / "fixcheck"


def key(src, loc, raw):
    return (src, json.dumps(loc, sort_keys=True, ensure_ascii=False), raw)


def main():
    pools = C.build_pools(C.load_laws())
    before = json.load(open(ROOT / "data/before_lean_index.json"))
    old_neg = {key(n["src"], n["loc"], n["raw"]) for n in before["negative"]}
    old_cands = json.load(open(ROOT / "data/candidates.json"))
    old_by_cls = collections.defaultdict(set)
    for c in old_cands:
        old_by_cls[c["cls"]].add(key(c["src_law"], c["loc"], c["raw"]))
    empty = set(json.load(open(SCRATCH / "empty_before.json")))
    newly_bad = {key(n["src_law"], n["loc"], n["raw"]) for n in json.load(open(ROOT / "data/newly_bad.json"))}

    out, counts, skipped = [], {}, {}
    for cls, pool in pools.items():
        if cls in ("R-INT", "R-EXT", "R-SUP"):
            new = [c for c in pool if key(c["src_law"], c["loc"], c["raw"]) not in old_neg]
        elif cls in ("R-REL", "TXT-REP", "TXT-DAI"):
            new = [c for c in pool if key(c["src_law"], c["loc"], c["raw"]) not in old_by_cls[cls]]
        elif cls in ("CITE", "TXT-BR"):
            new = [c for c in pool if c["src_law"] in empty]
        else:
            skipped[cls] = sum(1 for c in pool if c["src_law"] in empty)
            continue
        counts[cls] = len(new)
        for c in new:
            c["origin"] = "was_ok_alt" if key(c["src_law"], c["loc"], c["raw"]) in newly_bad else ("articleless_law" if c["src_law"] in empty else "other_fix")
        out += new
    for i, c in enumerate(out):
        c["id"] = f"N{i:04d}"
    (ROOT / "data/newcands.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print("judge", len(out), counts)
    print("by origin", collections.Counter(c["origin"] for c in out))
    print("not judged (no confirmed errors in the earlier sample)", skipped)


if __name__ == "__main__":
    main()
