"""系統の結果を CSV・JSONL・SQLite に書き出す (data/pilot/<系統>/out/)。列の定義は docs/pilot/SCHEMA.md。

    python3 py/pilot/export.py appi
"""
import csv
import json
import sqlite3
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import family as F  # noqa: E402
from read import label  # noqa: E402

TABLES = {
    "units": ["unit", "unit_id", "law_id", "law_title", "scope", "article", "paragraph", "item", "subitem", "label",
              "caption", "text"],
    "faults": ["fault_id", "law_id", "law_title", "unit_id", "location", "category", "type", "severity", "spent",
               "summary", "fix", "evidence_kind", "quote", "source", "verifier", "lean_theorem"],
    "candidates": ["candidate_id", "check", "law_id", "unit_id", "category", "claim", "verdict", "severity", "reason",
                   "verifier"],
    "norms": ["norm_id", "unit", "unit_id", "law_id", "kind", "subject", "offset", "quote"],
    "refs": ["ref_id", "law_id", "unit_id", "offset", "raw", "target_law_id", "target_tree", "target_key", "status",
             "lean_check"],
}


def key_str(k):
    a, p, i = k
    return "_".join(map(str, a)) + "/" + ("" if p is None else str(p)) + "/" + ("" if i is None else "_".join(map(str, i)))


def rows(fam):
    d = F.out_dir(fam)
    units = json.loads((d / "units.json").read_text())
    faults = json.loads((d / "faults.json").read_text())
    ver = json.loads((d / "verified.json").read_text())["items"]
    reading = json.loads((d / "reading.json").read_text())
    idx = json.loads((d / "lean_index.json").read_text())
    from gen_lean import ref_list
    linked, target_only, _ = ref_list(fam, units)
    t = F.titles()
    out = {"units": [], "faults": [], "candidates": [], "norms": [], "refs": []}
    for n, u in enumerate(units):
        out["units"].append([n, u["id"], u["law"], t[u["law"]], u["scope"], u["art"], u["para"], u["item"],
                             "/".join(u["sub"]), label(u), u["caption"], u["text"]])
    lean_faults = set(idx["faults"])
    for f in faults:
        ev = f["evidence"]
        q = ev.get("quote") or ev.get("raw") or ""
        out["faults"].append([f["id"], f["law"], f["title"], f["unit_id"], f["where"], f["category"], f["type"],
                              f["severity"], int(f["spent"]), f["summary"], f["fix"], ev["kind"], q, f["source"],
                              f["verifier"], ("f_" + f["id"] + "_ok") if f["id"] in lean_faults else ""])
    from verify import claim_of
    for c in ver:
        out["candidates"].append([c["id"], c["check"], c["law"], units[c["unit"]]["id"] if c.get("unit") is not None else None,
                                  c.get("v_category") or c["category"], claim_of(c, units), c["verdict"],
                                  c.get("v_severity"), c.get("reason"), c["verifier"]])
    for i, x in enumerate(reading["norms"]):
        out["norms"].append([f"N{i:05d}", x["u"], units[x["u"]]["id"], units[x["u"]]["law"], x["kind"], x["subject"],
                             x["off"], x["quote"]])
    for i, r in enumerate(linked + target_only):
        out["refs"].append([f"F{i:05d}", r["law"], units[r["u"]]["id"] if r["u"] is not None else None, r["off"], r["raw"],
                            r["tgt"], r["which"], key_str(r["key"]), r["status"],
                            "Ref.check" if i < len(linked) else "Ref.checkTarget"])
    return out


def main():
    fam = F.arg_family()
    od = F.out_dir(fam) / "out"
    od.mkdir(exist_ok=True)
    data = rows(fam)
    db = od / f"{fam}.sqlite"
    if db.exists():
        db.unlink()
    con = sqlite3.connect(db)
    for name, cols in TABLES.items():
        rs = data[name]
        with open(od / f"{name}.csv", "w", newline="", encoding="utf-8") as fh:
            w = csv.writer(fh)
            w.writerow(cols)
            w.writerows(rs)
        with open(od / f"{name}.jsonl", "w", encoding="utf-8") as fh:
            for r in rs:
                fh.write(json.dumps(dict(zip(cols, r)), ensure_ascii=False) + "\n")
        con.execute(f"CREATE TABLE {name} ({', '.join(chr(34) + c + chr(34) for c in cols)})")
        con.executemany(f"INSERT INTO {name} VALUES ({', '.join('?' * len(cols))})", rs)
        print(name, len(rs))
    con.commit()
    con.close()


if __name__ == "__main__":
    main()
