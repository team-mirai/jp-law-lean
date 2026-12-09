#!/bin/sh
# 層別標本による件数と精度の見積もり (期間 1) を最初から実行する。使い方: py/survey/run.sh
# LLM の応答は data/survey/{read,verify,refute}/ に保存してあり、同じ依頼文ならキーなしで再実行できる。
# 参照先の過去の版は data/survey/lag_cache.json に残してあり、lag.py --offline はそれだけを使う。
# 抜き取り検査 (data/survey/audit/results/) は検査役が束を読んで書いたもので、このスクリプトは作り直さない。
set -eu
cd "$(dirname "$0")/../.."
python3 py/survey/sample.py
python3 py/pilot/units.py survey
python3 py/survey/reading.py
python3 py/survey/confirm.py
python3 py/survey/audit_pack.py --per 17
python3 py/survey/audit_collect.py
python3 py/survey/lag.py --offline
python3 py/survey/estimate.py
