import json
import math
import sys
import collections
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = ROOT / "data"
GONE = {"C0012", "C0144", "C0146", "C0151", "C0157", "C0184", "C0200", "C0203"}
OVERRIDE = {"N0125": {"verdict": "stale_in_spent_provision", "severity": "slip",
                      "why": "N0124 と同じ第22条。附則第12条は平成15年4月前の退職者に限った一回限りの納付（fable が委任元の原文で確認）"}}


def adjudication():
    res = json.loads((D / "adjudicate" / "result.json").read_text())
    by = collections.defaultdict(list)
    for a in res["adjudications"]:
        by[a["id"]].append(a)
    adj = {}
    for i, xs in by.items():
        verdicts = {x["verdict"] for x in xs}
        sev = "strong" if all(x["severity"] == "strong" for x in xs) else ("slip" if any(x["severity"] != "none" for x in xs) else "none")
        adj[i] = {"verdict": xs[0]["verdict"], "severity": sev} if len(verdicts) == 1 else None
    adj.update(OVERRIDE)
    tags = {}
    for b in res["tags"]:
        for t in b["tags"]:
            tags[t["id"]] = t
        for c in b["check"]:
            tags[c["id"]] = c
    return adj, tags


def panel_votes(folder):
    votes = collections.defaultdict(dict)
    for f in (D / folder).glob("*_b*.json"):
        r = json.loads(f.read_text())
        for i, x in r["results"].items():
            votes[i][r["model"].split("/")[-1]] = x
    return votes


def majority(v):
    real = [x for x in v.values() if x.get("verdict") == "real_error"]
    sev = collections.Counter(x.get("severity") for x in real).most_common(1)
    return len(real), len(v), (sev[0][0] if sev else "none")


CENSUS = {"R-REL", "TXT-DAI", "TXT-REP"}


def wilson(k, n, z=1.96):
    if n == 0:
        return 0.0, 0.0
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, c - h), min(1.0, c + h)


def estimates(rs):
    sys.path.insert(0, str(ROOT / "py"))
    import candidates as C
    pools = {k: len(v) for k, v in C.build_pools(C.load_laws()).items()}
    out = {}
    for cls, pop in pools.items():
        samp = [r for r in rs if r["set"] == "sample" and r["cls"] == cls]
        new = [r for r in rs if r["set"] == "new" and r["cls"] == cls]
        row = {"population": pop, "sampled": len(samp), "new_census": len(new)}
        for cat in ("final", "stale"):
            k = sum(r[cat] for r in samp)
            kn = sum(r[cat] for r in new)
            if cls in CENSUS:
                row[cat] = {"k": k + kn, "est": k + kn, "lo": k + kn, "hi": k + kn}
                continue
            rest = pop - len(new)
            lo, hi = wilson(k, len(samp))
            row[cat] = {"k": k + kn, "est": round(rest * k / len(samp)) + kn if samp else kn,
                        "lo": round(rest * lo) + kn, "hi": round(rest * hi) + kn}
        out[cls] = row
    return out


def rows():
    out = []
    old_votes = panel_votes("crossjudge")
    judged_ids = {x["id"] for x in json.loads((D / "crossjudge" / "items.json").read_text())}
    for r in json.loads((D / "verified.json").read_text()):
        if r["id"] in GONE:
            continue
        real, n, psev = majority(old_votes.get(r["id"], {}))
        out.append({**{k: r.get(k) for k in ("id", "cls", "src_law", "src_title", "loc", "raw", "ctx", "tgt_law", "tgt_title", "claim")},
                    "set": "sample", "claude": r["confirmed"], "claude_severity": r["severity"],
                    "panel_judged": r["id"] in judged_ids, "panel_real": real, "panel_n": n, "panel_severity": psev})
    new_votes = panel_votes("crossjudge_new")
    raw = json.loads((D / "verified_new_raw.json").read_text())["result"]
    r1 = {x["id"]: x for b in raw for x in b["r1"]}
    r2 = {x["id"]: x for b in raw for x in b["r2"]}
    for c in json.loads((D / "newcands.json").read_text()):
        a, b = r1[c["id"]], r2.get(c["id"])
        confirmed = a["verdict"] == "real_error" and bool(b and b["agree"])
        real, n, psev = majority(new_votes.get(c["id"], {}))
        out.append({**{k: c.get(k) for k in ("id", "cls", "src_law", "src_title", "loc", "raw", "ctx", "tgt_law", "tgt_title", "claim")},
                    "set": "new", "origin": c["origin"], "claude": confirmed,
                    "claude_severity": (b or a)["severity"] if confirmed else "none",
                    "r1": a, "r2": b, "panel_judged": True, "panel_real": real, "panel_n": n, "panel_severity": psev})
    for c in json.loads((D / "newcands2.json").read_text()):
        out.append({**{k: c.get(k) for k in ("id", "cls", "src_law", "src_title", "loc", "raw", "ctx", "tgt_law", "tgt_title", "claim")},
                    "set": "new", "origin": c["origin"], "claude": False, "claude_severity": "none", "manual": c["manual"],
                    "panel_judged": False, "panel_real": 0, "panel_n": 0, "panel_severity": "none"})
    adj, tags = adjudication()
    for r in out:
        maj = r["panel_judged"] and r["panel_real"] * 2 > r["panel_n"]
        if r.get("manual"):
            r["basis"], r["category"], r["severity"] = "manual", r["manual"]["verdict"], "none"
        elif r["claude"] and maj:
            t = tags[r["id"]]
            r["basis"] = "claude+panel"
            r["category"] = t["verdict"]
            r["severity"] = r["claude_severity"] if t["verdict"] == "real_error" else t["severity"]
        elif r["panel_judged"] and r["claude"] != maj:
            a = adj[r["id"]]
            r["basis"] = "adjudicated"
            r["category"], r["severity"] = a["verdict"], a["severity"]
        else:
            r["basis"], r["category"], r["severity"] = "rejected", "not_error", "none"
        r["final"] = r["category"] == "real_error"
        r["stale"] = r["category"] == "stale_in_spent_provision"
    return out


def main():
    rs = rows()
    (D / "final.json").write_text(json.dumps(rs, ensure_ascii=False, indent=1))
    fin = [r for r in rs if r["final"]]
    stale = [r for r in rs if r["stale"]]
    summary = {
        "final": len(fin),
        "stale_in_spent_provision": len(stale),
        "by_set": dict(collections.Counter(r["set"] for r in fin)),
        "by_cls": dict(collections.Counter(r["cls"] for r in fin)),
        "severity": dict(collections.Counter(r["severity"] for r in fin)),
        "stale_by_cls": dict(collections.Counter(r["cls"] for r in stale)),
        "stale_severity": dict(collections.Counter(r["severity"] for r in stale)),
        "estimates": estimates(rs),
        "category_by_basis": {f"{b}|{c}": n for (b, c), n in collections.Counter((r["basis"], r["category"]) for r in rs).items()},
    }
    (D / "final_summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1))
    print(json.dumps(summary, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
