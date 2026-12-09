"""期間 4 段 C の測定: 参照の文字列も原文と照合する版 (パイロットの `Ref.check`) を 1 モジュールだけ作り、
ビルドの時間と最大メモリを測る。全法令に広げるかどうかは、この値から決める (docs/PLAN_LEAN.md 段 C)。

手元に XML がある法令 (data/xml) のうち、実在を確かめた参照 (data/lean4/groups.json の main) を持つ法令を
ID の順に取り、参照が約 12,000 件になるまで集める (段 A のモジュールと同じ大きさ)。
法令ごとに `py/extract.py` の抽出をかけ直して参照の文字列と文脈を得て、区分の文言の中の位置を求める。
文字列の照合 (`Ref.check` の Python の写し) に通る参照は `Ref.check`、通らないもの
(「同条」「前項」など番号が読めないもの) は `Ref.checkTarget` にする。
区分の一覧は定理ごとに、その定理の 100 参照が使う区分だけを持たせる。

使い方: python3 py/lean4/measure_text.py [参照の数 (既定 12000)]
出力: lean/JpLaw/Full/Measure/T000.lean (ビルドの既定には入れない)、data/lean4/measure_text.json (参照の数ごとの記録)
"""
import json
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "py"))
sys.path.insert(0, str(ROOT / "py" / "pilot"))
sys.path.insert(0, str(ROOT / "py" / "lean4"))
import extract as E  # noqa: E402
from units import law_units  # noqa: E402
from gen_lean import agrees, cl, s_lit, find_pos  # noqa: E402
from gen_kernel import load_trees, parse_key, key_term, pos_term  # noqa: E402
from gen_faults import locate  # noqa: E402

LEAN = ROOT / "lean"
OUT = LEAN / "JpLaw" / "Full" / "Measure"
KNUM = set("〇一二三四五六七八九十百千")


def raw_end(t, off, n):
    """`rawEnd` の写し: 参照の文字列の直後に番号の続きが無い"""
    rest = t[off + n:]
    if len(rest) >= 2:
        c, d = rest[0], rest[1]
        return c not in KNUM and not (c == "の" and d in KNUM) and not (c == "第" and d in KNUM)
    return not rest or rest[0] not in KNUM


def ref_check(t, off, raw, key):
    """`Ref.check` の写し (holdsAt は位置が見つかったことで済んでいる)"""
    return bool(raw) and t[off:off + len(raw)] == raw and agrees(raw, key) and raw_end(t, off, len(raw))


TARGET_REFS = int(sys.argv[1]) if len(sys.argv) > 1 else 12000
TOTAL_CHARS_ESTIMATE = 115_000_000  # 計画の見積もり: 参照のある区分の文言の総字数


