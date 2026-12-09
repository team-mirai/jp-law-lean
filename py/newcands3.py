import json
import sys
import collections
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "py"))
import candidates as C

SKIP = {"LNIF", "STRUCT"}


def key(c):
    return (c["cls"], c["src_law"], json.dumps(c["loc"], sort_keys=True, ensure_ascii=False), c["raw"])


def main():
    before = {tuple(k) for k in json.load(open(ROOT / "data/fixcheck/pools_before_round3.json"))}
    cause = {(n["src_law"], json.dumps(n["loc"], sort_keys=True, ensure_ascii=False), n["raw"]): n.get("cause", "")
             for n in json.load(open(ROOT / "data/fixcheck/seamA_newly_bad.json"))}
    pools = C.build_pools(C.load_laws())
    out = []
    for cls in sorted(pools):
        if cls in SKIP:
            continue
        for c in pools[cls]:
            if key(c) in before:
                continue
            c["origin"] = "rrel_census" if cls == "R-REL" else (cause.get(key(c)[1:]) or "other_fix")
            out.append(c)
    for i, c in enumerate(out):
        c["id"] = f"M{i:04d}"
    (ROOT / "data/newcands3.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print("judge", len(out), dict(collections.Counter(c["cls"] for c in out)))
    print("by origin", dict(collections.Counter(c["origin"] for c in out)))


if __name__ == "__main__":
    main()
