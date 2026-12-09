"""標本の確定件数から、全法令 (現行 8,999 件) の件数を推定する。

    python3 py/survey/estimate.py

層ごとに字数の比推定 (標本の確定件数 / 標本の字数 × 層の字数) をとって足し合わせる。
区間は、層の中で法令を復元抽出で引き直すブートストラップ (10,000 回) の 2.5%・97.5% 点。
精度の抜き取り検査 (data/survey/audit.json) があれば、確定のうち検査で誤りとされた割合を引いた値も出す。
反映の遅れの疑い (lag): py/survey/lag.py が、参照先の条項の本文を参照元の現行版の施行日の版と比べて決める
(data/survey/lag.json)。参照先がその日より後に変わったもの、または参照元に未施行の改正が登録されているものが lag。
参照元の追従の改正が e-Gov にまだ載っていないだけ、という可能性を消せないので、それを除いた推定 (no_lag) も出す。
lag.json が無ければ、参照の不整合のうち区分が引く他法令の現行版が参照元より新しいものをすべて lag とする (粗い判定)。
結果は data/survey/estimate.json。
"""
import json
import random
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
D = ROOT / "data" / "survey"
sys.path.insert(0, str(ROOT / "py"))
sys.path.insert(0, str(ROOT / "py" / "pilot"))
B = 10_000


def totals(strata, per_law, key):
    """層ごとの比推定の合計"""
    t = 0.0
    for name, s in strata.items():
        rows = per_law[name]
        x = sum(r["chars"] for r in rows)
        y = sum(key(r) for r in rows)
        t += (y / x if x else 0) * s["chars"]
    return t


def boot(strata, per_law, key, rng):
    out = []
    for _ in range(B):
        res = {name: [rng.choice(rows) for _ in rows] for name, rows in per_law.items()}
        out.append(totals(strata, res, key))
    out.sort()
    return out[int(B * 0.025)], out[int(B * 0.975)]


def lag_flags(items):
    """確定の不整合ごとに、反映の遅れの疑いがあるか"""
    if (D / "lag.json").exists():
        lag = json.loads((D / "lag.json").read_text())
        return {x["id"]: lag[x["id"]]["lag"] for x in items if x["id"] in lag}
    from read import refs_by_unit
    units = json.loads((D / "units.json").read_text())
    rbu = refs_by_unit(units, "survey")
    ver = {line.split("_")[0]: line.split("_")[1] for line in (ROOT / "data" / "current.txt").read_text().split()}
    out = {}
    for x in items:
        if x["family"] != "reference":
            continue
        tl = {t for t, _ in rbu.get(x["unit"], []) if t != x["law"]}
        out[x["id"]] = any(ver.get(t, "") > ver[x["law"]] for t in tl)
    return out


def main():
    sample = json.loads((D / "sample.json").read_text())
    conf = json.loads((D / "confirmed.json").read_text())["items"]
    audit = json.loads((D / "audit.json").read_text()) if (D / "audit.json").exists() else None
    lag = lag_flags([x for x in conf if x["confirmed"]])
    by_law = defaultdict(Counter)
    for x in conf:
        if not x["confirmed"]:
            continue
        if not lag.get(x["id"]):
            by_law[x["law"]]["no_lag"] += 1
        spent = x["verdict"] == "spent_provision"
        by_law[x["law"]]["all"] += 1
        by_law[x["law"]]["spent" if spent else "error"] += 1
        by_law[x["law"]][f"family:{x['family']}"] += 1
        by_law[x["law"]][f"severity:{x.get('v_severity')}"] += 1
    per_law = defaultdict(list)
    for r in sample["laws"]:
        per_law[r["stratum"]].append({**r, "c": by_law[r["id"]]})
    strata = sample["strata"]
    keys = ["all", "error", "spent", "no_lag"] + sorted({k for c in by_law.values() for k in c if ":" in k})
    rng = random.Random(1)
    est = {}
    for k in keys:
        f = (lambda r, k=k: r["c"][k])
        lo, hi = boot(strata, per_law, f, rng)
        est[k] = {"sample": sum(c[k] for c in by_law.values()), "est": round(totals(strata, per_law, f)),
                  "lo": round(lo), "hi": round(hi)}
    by_stratum = {}
    for name, rows in per_law.items():
        x = sum(r["chars"] for r in rows)
        y = sum(r["c"]["all"] for r in rows)
        by_stratum[name] = {"sample_laws": len(rows), "sample_chars": x, "confirmed": y,
                            "per_100k_chars": round(y / x * 1e5, 2) if x else None,
                            "est": round(y / x * strata[name]["chars"]) if x else 0}
    out = {"population": {"laws": sum(s["laws"] for s in strata.values()),
                          "chars": sum(s["chars"] for s in strata.values())},
           "sample": {"laws": len(sample["laws"]), "chars": sum(r["chars"] for r in sample["laws"])},
           "lag_exposed": sum(lag.values()), "estimates": est, "by_stratum": by_stratum}
    if audit:
        ok = sum(1 for a in audit["items"] if a["audit"] == "correct")
        n = sum(1 for a in audit["items"] if a["audit"] in ("correct", "incorrect"))
        p = ok / n if n else None
        out["precision"] = {"audited": n, "correct": ok, "precision": round(p, 3) if p is not None else None,
                            "unsure": sum(1 for a in audit["items"] if a["audit"] == "unsure")}
        if p is not None:
            out["estimates_after_audit"] = {k: {kk: round(v[kk] * p) for kk in ("est", "lo", "hi")}
                                            for k, v in est.items() if k in ("all", "error", "spent", "no_lag")}
    (D / "estimate.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps(out, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
