"""期間 3 の抜き取り検査の判定 (data/full/audit/results/A<nn>.json) をまとめて data/full/audit.json に書く。

    python3 py/full/audit_collect.py

判定は correct・incorrect・unsure のどれか。束の中の指摘に判定が無ければ、止めて知らせる。
出どころ (読解・機械・定義) ごとの精度と、出どころの件数で重み付けした全体の精度を出す。
"""
import json
import sys
from collections import Counter
from pathlib import Path

D = Path(__file__).resolve().parent.parent.parent / "data" / "full"


def main():
    index = json.loads((D / "audit" / "index.json").read_text())
    final = {x["id"]: x for x in json.loads((D / "final.json").read_text())}
    got = {}
    for f in sorted((D / "audit" / "results").glob("A*.json")):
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
        c = final[x["id"]]
        items.append({"id": x["id"], "law": c["law"], "title": c["title"], "source": c["source"],
                      "family": c["family"], "kind": c["kind"], "stale": c["stale"], "lag": c.get("lag"),
                      "audit": r["audit"], "reason": r.get("reason", ""), "auditor": r.get("auditor", "")})
    by_src = {}
    for s, n in index["population"].items():
        xs = [x for x in items if x["source"] == s]
        k = Counter(x["audit"] for x in xs)
        judged = k["correct"] + k["incorrect"]
        by_src[s] = {"population": n, "audited": len(xs), **k,
                     "precision": round(k["correct"] / judged, 4) if judged else None,
                     "precision_unsure_as_wrong": round(k["correct"] / len(xs), 4) if xs else None}
    total = sum(index["population"].values())
    w = sum(v["population"] * v["precision"] for v in by_src.values() if v["precision"] is not None) / total
    w2 = sum(v["population"] * v["precision_unsure_as_wrong"] for v in by_src.values()
             if v["precision_unsure_as_wrong"] is not None) / total
    out = {"population": index["population"], "by_source": by_src,
           "weighted_precision": round(w, 4), "weighted_precision_unsure_as_wrong": round(w2, 4),
           "by_family": {f"{f}:{a}": n for (f, a), n in sorted(Counter((x["family"], x["audit"]) for x in items).items())},
           "items": items}
    (D / "audit.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print("検査", len(items), dict(Counter(x["audit"] for x in items)))
    print(json.dumps(by_src, ensure_ascii=False))
    print("重み付けの精度", out["weighted_precision"], "保留を誤りに数えると", out["weighted_precision_unsure_as_wrong"])
    print("種類ごと", out["by_family"])


if __name__ == "__main__":
    main()
