"""全定理の公理を調べる。`native_decide` の公理 (`Lean.ofReduceBool`、Lean 4.36 では `<定理>._native.native_decide.ax_…`) が出ないことを確かめる。

モジュールごとに、そのモジュールで宣言された定理すべてについて `Lean.collectAxioms` を呼ぶ Lean のファイルを
一時ディレクトリに書き、`lake env lean` で評価する。対象は既定で `JpLaw.Full.R*` (段 A)・`JpLaw.Full.Faults.F*` (段 B)・
`JpLaw.Check.C*` と、`JpLaw.Full.Base`・`JpLaw.Full.Evidence`・`JpLaw.Pilot.Kernel`。

出力: data/lean4/axioms.json
  {"modules": {...}, "theorems": 定理の数, "by_axioms": {"<公理の組>": 定理の数}, "native": [native_decide の公理を使う定理]}
"""
import argparse
import json
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "lean"
OUT = ROOT / "data" / "lean4" / "axioms.json"

SCRIPT = """import Lean
import {mod}
open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let some midx := env.getModuleIdx? `{mod} | throwError "module not found"
  let names := env.header.moduleData[midx.toNat]!.constNames
  let mut out : Array String := #[]
  for n in names do
    match env.find? n with
    | some (.thmInfo _) =>
      let axs ← liftCoreM (collectAxioms n)
      let s := (axs.map toString).qsort (· < ·)
      out := out.push (toString n ++ "\\t" ++ ",".intercalate s.toList)
    | _ => pure ()
  IO.println ("@@BEGIN")
  for l in out do IO.println l
  IO.println ("@@END")
"""


def native_axiom(a):
    """`native_decide` に由来する公理。Lean 4.36 では定理ごとに `<定理>._native.native_decide.ax_…` という公理が作られ、
    古い版では `Lean.ofReduceBool` (と `Lean.trustCompiler`) が出る"""
    return a in ("Lean.ofReduceBool", "Lean.trustCompiler") or "native_decide" in a or "._native." in a


def run(mod, tmp):
    f = Path(tmp) / (mod.replace(".", "_") + ".lean")
    f.write_text(SCRIPT.format(mod=mod))
    p = subprocess.run(["lake", "env", "lean", str(f)], cwd=LEAN, capture_output=True, text=True)
    if p.returncode != 0 or "@@END" not in p.stdout:
        raise SystemExit(f"{mod}: {p.stdout[-2000:]} {p.stderr[-2000:]}")
    body = p.stdout.split("@@BEGIN\n", 1)[1].split("@@END", 1)[0]
    res = {}
    for line in body.splitlines():
        n, axs = line.split("\t")
        res[n] = axs.split(",") if axs else []
    print(f"{mod}: {len(res)} theorems", flush=True)
    return mod, res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-j", "--jobs", type=int, default=6)
    ap.add_argument("modules", nargs="*")
    args = ap.parse_args()
    mods = args.modules or (["JpLaw.Pilot.Kernel", "JpLaw.Full.Base", "JpLaw.Full.Evidence"] +
                            sorted(f"JpLaw.Full.{p.stem}" for p in (LEAN / "JpLaw" / "Full").glob("R*.lean")) +
                            sorted(f"JpLaw.Full.Faults.{p.stem}" for p in (LEAN / "JpLaw" / "Full" / "Faults").glob("F*.lean")) +
                            sorted(f"JpLaw.Check.{p.stem}" for p in (LEAN / "JpLaw" / "Check").glob("C*.lean")))
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(args.jobs) as ex:
        results = dict(ex.map(lambda m: run(m, tmp), mods))
    by_axioms, native, per_mod = {}, [], {}
    for mod, res in results.items():
        c = {}
        for n, axs in res.items():
            k = ",".join(axs) or "(none)"
            by_axioms[k] = by_axioms.get(k, 0) + 1
            c[k] = c.get(k, 0) + 1
            if any(native_axiom(a) for a in axs):
                native.append(n)
        per_mod[mod] = {"theorems": len(res), "by_axioms": c}
    out = {"theorems": sum(m["theorems"] for m in per_mod.values()), "by_axioms": by_axioms,
           "native": sorted(native), "modules": per_mod}
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps({k: v for k, v in out.items() if k != "modules"} | {"native": len(native)}, ensure_ascii=False))


if __name__ == "__main__":
    main()
