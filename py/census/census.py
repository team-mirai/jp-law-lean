"""機械検査の候補を全数で判定する (期間 2)。

    python3 py/census/census.py [--limit N] [--workers 16]

1. py/candidates.py の build_pools で、全法令の機械検査の候補を作る。確定の出なかったクラス
   (LNIF・STRUCT・R-SUP。標本で確定 0 件) は外す
2. 全法令版で判定済みの候補 (data/final.json。Claude の読み手と 3 モデルのパネル、裁定) は、その判定を使う
3. 未判定の候補は、期間 1 と同じ二次読解 (py/pilot/verify.py) と反証 (py/survey/confirm.py) にかけ、
   反証が upheld としたものだけを確定とする

応答は data/census/verify/<モデル>/ と data/census/refute/<モデル>/ に保存し、同じ依頼文なら保存済みを使う。
結果は data/census/judged.json。--limit は未判定の候補の先頭 N 件 (並びは乱数の種で固定) だけを判定する。
"""
import argparse
import hashlib
import json
import random
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent / "pilot"))
sys.path.insert(0, str(HERE.parent / "survey"))
from openrouter import load_key  # noqa: E402
import family as F  # noqa: E402
from candidates import build_pools, load_laws  # noqa: E402
from lawctx import Law, BoundedDict, loose_judges  # noqa: E402
from verify import verify_candidate  # noqa: E402
from confirm import refute  # noqa: E402

loose_judges()
F.FILL_TITLES = True  # confirm を読み込むと False になる (期間 1 用) ので戻す

D = F.DATA / "census"
KEEP = ("R-INT", "R-EXT", "R-REL", "CITE", "TXT-DAI", "TXT-BR", "TXT-REP")
CATEGORY = {"R-INT": "reference", "R-EXT": "reference", "R-REL": "reference", "CITE": "reference",
            "TXT-DAI": "wording", "TXT-BR": "wording", "TXT-REP": "wording"}


def cand_key(c):
    return (c["cls"], c["src_law"], json.dumps(c["loc"], sort_keys=True), c["raw"], c["ctx"])


def cand_id(c):
    return "M" + hashlib.sha1("|".join(cand_key(c)).encode()).hexdigest()[:10]


def to_check(c, law):
    """候補を二次読解の形にする。参照の不存在 (R-INT/R-EXT) は、参照先の条を添える broken_ref にする"""
    x = {"id": cand_id(c), "cls": c["cls"], "law": c["src_law"], "raw": c["raw"], "ctx": c["ctx"], "claim": c["claim"],
         "category": CATEGORY[c["cls"]], "unit": law.unit(c["src_law"], c["loc"], c["raw"], c["ctx"]),
         "loc": c["loc"], "related": "", "explanation": ""}
    if c["cls"] in ("R-INT", "R-EXT") and c.get("key"):
        x.update({"check": "broken_ref", "target_law": c["tgt_law"], "key": c["key"], "status": c["status"]})
    else:
        x["check"] = "mech"
    return x


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--verifier", default="anthropic/claude-sonnet-5.5")
    ap.add_argument("--refuter", default="google/gemini-3.1-pro-preview")
    ap.add_argument("--workers", type=int, default=16)
    ap.add_argument("--limit", type=int)
    a = ap.parse_args()
    D.mkdir(parents=True, exist_ok=True)
    pools = build_pools(load_laws())
    prior = {cand_key(c): c for c in json.loads((F.DATA / "final.json").read_text())}
    allc = [c for cls in KEEP for c in pools[cls]]
    done = [c for c in allc if cand_key(c) in prior]
    todo = [c for c in allc if cand_key(c) not in prior]
    random.Random(20261209).shuffle(todo)
    if a.limit:
        todo = todo[:a.limit]
    print("候補", dict(Counter(c["cls"] for c in allc)), "判定済み", len(done), "未判定 (今回)", len(todo), flush=True)

    laws = {}
    for lid in sorted({c["src_law"] for c in todo}):
        laws[lid] = Law(lid)
    checks = [to_check(c, laws[c["src_law"]]) for c in todo]
    by_law = BoundedDict()
    key = load_key()
    vcache = D / "verify" / a.verifier.replace("/", "_")
    rcache = D / "refute" / a.refuter.replace("/", "_")
    vcache.mkdir(parents=True, exist_ok=True)
    rcache.mkdir(parents=True, exist_ok=True)

    def v(x):
        L = laws[x["law"]]
        return verify_candidate(key, a.verifier, x, L.units, L.rbu, by_law, vcache)

    with ThreadPoolExecutor(a.workers) as ex:
        vrecs = list(ex.map(v, checks))
    for x, r in zip(checks, vrecs):
        p = r.get("parsed") or {}
        x.update({"verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "v_severity": p.get("severity"),
                  "v_category": p.get("category"), "v_type": p.get("type"), "reason": p.get("reason"),
                  "fix": p.get("fix"), "v_cost": (r.get("usage") or {}).get("cost") or 0})
    print("二次読解", dict(Counter(x["verdict"] for x in checks)), flush=True)

    up = [x for x in checks if x["verdict"] in ("real_error", "spent_provision")]

    def rf(x):
        L = laws[x["law"]]
        return refute(key, a.refuter, x, x, L.units, L.rbu, by_law, rcache)

    with ThreadPoolExecutor(a.workers) as ex:
        rrecs = list(ex.map(rf, up))
    for x, r in zip(up, rrecs):
        p = r.get("parsed") or {}
        x.update({"r_verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "r_reason": p.get("reason"),
                  "r_decisive": p.get("decisive"), "r_cost": (r.get("usage") or {}).get("cost") or 0})
    items = []
    for x in checks:
        u = laws[x["law"]].units[x["unit"]] if x["unit"] is not None else None
        items.append({**{k: v for k, v in x.items() if k not in ("related", "explanation")},
                      "unit_id": u["id"] if u else None, "basis": "census",
                      "confirmed": x.get("r_verdict") == "upheld",
                      "stale": x.get("r_verdict") == "upheld" and x["verdict"] == "spent_provision"})
    for c in done:
        p = prior[cand_key(c)]
        items.append({"id": cand_id(c), "cls": c["cls"], "law": c["src_law"], "raw": c["raw"], "ctx": c["ctx"],
                      "claim": c["claim"], "loc": c["loc"], "category": CATEGORY[c["cls"]], "basis": "prior:" + p["basis"],
                      "verdict": p["category"], "v_severity": p["severity"], "prior_id": p["id"],
                      "confirmed": bool(p["final"] or p["stale"]), "stale": bool(p["stale"])})
    cost = {"verify": sum(x.get("v_cost", 0) for x in items), "refute": sum(x.get("r_cost", 0) or 0 for x in items)}
    out = D / ("judged.json" if not a.limit else f"judged_limit{a.limit}.json")
    out.write_text(json.dumps({"verifier": a.verifier, "refuter": a.refuter, "cost_usd": cost,
                               "population": dict(Counter(c["cls"] for c in allc)), "items": items},
                              ensure_ascii=False, indent=1))
    print("反証", len(up), dict(Counter(x.get("r_verdict") for x in up)))
    conf = [x for x in items if x["confirmed"]]
    print("確定", len(conf), dict(Counter((x["cls"], x["stale"]) for x in conf)),
          f"費用 二次読解 ${cost['verify']:.2f} 反証 ${cost['refute']:.2f}")


if __name__ == "__main__":
    main()
