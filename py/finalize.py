import json
import math
import re
import sys
import collections
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = ROOT / "data"
sys.path.insert(0, str(ROOT / "py"))

GONE = {"C0012", "C0144", "C0146", "C0151", "C0157", "C0184", "C0200", "C0203"}
OVERRIDE = {"N0125": {"verdict": "stale_in_spent_provision", "severity": "slip",
                      "why": "N0124 と同じ第22条。附則第12条は平成15年4月前の退職者に限った一回限りの納付（fable が委任元の原文で確認）"},
            "M0034": {"verdict": "not_error_convention", "severity": "none",
                      "why": "「新規則」は第1条で平成9年改正後の航空法施行規則と定義され、版を明示して引いている。同じ形の N0089・N0091・N0115・N0166・N0168 を起草慣行上正しいとした前回の判定に揃える"}}
PANEL_SIZE = 3
ERROR_LIKE = {"real_error", "stale_in_spent_provision"}
CLAIM_TARGET = re.compile(r" の(?:附則の)?(第[^ ]+) を指すと解析したが、現行版では(.+?)（Lean 定理")
TARGET_DESC = re.compile(r"第(\d+)条((?:の\d+)*)(?:第(\d+)項)?(?:第(\d+)号((?:の\d+)*))?")


def lean_thms():
    from candidates import STJP
    status_of = {v: k for k, v in STJP.items()}
    li = json.loads((D / "lean_index.json").read_text())
    fail = {(n["src"], n["tgt"], n["which"], n["target"], n["status"]): n["thm"] for n in li["negative"]}
    noante = {(n["src"], json.dumps(n["loc"], sort_keys=True), n["rel"]): n["thm"] for n in li["noante"]}

    def thm(c):
        m = CLAIM_TARGET.search(c.get("claim") or "")
        if m:
            d = TARGET_DESC.fullmatch(m[1])
            art = "_".join([d[1]] + re.findall(r"\d+", d[2]))
            item = "_".join([d[4]] + re.findall(r"\d+", d[5])) if d[4] else ""
            return fail.get((c["src_law"], c["tgt_law"], c["tree"], f"{art}/{d[3] or ''}/{item}", status_of[m[2]]))
        if (c.get("lean_thm") or "").startswith("noante_"):
            return noante.get((c["src_law"], json.dumps(c["loc"], sort_keys=True), c["raw"]))
        return None
    return thm


def adjudication():
    res = json.loads((D / "adjudicate" / "result.json").read_text())
    res3 = json.loads((D / "adjudicate" / "result_new3.json").read_text())
    by = collections.defaultdict(list)
    for a in res["adjudications"] + res3["adjudications"]:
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


def pool_key(c):
    return (c["cls"], c["src_law"], json.dumps(c["loc"], sort_keys=True), c["raw"])


def estimates(rs, pools):
    rs = [r for r in rs if r["in_pool"]]
    judged = {pool_key(r) for r in rs}
    out = {}
    for cls, pool in pools.items():
        pop = len(pool)
        samp = [r for r in rs if r["set"] == "sample" and r["cls"] == cls]
        new = [r for r in rs if r["set"] == "new" and r["cls"] == cls]
        row = {"population": pop, "sampled": len(samp), "new_census": len(new)}
        if cls in CENSUS:
            row["unjudged"] = sum(pool_key(c) not in judged for c in pool)
        for cat in ("final", "stale"):
            k = sum(r[cat] for r in samp)
            kn = sum(r[cat] for r in new)
            if cls in CENSUS:
                row[cat] = {"k": k + kn, "est": k + kn, "lo": k + kn, "hi": k + kn + row["unjudged"]}
                continue
            rest = pop - len(new)
            lo, hi = wilson(k, len(samp))
            row[cat] = {"k": k + kn, "est": round(rest * k / len(samp)) + kn if samp else kn,
                        "lo": round(rest * lo) + kn, "hi": round(rest * hi) + kn}
        out[cls] = row
    return out


