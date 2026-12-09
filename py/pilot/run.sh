#!/bin/sh
# 系統の検査を最初から最後まで実行する。使い方: py/pilot/run.sh [系統名 (既定 appi)]
# 読解と二次読解は、保存済みの応答があればそれを使う (docs/pilot/REPRODUCE.md)。
set -eu
FAM=${1:-appi}
MOD=$(python3 -c "import sys; print(sys.argv[1].capitalize())" "$FAM")
cd "$(dirname "$0")/../.."
python3 py/pilot/units.py "$FAM"
python3 py/pilot/lawrefs.py "$FAM"
python3 py/pilot/defs.py --selftest
python3 py/pilot/defs.py "$FAM"
python3 py/pilot/checks.py "$FAM"
python3 py/pilot/read.py "$FAM"
python3 py/pilot/logic.py "$FAM"
python3 py/pilot/verify.py "$FAM"
python3 py/pilot/logic.py "$FAM" --estimate
python3 py/pilot/assemble.py "$FAM"
python3 py/pilot/gen_lean.py "$FAM"
(cd lean && lake build "JpLaw.Pilot.$MOD")
tools/audit_pilot.sh "$MOD"
python3 py/pilot/export.py "$FAM"
python3 py/pilot/recompute.py "$FAM"
python3 py/pilot/mutate.py "$FAM"
python3 py/pilot/recall.py "$FAM"
