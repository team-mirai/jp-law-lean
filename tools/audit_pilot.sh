#!/bin/sh
# 系統の Lean 証明の監査。使い方: tools/audit_pilot.sh [系統名 (Lean のモジュール名、既定 Appi)]
# 1. 系統の Lean ファイルに native_decide・sorry・admit・独自の axiom が無いこと
# 2. すべての定理が頼る公理が propext・Quot.sound・Classical.choice だけであること (Lean.ofReduceBool が無いこと)
set -eu
MOD=${1:-Appi}
cd "$(dirname "$0")/../lean"
FILES="JpLaw/Pilot/Kernel.lean JpLaw/Pilot/$MOD"
if grep -rnE '\b(native_decide|sorry|admit)\b|^\s*axiom\s' $FILES; then
  echo "NG: 禁止した語がある"; exit 1
fi
OUT=$(lake build "JpLaw.Pilot.$MOD.Axioms" 2>&1)
N=$(printf '%s\n' "$OUT" | grep -cE "depends on axioms|does not depend on any axioms" || true)
BAD=$(printf '%s\n' "$OUT" | grep -E "depends on axioms" | grep -vE "axioms: \[((propext|Quot\.sound|Classical\.choice)(, )?)+\]" || true)
if [ -n "$BAD" ]; then
  printf '%s\n' "$BAD"; echo "NG: 許していない公理に頼る定理がある"; exit 1
fi
echo "OK: 定理 $N 個。native_decide・sorry・admit・独自の axiom なし。公理は propext・Quot.sound・Classical.choice の範囲"
