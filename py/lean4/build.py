"""期間 4 のビルド: `JpLaw.Full.R<nnn>` (段 A) や `JpLaw.Full.Faults.F<nnn>` (段 B、`--set faults`) を
数本ずつ `lake build` し、モジュールごとの記録を残す。

この版の Lake には同時ジョブ数の指定が無いので、モジュールごとに `lake build` を呼び、同時に回す本数をここで抑える。
依存 (`JpLaw.Full.Base` と `JpLaw.Data.*`) は最初に 1 回だけビルドする。

記録
  data/lean4/progress.jsonl  モジュールごとに 1 行: 開始・終了・実時間・最大常駐メモリ・成否・生成物の sha1
  data/lean4/failures.jsonl  失敗したモジュールのエラーの先頭
再開: 同じコマンドを流すだけ。progress.jsonl で同じ sha1 のまま成功していて、.olean があるモジュールは飛ばす。
"""
import argparse
import json
import re
import subprocess
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "lean"
SETS = {"kernel": (ROOT / "data" / "lean4" / "index.json", ""),  # 段 A: JpLaw.Full.R<nnn>
        "faults": (ROOT / "data" / "lean4" / "faults.json", "Faults.")}  # 段 B: JpLaw.Full.Faults.F<nnn>
PROGRESS = ROOT / "data" / "lean4" / "progress.jsonl"
FAILURES = ROOT / "data" / "lean4" / "failures.jsonl"


def now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


def done_modules():
    ok = {}
    if PROGRESS.exists():
        for line in PROGRESS.read_text().splitlines():
            r = json.loads(line)
            if r["ok"]:
                ok[r["module"]] = r["sha1"]
    return ok


def build(mod, sha1):
    start, t0 = now(), time.time()
    p = subprocess.run(["/usr/bin/time", "-l", "lake", "build", f"JpLaw.Full.{mod}"], cwd=LEAN,
                       capture_output=True, text=True)
    out = p.stdout + p.stderr
    m = re.search(r"(\d+)\s+maximum resident set size", out)
    rec = {"module": mod, "sha1": sha1, "start": start, "end": now(), "seconds": round(time.time() - t0, 1),
           "max_rss_mb": round(int(m.group(1)) / 2**20) if m else None, "ok": p.returncode == 0}
    with PROGRESS.open("a") as f:
        f.write(json.dumps(rec) + "\n")
    if p.returncode != 0:
        errs = [l for l in out.splitlines() if "error" in l.lower()][:20]
        with FAILURES.open("a") as f:
            f.write(json.dumps({"module": mod, "sha1": sha1, "end": rec["end"], "errors": errs or out.splitlines()[-20:]},
                               ensure_ascii=False) + "\n")
    print(f"{rec['end']} {mod} {'ok' if rec['ok'] else 'FAILED'} {rec['seconds']}s {rec['max_rss_mb']}MB", flush=True)
    return rec


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-j", "--jobs", type=int, default=6, help="同時に回す lake build の数")
    ap.add_argument("--set", choices=sorted(SETS), default="kernel", help="kernel (段 A) か faults (段 B)")
    ap.add_argument("modules", nargs="*", help="対象のモジュール (省略時は索引の全モジュール)")
    args = ap.parse_args()
    index, prefix = SETS[args.set]
    idx = json.loads(index.read_text())
    mods = {prefix + m["module"]: m["sha1"] for m in idx["modules"]}
    targets = args.modules or sorted(mods)
    ok = done_modules()
    # 記録が成功でも、.lake を消したあとなどで .olean が無ければ作り直す
    olean = lambda m: LEAN / ".lake" / "build" / "lib" / "lean" / "JpLaw" / "Full" / (m.replace(".", "/") + ".olean")  # noqa: E731
    todo = [m for m in targets if ok.get(m) != mods[m] or not olean(m).exists()]
    print(f"modules {len(targets)}  already built {len(targets) - len(todo)}  to build {len(todo)}  jobs {args.jobs}", flush=True)
    if not todo:
        return
    data = sorted({f"JpLaw.Data.{p.stem}" for p in (LEAN / "JpLaw" / "Data").glob("D*.lean")})
    subprocess.run(["lake", "build", "JpLaw.Full.Base", "JpLaw.Full.Evidence", *data], cwd=LEAN, check=True,
                   capture_output=True)
    with ThreadPoolExecutor(args.jobs) as ex:
        recs = list(ex.map(lambda m: build(m, mods[m]), todo))
    bad = [r["module"] for r in recs if not r["ok"]]
    print(f"built {len(recs) - len(bad)}  failed {len(bad)} {bad}")
    if bad:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