def rows(pools):
    thm = lean_thms()
    current = {pool_key(c) for pool in pools.values() for c in pool}
    base = lambda c: {**{k: c.get(k) for k in ("id", "cls", "src_law", "src_title", "loc", "raw", "ctx", "tgt_law", "tgt_title", "claim")},
                      "lean_thm": thm(c)}
    out = []
    old_votes = panel_votes("crossjudge")
    judged_ids = {x["id"] for x in json.loads((D / "crossjudge" / "items.json").read_text())}
    for r in json.loads((D / "verified.json").read_text()):
        if r["id"] in GONE:
            continue
        real, n, psev = majority(old_votes.get(r["id"], {}))
        out.append({**base(r),
                    "set": "sample", "claude": r["confirmed"], "claude_severity": r["severity"],
                    "panel_judged": r["id"] in judged_ids, "panel_real": real, "panel_n": n, "panel_severity": psev})
    for cands, verdicts, panel, err in (("newcands.json", "verified_new_raw.json", "crossjudge_new", {"real_error"}),
                                        ("newcands3.json", "verified_new3_raw.json", "crossjudge_new3", ERROR_LIKE)):
        votes = panel_votes(panel)
        raw = json.loads((D / verdicts).read_text())["result"]
        r1 = {x["id"]: x for b in raw for x in b["r1"]}
        r2 = {x["id"]: x for b in raw for x in b["r2"]}
        for c in json.loads((D / cands).read_text()):
            a, b = r1[c["id"]], r2.get(c["id"])
            confirmed = a["verdict"] in err and bool(b and b["agree"]) and (b or a)["verdict"] in err
            real, n, psev = majority(votes.get(c["id"], {}))
            out.append({**base(c),
                        "set": "new", "origin": c["origin"], "claude": confirmed,
                        "claude_severity": (b or a)["severity"] if confirmed else "none",
                        "r1": a, "r2": b, "panel_judged": True, "panel_real": real, "panel_n": n, "panel_severity": psev})
    for c in json.loads((D / "newcands2.json").read_text()):
        out.append({**base(c),
                    "set": "new", "origin": c["origin"], "claude": False, "claude_severity": "none", "manual": c["manual"],
                    "panel_judged": False, "panel_real": 0, "panel_n": 0, "panel_severity": "none"})
    short = [r["id"] for r in out if r["panel_judged"] and r["panel_n"] != PANEL_SIZE]
    if short:
        raise SystemExit(f"パネルの票が {PANEL_SIZE} つ揃っていない候補: {short}")
    adj, tags = adjudication()
    for r in out:
        maj = r["panel_judged"] and r["panel_real"] * 2 > r["panel_n"]
        if r.get("manual"):
            r["basis"], r["category"], r["severity"] = "manual", r["manual"]["verdict"], "none"
        elif r["claude"] and maj:
            t = tags.get(r["id"]) or r["r2"]
            r["basis"] = "claude+panel"
            r["category"] = t["verdict"]
            r["severity"] = r["claude_severity"] if t["verdict"] == "real_error" else t["severity"]
        elif r["panel_judged"] and r["claude"] != maj:
            a = adj[r["id"]]
            r["basis"] = "adjudicated"
            r["category"], r["severity"] = a["verdict"], a["severity"]
        else:
            r["basis"], r["category"], r["severity"] = "rejected", "not_error", "none"
        r["in_pool"] = pool_key(r) in current
        r["final"] = r["in_pool"] and r["category"] == "real_error"
        r["stale"] = r["in_pool"] and r["category"] == "stale_in_spent_provision"
    return out


def main():
    from candidates import build_pools, load_laws
    pools = build_pools(load_laws())
    rs = rows(pools)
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
        "judged_in_pool": sum(r["in_pool"] for r in rs),
        "left_pool": dict(collections.Counter(r["cls"] for r in rs if not r["in_pool"])),
        "estimates": estimates(rs, pools),
        "category_by_basis": {f"{b}|{c}": n for (b, c), n in collections.Counter((r["basis"], r["category"]) for r in rs).items()},
    }
    (D / "final.json").write_text(json.dumps(rs, ensure_ascii=False, indent=1))
    (D / "final_summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1))
    print(json.dumps(summary, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
