"""期間 2 (機械の層の全数) の確定を集計する。

    python3 py/census/summary.py

入力: data/census/judged.json (機械検査の候補の全数判定)、data/census/defs/*.json (定義の検査)
出力: data/census/confirmed.json (確定の一覧。米国版に揃えた種類と型を付ける)、data/census/summary.json (集計)
"""
import json
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in ("", "pilot"):
    sys.path.insert(0, str(HERE.parent / p))
import family as F  # noqa: E402
from taxonomy import of_main  # noqa: E402

D = F.DATA / "census"


def main():
    j = json.loads((D / "judged.json").read_text())
    out = []
    for x in j["items"]:
        if not x["confirmed"]:
            continue
        fam, kind = of_main(x["cls"], x["stale"])
        out.append({"id": x["id"], "source": "mechanical", "cls": x["cls"], "law": x["law"], "title": F.titles()[x["law"]],
                    "loc": x.get("loc"), "unit_id": x.get("unit_id"), "raw": x["raw"], "ctx": x["ctx"], "claim": x["claim"],
                    "family": fam, "kind": kind, "stale": x["stale"], "severity": x.get("v_severity"),
                    "basis": "proved" if x["cls"] in ("R-INT", "R-EXT", "R-REL") else "mechanical",
                    "judged_by": x["basis"], "reason": x.get("reason"), "r_reason": x.get("r_reason")})
    defs = [json.loads(p.read_text()) for p in sorted((D / "defs").glob("*.json"))]
    dc = [c for b in defs for c in b["candidates"]]
    for c in dc:
        if not c.get("confirmed"):
            continue
        kind = "circular_definition" if c["kind"] == "cycle" else "ambiguous_term"
        out.append({"id": c["id"], "source": "definition", "cls": "DEF-" + c["kind"], "law": c["law"],
                    "title": F.titles()[c["law"]], "unit_id": c["unit_id"], "raw": c["term"],
                    "ctx": " / ".join(u["ctx"] for u in c.get("uses", [])[:2]), "claim": f"{c['kind']}: {c['term']}",
                    "family": "logic", "kind": kind, "stale": c.get("verdict") == "spent_provision",
                    "severity": c.get("v_severity"), "basis": "mechanical", "judged_by": "census",
                    "reason": c.get("reason"), "r_reason": c.get("r_reason")})
    summary = {
        "mechanical": {"population": j["population"],
                       "judged": dict(Counter(x["basis"].split(":")[0] for x in j["items"])),
                       "verify": dict(Counter(x["verdict"] for x in j["items"] if x["basis"] == "census")),
                       "refute": dict(Counter(x.get("r_verdict") for x in j["items"] if x.get("r_verdict"))),
                       "cost_usd": j["cost_usd"]},
        "definitions": {"laws": sum(len(b["laws"]) for b in defs), "defs": sum(b["defs"] for b in defs),
                        "conflicts": sum(b["conflicts"] for b in defs), "cycles": sum(b["cycles"] for b in defs),
                        "leak_groups": sum(b["leak_groups"] for b in defs),
                        "verify": dict(Counter(f"{c['kind']}:{c.get('verdict')}" for c in dc)),
                        "cost_usd": round(sum(c.get("v_cost", 0) + c.get("r_cost", 0) for c in dc), 2)},
        "confirmed": len(out),
        "confirmed_current": sum(not x["stale"] for x in out),
        "confirmed_stale": sum(x["stale"] for x in out),
        "by_cls": {k: dict(v) for k, v in _by(out, "cls").items()},
        "by_family_kind": dict(Counter(f"{x['family']}/{x['kind']}" for x in out)),
        "by_basis": dict(Counter(x["basis"] for x in out)),
        "laws": len({x["law"] for x in out}),
    }
    (D / "confirmed.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    (D / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1))
    print(json.dumps(summary, ensure_ascii=False, indent=1))


def _by(xs, k):
    out = {}
    for x in xs:
        out.setdefault(x[k], Counter())["stale" if x["stale"] else "current"] += 1
    return out


if __name__ == "__main__":
    main()
