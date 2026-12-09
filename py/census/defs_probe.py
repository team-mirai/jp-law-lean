"""定義の検査 (食い違う定義・循環・範囲外の使用) の確定率を、期間 1 の標本 60 法令で測る。

    python3 py/pilot/defs.py survey && python3 py/census/defs_probe.py

候補は py/pilot/checks.py の definitions と同じ形。期間 1 と同じ二次読解 → 反証にかけ、
種類ごとの件数と確定数を data/census/defs_probe.json に書く。全法令にかける種類を決めるのに使う。
"""
import json
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in ("", "pilot", "survey"):
    sys.path.insert(0, str(HERE.parent / p))
from openrouter import load_key  # noqa: E402
import family as F  # noqa: E402
from checks import definitions  # noqa: E402
from read import refs_by_unit  # noqa: E402
from verify import verify_candidate  # noqa: E402
from confirm import refute  # noqa: E402

F.FILL_TITLES = True
D = F.DATA / "census"


def main():
    units = json.loads((F.DATA / "survey" / "units.json").read_text())
    cands = definitions("survey", units)
    for i, c in enumerate(cands):
        c["id"] = f"DEF{i:04d}"
        c["related"] = c.get("related", "")
        c["explanation"] = ""
    rbu = refs_by_unit(units, "survey")
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    key = load_key()
    vc = D / "defs_probe" / "verify"
    rc = D / "defs_probe" / "refute"
    vc.mkdir(parents=True, exist_ok=True)
    rc.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(24) as ex:
        vr = list(ex.map(lambda c: verify_candidate(key, "anthropic/claude-sonnet-5.5", c, units, rbu, by_law, vc), cands))
    for c, r in zip(cands, vr):
        p = r.get("parsed") or {}
        c.update({"verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "v_severity": p.get("severity"),
                  "reason": p.get("reason"), "fix": p.get("fix"), "v_cost": (r.get("usage") or {}).get("cost") or 0})
    up = [c for c in cands if c["verdict"] in ("real_error", "spent_provision")]
    with ThreadPoolExecutor(24) as ex:
        rr = list(ex.map(lambda c: refute(key, "google/gemini-3.1-pro-preview", c, c, units, rbu, by_law, rc), up))
    for c, r in zip(up, rr):
        p = r.get("parsed") or {}
        c.update({"r_verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "r_reason": p.get("reason"),
                  "r_cost": (r.get("usage") or {}).get("cost") or 0})
    for c in cands:
        c["confirmed"] = c.get("r_verdict") == "upheld"
    summary = {k: {"candidates": sum(c["kind"] == k for c in cands),
                   "verify": dict(Counter(c["verdict"] for c in cands if c["kind"] == k)),
                   "confirmed": sum(c["confirmed"] for c in cands if c["kind"] == k)}
               for k in ("conflict", "cycle", "scope_leak")}
    cost = sum(c.get("v_cost", 0) + c.get("r_cost", 0) for c in cands)
    (D / "defs_probe.json").write_text(json.dumps({"summary": summary, "cost_usd": cost, "items": cands},
                                                  ensure_ascii=False, indent=1))
    print(json.dumps(summary, ensure_ascii=False), f"費用 ${cost:.2f}")


if __name__ == "__main__":
    main()
