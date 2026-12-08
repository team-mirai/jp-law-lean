import json
import collections
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from candidates import build_pools, load_laws

ROOT = Path(__file__).resolve().parent.parent
STALE_IDS = {"C0012", "C0144", "C0146", "C0151", "C0157", "C0184", "C0200", "C0203"}


def judged_rows(result_path):
    res = json.load(open(result_path))["result"]
    cands = {c["id"]: c for c in json.load(open(ROOT / "data" / "candidates.json"))}
    rows = []
    for b in res:
        r2 = {x["id"]: x for x in ((b.get("r2") or {}).get("results") or [])}
        for x in (b.get("r1") or {}).get("results", []):
            c = cands.get(x["id"])
            if not c:
                continue
            y = r2.get(x["id"])
            ok = x["verdict"] == "real_error" and y is not None and y["verdict"] == "real_error" and y["agree"]
            rows.append({**c, "r1": x, "r2": y, "confirmed": ok, "severity": y.get("severity") if ok else None})
    (ROOT / "data" / "verified.json").write_text(json.dumps(rows, ensure_ascii=False, indent=1))
    return rows


def main():
    rows = judged_rows(sys.argv[1]) if len(sys.argv) > 1 else json.load(open(ROOT / "data" / "verified.json"))
    rows = [r for r in rows if r["id"] not in STALE_IDS]
    population = {cls: len(pool) for cls, pool in build_pools(load_laws()).items()}
    print("judged", len(rows), "after dropping", len(STALE_IDS), "stale ids")
    by = collections.defaultdict(list)
    for r in rows:
        by[r["cls"]].append(r)
    out = {}
    for cls, v in by.items():
        n = len(v)
        r1 = sum(r["r1"]["verdict"] == "real_error" for r in v)
        cf = sum(r["confirmed"] for r in v)
        pop = population.get(cls, 0)
        out[cls] = {"population": pop, "judged": n, "r1_error": r1, "confirmed": cf, "precision": round(cf / n, 3),
                    "estimate": round(pop * cf / n), "verdicts": dict(collections.Counter(r["r1"]["verdict"] for r in v)),
                    "severity": dict(collections.Counter(r["severity"] for r in v if r["confirmed"])),
                    "fp_types": dict(collections.Counter(r["r1"]["error_type"] for r in v if r["r1"]["verdict"] == "false_positive_parser").most_common(6))}
        print(cls, json.dumps(out[cls], ensure_ascii=False))
    print("estimate total", sum(o["estimate"] for o in out.values()), "confirmed total", sum(o["confirmed"] for o in out.values()))
    (ROOT / "data" / "verify_summary.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
