"""定義の検査を全法令にかける (期間 2 の機械の層)。

    python3 py/census/defs_all.py [--judge] [--workers 32]

1. 法令を系統 (法律と、その題名に「施行」が続く政令・省令) にまとめ、約 300 万字ずつの束にする
2. 束ごとに py/pilot/defs.py の extract / apply_borrowing / compare をかけ、食い違う定義・循環・範囲外の使用を拾う
3. --judge なら、循環と範囲外の使用を期間 1 と同じ二次読解 → 反証にかける。食い違う定義は、標本で 29 件中確定 0 件
   (同じ法令の章ごとの定義が範囲どおりに分かれているもの) だったので、数えるだけにする

束の結果は data/census/defs/<束番号>.json に書き、再実行では書いた束を飛ばす。
応答は data/census/defs_verify/ と data/census/defs_refute/ に保存する。まとめは data/census/defs_summary.json。
"""
import argparse
import json
import sys
import time
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in ("", "pilot", "survey", "census"):
    sys.path.insert(0, str(HERE.parent / p))
from openrouter import load_key  # noqa: E402
import family as F  # noqa: E402
import defs as DF  # noqa: E402
from units import law_units  # noqa: E402
from read import refs_by_unit  # noqa: E402
from verify import verify_candidate  # noqa: E402
from confirm import refute  # noqa: E402
from lawctx import BoundedDict, loose_judges  # noqa: E402

loose_judges()

F.FILL_TITLES = True
D = F.DATA / "census"
OUT = D / "defs"
BATCH_CHARS = 3_000_000


def log(msg):
    line = f"{time.strftime('%Y-%m-%d %H:%M:%S')} {msg}"
    print(line, flush=True)
    with (D / "defs_run.log").open("a") as f:
        f.write(line + "\n")


def families():
    """法令を系統にまとめる。親は、題名が一致するか題名に「施行」が続く法律のうち最も長い題名のもの"""
    cur = F.current_paths()
    t = {lid: F.titles()[lid] for lid in cur}
    acts = sorted({v for k, v in t.items() if "AC" in k}, key=len, reverse=True)
    by_first = {}
    for a in acts:
        by_first.setdefault(a[:2], []).append(a)
    fam = {}
    for lid, title in t.items():
        parent = next((a for a in by_first.get(title[:2], []) if title == a
                       or (title.startswith(a + "施行") and not title.startswith(a + "施行法"))), title)
        fam.setdefault(parent, []).append(lid)
    return list(fam.values())


def batches():
    sizes = json.loads((F.DATA / "survey" / "laws.json").read_text())
    chars = {x["id"]: x["chars"] for x in sizes}
    out, cur, n = [], [], 0
    for fam in sorted(families(), key=lambda f: min(f)):
        s = sum(chars.get(x, 0) for x in fam)
        if cur and n + s > BATCH_CHARS:
            out.append(cur)
            cur, n = [], 0
        cur += sorted(fam, key=lambda x: ("AC" not in x, x))
        n += s
    if cur:
        out.append(cur)
    return out


def run_batch(i, lids):
    units = []
    for lid in lids:
        units += law_units(lid)
    defs, unparsed = DF.extract(units, lids)
    bor = DF.apply_borrowing(defs, units, lids)
    conflicts, nested, cycles, leaks, groups = DF.compare(defs, units, bor, {})

    def brief(k):
        x = defs[k]
        u = units[x["u"]]
        return {"u": x["u"], "off": x["off"], "art": u["art"], "scope_text": x["scope_text"] or "(範囲の語なし)",
                "form": x["form"], "body": x["body"][:300]}
    cands = []
    for c in cycles:
        a = defs[c["defs"][0]]
        cands.append({"check": "definition", "kind": "cycle", "category": "logic", "law": a["law"], "term": a["term"],
                      "unit": a["u"], "off": a["off"], "defs": [brief(k) for k in c["defs"]], "terms": c["terms"]})
    for g in groups:
        x = g["uses"][0]
        cands.append({"check": "definition", "kind": "scope_leak", "category": "logic", "law": g["law"], "term": g["term"],
                      "unit": x["u"], "off": x["off"], "defs": [brief(k) for k in x["defs"]],
                      "uses": [{"u": y["u"], "off": y["off"], "ctx": y["ctx"]} for y in g["uses"][:5]],
                      "n_uses": len(g["uses"])})
    for j, c in enumerate(cands):
        c.update({"id": f"D{i:03d}_{j:04d}", "unit_id": units[c["unit"]]["id"], "related": "", "explanation": ""})
    return {"batch": i, "laws": lids, "defs": len(defs), "unparsed": len(unparsed), "conflicts": len(conflicts),
            "nested": len(nested), "cycles": len(cycles), "leaks": len(leaks), "leak_groups": len(groups),
            "conflict_terms": [{"law": c["law"], "term": c["term"]} for c in conflicts], "candidates": cands}, units


