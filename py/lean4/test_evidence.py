"""段 B の証拠の検査が空振りしていないことを確かめる (変異の検査)。

証拠の形ごとに、生成した証拠をいくつか取り、少しずらしたもの (位置を 1 字ずらす、括弧の対応した区分を指す、
状態を取り違える、題名を本当の題名にする) を作って、`Evidence.check` が false になることを `decide +kernel` で示す。
1 件でも true になれば (= 変異が通れば) 失敗。結果は data/lean4/mutation.json。
"""
import json
import random
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "lean"
FAULTS = LEAN / "JpLaw" / "Full" / "Faults"
OUT = ROOT / "data" / "lean4" / "mutation.json"
PER_KIND = 6
DEF = re.compile(r"^def (ev_\w+) : Evidence := (.*)$")


def mutants(kind, term):
    """(説明, 変異させた項) のリスト"""
    out = []
    m = re.match(r"^(\.fault \(\.\w+ (?:\.\w+ )?|\.\w+ )(\d+) (\d+) (.*)$", term)
    if kind == "bracket":
        return out
    if m and kind != "relGap":
        head, u, off, rest = m.groups()
        out.append(("off+1", f"{head}{u} {int(off) + 1} {rest}"))
        if int(off) > 0:
            out.append(("off-1", f"{head}{u} {int(off) - 1} {rest}"))
    if kind == "relGap":
        mm = re.match(r"^(\.relGap \d+ )(\d+)( .*)$", term)
        out.append(("off+1", f"{mm.group(1)}{int(mm.group(2)) + 1}{mm.group(3)}"))
        out.append(("need flipped", term.replace(" none", " (some 1)") if term.endswith(" none") else re.sub(r"\(some \d+\)$", "none", term)))
    if kind == "brokenRef":
        st = re.search(r"\.(\w+)\)$", term).group(1)
        other = "missingItem" if st != "missingItem" else "missingPara"
        out.append(("status swapped", term[: term.rindex(".")] + f".{other})"))
    if kind == "substMissing":
        # 対象の区分を、読替え規定そのもの (x を含む) にすると通らないはず
        mm = re.match(r"^(\.fault \(\.substMissing (\d+) \d+ \[[^\]]*\] )\[[\d, ]*\]\)$", term)
        out.append(("targets := [the substituting unit]", f"{mm.group(1)}[{mm.group(2)}])"))
    if kind == "relDeleted":
        out.append(("direction flipped", term[:-5] + " false" if term.endswith(" true") else term[:-6] + " true"))
    if kind == "cite":
        # 題名の引数を、本文中の名前そのものにする (名前は題名で終わるので通らなくなるはず)
        mm = re.match(r"^\.cite (\d+) (\d+) (\[[^\]]*\]) (\[[^\]]*\]) (\[[^\]]*\])$", term)
        out.append(("title := written name", f".cite {mm.group(1)} {mm.group(2)} {mm.group(3)} {mm.group(4)} {mm.group(3)}"))
    if kind == "scopeLeak":
        mm = re.match(r"^(\.scopeLeak (\d+) \d+ \[[^\]]*\] )(\d+)( \d+ \.\w+)$", term)
        out.append(("use unit := definition unit", f"{mm.group(1)}{mm.group(3)}{mm.group(4)}".replace(
            f".scopeLeak {mm.group(2)} ", f".scopeLeak {mm.group(3)} ", 1)))
    return out


def main():
    idx = json.loads((ROOT / "data" / "lean4" / "faults.json").read_text())
    terms = {}
    for f in sorted(FAULTS.glob("F*.lean")):
        for line in f.read_text().splitlines():
            m = DEF.match(line)
            if m:
                terms[(f.stem, m.group(1))] = m.group(2)
    rng = random.Random(0)
    by_kind = {}
    for it in idx["items"]:
        by_kind.setdefault(it["evidence"], []).append(it)
    cases = []
    for kind, its in sorted(by_kind.items()):
        for it in rng.sample(its, min(PER_KIND, len(its))):
            name = "ev_" + it["theorem"].rsplit(".f_", 1)[1]
            term = terms[(it["module"], name)]
            for why, t in mutants(kind, term):
                cases.append((it["module"], kind, it["id"], why, t))
            # 対照: 変異させない証拠は通る (= false の主張が失敗する) はず
            if len(cases) % 5 == 0:
                cases.append((it["module"], kind, it["id"], "control (unmutated)", term))
    # 括弧: 括弧の対応している区分 (読解の確定の区分) を指すと通らない
    for it in [i for i in idx["items"] if i["evidence"] == "reading"][:PER_KIND]:
        t = terms[(it["module"], "ev_" + it["theorem"].rsplit(".f_", 1)[1])]
        u = re.search(r"\.reading \.\w+ (\d+) ", t).group(1)
        cases.append((it["module"], "bracket", it["id"], "balanced unit", f".fault (.bracket {u})"))
    mods = sorted({c[0] for c in cases})
    lines = ["import JpLaw.Full.Evidence"] + [f"import JpLaw.Full.Faults.{m}" for m in mods] + [
        "set_option maxRecDepth 400000", "set_option maxHeartbeats 0", "open JpLaw JpLaw.Pilot JpLaw.Full", ""]
    at = {}
    for n, (mod, kind, fid, why, t) in enumerate(cases):
        t = re.sub(r"\babolished_(\d+)", rf"JpLaw.Full.{mod}.abolished_\1", t)
        lines.append(f"-- {kind} {fid}: {why}")
        lines.append(f"theorem mut_{n} : Evidence.check JpLaw.Full.{mod}.units ({t}) = false := by decide +kernel")
        at[len(lines)] = n  # 1 始まりの行番号
    with tempfile.TemporaryDirectory() as tmp:
        f = Path(tmp) / "Mut.lean"
        f.write_text("\n".join(lines) + "\n")
        p = subprocess.run(["lake", "env", "lean", str(f)], cwd=LEAN, capture_output=True, text=True)
    errs = {}
    for m in re.finditer(r"Mut\.lean:(\d+):\d+: error: (.*)", p.stdout + p.stderr):
        errs.setdefault(int(m.group(1)), m.group(2))
    # decide が「true になった」と言うもの以外のエラーは、検査の道具の誤り
    tool = {k: v for k, v in errs.items() if k not in at or "decide" not in v.lower()}
    if tool:
        raise SystemExit(f"harness errors: {list(tool.items())[:5]}")
    res = []
    for line_no, n in sorted(at.items()):
        mod, kind, fid, why, t = cases[n]
        res.append({"kind": kind, "id": fid, "mutation": why, "rejected": line_no not in errs})
    controls = [r for r in res if r["mutation"].startswith("control")]
    res = [r for r in res if not r["mutation"].startswith("control")]
    if not controls or any(r["rejected"] for r in controls):
        raise SystemExit(f"controls did not behave: {controls}")
    out = {"cases": len(res), "rejected": sum(r["rejected"] for r in res), "controls_passed": len(controls),
           "by_kind": {}, "results": res}
    for r in res:
        k = out["by_kind"].setdefault(r["kind"], [0, 0])
        k[0] += 1
        k[1] += r["rejected"]
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps({k: v for k, v in out.items() if k != "results"}, ensure_ascii=False))
    if out["rejected"] != out["cases"]:
        raise SystemExit("some mutations were accepted")


if __name__ == "__main__":
    main()
