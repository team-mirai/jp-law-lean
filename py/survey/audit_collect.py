"""抜き取り検査の判定 (data/survey/audit/results/P<nn>.json) をまとめて data/survey/audit.json に書く。

    python3 py/survey/audit_collect.py

判定は correct (条文の誤り・不整合と言える)、incorrect (言えない)、unsure (本文だけでは決められない) のどれか。
束の中の指摘に判定が無ければ、止めて知らせる。
"""
import json
import sys
from collections import Counter
from pathlib import Path

D = Path(__file__).resolve().parent.parent.parent / "data" / "survey"


def main():
    index = json.loads((D / "audit" / "index.json").read_text())
    conf = {x["id"]: x for x in json.loads((D / "confirmed.json").read_text())["items"]}
    got = {}
    for f in sorted((D / "audit" / "results").glob("P*.json")):
        for r in json.loads(f.read_text()):
            got[r["id"]] = r
    missing = [x["id"] for x in index["items"] if x["id"] not in got]
    if missing:
        sys.exit(f"判定の無い指摘 {len(missing)} 件: {missing[:10]}")
    items = []
    for x in index["items"]:
        r = got[x["id"]]
        if r["audit"] not in ("correct", "incorrect", "unsure"):
            sys.exit(f"{x['id']}: 判定 {r['audit']} は使えない")
        c = conf[x["id"]]
        items.append({"id": x["id"], "law": c["law"], "family": c["family"], "kind": c["kind"],
                      "verdict": c["verdict"], "audit": r["audit"], "reason": r.get("reason", ""),
                      "spent": r.get("spent"), "auditor": r.get("auditor", "")})
    (D / "audit.json").write_text(json.dumps({"population": index["population"], "items": items},
                                             ensure_ascii=False, indent=1))
    print("検査", len(items), dict(Counter(x["audit"] for x in items)))
    print("種類ごと", dict(Counter((x["family"], x["audit"]) for x in items)))


if __name__ == "__main__":
    main()