def judge(res, units, lids, key, workers, by_law):
    cands = res["candidates"]
    if not cands:
        return
    # 参照先の表 (refs_by_unit) は系統の members を引くので、束の法令を一時的な系統として渡す
    F.FAMILIES["_batch"] = {"title": "", "name": "束", "ids": lids}
    orig = F.members
    F.members = lambda fam, _o=orig: lids if fam == "_batch" else _o(fam)
    try:
        rbu = refs_by_unit(units, "_batch")
    finally:
        F.members = orig
    vc, rc = D / "defs_verify", D / "defs_refute"
    vc.mkdir(parents=True, exist_ok=True)
    rc.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(workers) as ex:
        vr = list(ex.map(lambda c: verify_candidate(key, "anthropic/claude-sonnet-5.5", c, units, rbu, by_law, vc), cands))
    for c, r in zip(cands, vr):
        p = r.get("parsed") or {}
        c.update({"verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "v_severity": p.get("severity"),
                  "reason": p.get("reason"), "fix": p.get("fix"), "v_cost": (r.get("usage") or {}).get("cost") or 0})
    up = [c for c in cands if c["verdict"] in ("real_error", "spent_provision")]
    with ThreadPoolExecutor(workers) as ex:
        rr = list(ex.map(lambda c: refute(key, "google/gemini-3.1-pro-preview", c, c, units, rbu, by_law, rc), up))
    for c, r in zip(up, rr):
        p = r.get("parsed") or {}
        c.update({"r_verdict": p.get("verdict", "error" if r.get("error") else "unsure"), "r_reason": p.get("reason"),
                  "r_cost": (r.get("usage") or {}).get("cost") or 0})
    for c in cands:
        c["confirmed"] = c.get("r_verdict") == "upheld"
    res["errors"] = sum(c["verdict"] == "error" or c.get("r_verdict") == "error" for c in cands)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--judge", action="store_true")
    ap.add_argument("--workers", type=int, default=32)
    a = ap.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    bs = batches()
    log(f"開始 束 {len(bs)}  法令 {sum(map(len, bs))}  judge={a.judge}")
    key = load_key() if a.judge else None
    by_law = BoundedDict()
    for i, lids in enumerate(bs):
        p = OUT / f"{i:03d}.json"
        if p.exists():
            prev = json.loads(p.read_text())
            if not a.judge or (prev.get("judged") and not prev.get("errors")):
                continue
        t0 = time.time()
        try:
            res, units = run_batch(i, lids)
            if a.judge:
                judge(res, units, lids, key, a.workers, by_law)
                res["judged"] = True
        except Exception as e:  # noqa: BLE001
            import traceback
            log(f"例外 束 {i}: {type(e).__name__}: {str(e)[:200]}")
            with (D / "defs_failures.jsonl").open("a") as f:
                f.write(json.dumps({"batch": i, "error": str(e), "traceback": traceback.format_exc()[-2000:]},
                                   ensure_ascii=False) + "\n")
            continue
        if not res.get("errors"):
            p.write_text(json.dumps(res, ensure_ascii=False, indent=0))
        conf = sum(c.get("confirmed", False) for c in res["candidates"])
        log(f"束 {i}/{len(bs)}  法令 {len(lids)}  定義 {res['defs']}  循環 {res['cycles']}  範囲外 {res['leak_groups']}  "
            f"食い違い {res['conflicts']}  確定 {conf}  依頼失敗 {res.get('errors', 0)}  {time.time() - t0:.0f}s")
    allr = [json.loads(p.read_text()) for p in sorted(OUT.glob("*.json"))]
    cands = [c for r in allr for c in r["candidates"]]
    summary = {"batches": len(allr), "laws": sum(len(r["laws"]) for r in allr),
               "defs": sum(r["defs"] for r in allr), "conflicts": sum(r["conflicts"] for r in allr),
               "nested": sum(r["nested"] for r in allr), "cycles": sum(r["cycles"] for r in allr),
               "leak_groups": sum(r["leak_groups"] for r in allr),
               "judged": dict(Counter(f"{c['kind']}:{c.get('verdict')}" for c in cands)) if a.judge else None,
               "confirmed": dict(Counter(c["kind"] for c in cands if c.get("confirmed"))),
               "cost_usd": round(sum(c.get("v_cost", 0) + c.get("r_cost", 0) for c in cands), 2)}
    (D / "defs_summary.json").write_text(json.dumps({str(k): v for k, v in summary.items()}, ensure_ascii=False, indent=1,
                                                    default=str))
    log(f"終了 {json.dumps(summary, ensure_ascii=False, default=str)}")


if __name__ == "__main__":
    main()