def main():
    groups = json.loads((ROOT / "data" / "lean4" / "groups.json").read_text())
    cur = {l.split("_")[0]: l for l in (ROOT / "data" / "current.txt").read_text().split()}
    have = {p.name.split("_")[0] for p in (ROOT / "data" / "xml").iterdir()}
    idx = json.loads((ROOT / "data" / "index.json").read_text())
    trees = load_trees()
    refs, units, uix, laws, skipped = [], [], {}, [], 0
    for lid in sorted(groups):
        if lid not in have or "main" not in groups[lid]:
            continue
        ok = {(t, k) for t, ks in groups[lid]["main"] for k in ks}
        ex = E.process_law((str(E.XML_DIR / cur[lid]), (idx["titles"], idx["lawnums"])))
        us = law_units(lid)
        seen = set()
        for r in ex["refs"]:
            kind = r["kind"]
            law = lid if kind != "external" else r.get("law")
            which = "suppl" if (kind == "suppl_internal" or (kind == "external" and r.get("suppl"))) else "main"
            tname = ("T_" if which == "main" else "S_") + str(law)
            if (tname, r["target"]) not in ok:
                continue
            loc = r["loc"]
            scope = "main" if loc["scope"] == "main" else "suppl"
            cands = [u for u in us if u["scope"] == scope and u["art"] == loc["art"] and u["para"] == str(loc["para"])
                     and (u["item"] or None) == (loc.get("item") or None) and r["raw"] in u["text"]]
            if not cands:
                skipped += 1
                continue
            u = next((c for c in cands if r["ctx"] and r["ctx"] in c["text"]), cands[0])
            off, _ = locate(u["text"], r["raw"], r["ctx"])
            key = parse_key(r["target"])
            pos = find_pos(trees[tname][1], key)
            if pos is None or (u["id"], off, tname, r["target"]) in seen:
                continue
            seen.add((u["id"], off, tname, r["target"]))
            if u["id"] not in uix:
                uix[u["id"]] = len(units)
                units.append(u)
            refs.append((uix[u["id"]], off, r["raw"], tname, pos, key, ref_check(u["text"], off, r["raw"], key)))
        laws.append(lid)
        if len(refs) >= TARGET_REFS:
            break
    deps = sorted({trees[t][0] for _, _, _, t, _, _, _ in refs})
    OUT.mkdir(parents=True, exist_ok=True)
    lines = ["import JpLaw.Pilot.Kernel"] + [f"import JpLaw.Data.{d}" for d in deps] + [
        "/-! 段 C の測定用 (`py/lean4/measure_text.py`)。ビルドの既定には入れない -/",
        "set_option maxRecDepth 400000", "set_option maxHeartbeats 0", "namespace JpLaw.Full.Measure",
        "open JpLaw JpLaw.Pilot", ""]
    # 文言と参照の値は noncomputable にする (カーネルの評価には要らない、コンパイラの中間表現を作らせない)。
    # 区分の一覧は定理ごとに、その定理の参照が使う区分だけにする (長い一覧をたどる時間が参照の数に比例して増えるのを避ける)
    for n, u in enumerate(units):
        lines.append(f"noncomputable def x_{n} : List Char := {cl(u['text'])}")
    for c in range(0, len(refs), 100):
        chunk = refs[c:c + 100]
        local = sorted({r[0] for r in chunk})
        li = {u: i for i, u in enumerate(local)}
        uname = f"us_{c // 100:03d}"
        lines.append(f"noncomputable def {uname} : List TextUnit := [" +
                     ", ".join(f"⟨{s_lit(units[u]['id'])}, x_{u}⟩" for u in local) + "]")
        for tag, sel, pred in (("s", True, f"(Ref.check {uname})"), ("t", False, "Ref.checkTarget")):
            part = [r for r in chunk if r[6] == sel]
            if not part:
                continue
            terms = ",\n  ".join(f"⟨{li[u]}, {off}, {cl(raw)}, {t}, {pos_term(p)}, {key_term(k)}⟩"
                                  for u, off, raw, t, p, k, _ in part)
            name = f"r{tag}_{c // 100:03d}"
            lines.append(f"noncomputable def {name}_data : List Ref := [\n  {terms}]")
            lines.append(f"theorem {name} : {name}_data.all {pred} = true := by decide +kernel")
    lines += ["end JpLaw.Full.Measure", ""]
    (OUT / "T000.lean").write_text("\n".join(lines))
    chars = sum(len(u["text"]) for u in units)
    t0 = time.time()
    p = subprocess.run(["/usr/bin/time", "-l", "lake", "build", "JpLaw.Full.Measure.T000"], cwd=LEAN,
                       capture_output=True, text=True)
    secs = time.time() - t0
    m = re.search(r"(\d+)\s+maximum resident set size", p.stdout + p.stderr)
    rss = int(m.group(1)) / 2**20 if m else None
    res = {"laws": len(laws), "first_law": laws[0], "last_law": laws[-1], "refs": len(refs),
           "refs_string_checked": sum(1 for *_, a in refs if a), "units": len(units), "chars": chars,
           "skipped_no_unit": skipped, "ok": p.returncode == 0, "seconds": round(secs, 1),
           "max_rss_mb": round(rss) if rss else None,
           "extrapolation": {"total_chars": TOTAL_CHARS_ESTIMATE,
                             "modules_at_this_size": round(TOTAL_CHARS_ESTIMATE / max(chars, 1)),
                             "cpu_hours_serial": round(TOTAL_CHARS_ESTIMATE / max(chars, 1) * secs / 3600, 1)}}
    if p.returncode != 0:
        res["errors"] = [l for l in (p.stdout + p.stderr).splitlines() if "error" in l][:10]
    log = ROOT / "data" / "lean4" / "measure_text.json"
    prev = json.loads(log.read_text()) if log.exists() else []
    prev = [x for x in prev if x.get("target_refs") != TARGET_REFS] + [{"target_refs": TARGET_REFS, **res}]
    log.write_text(json.dumps(sorted(prev, key=lambda x: x["target_refs"]), ensure_ascii=False, indent=1))
    print(json.dumps(res, ensure_ascii=False))


if __name__ == "__main__":
    main()
