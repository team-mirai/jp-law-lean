# jp-law-lean

日本の現行法令を Lean 4 で形式化し、条文の参照と字句の誤りを洗い出す試みです。
Lexifina が米国連邦法で行った手法を、日本法に当てはめました。

- 対象: e-Gov 法令データの現行法令 8,999 件 (基準日 2026-12-08)
- 方法: 条文の参照を抽出して Lean の値にし、参照先が存在することを定理として検証する。検証に失敗した参照と字句の候補は、複数のモデルで判定する
- 結果: 法令本文の誤りは 113 件 (重い誤り 12 件、軽い書き誤り 101 件)。役目を終えた規定に古い条番号が残ったものが別に 47 件

手法・結果・限界は [REPORT.md](REPORT.md) にまとめています。

## 法令系統ごとの試行 (個人情報保護法)

米国版に比べて足りなかった点 (`native_decide` に頼らないカーネル検査、誤りを Lean の値にすること、失効の検査、
全条文の読解による論理の誤りと規範の抽出、CSV などの出力と再現手順、実装のテスト) を、
まず個人情報保護法の系統 (法律・施行令・施行規則と関係する省令の 4 法令) で一通り通しました。
新しく見つかった誤り 1 件 (施行令が引く種苗法の準用関係が、種苗法の改正に追随していない) を含め、確定した誤りは 2 件です。

- 結果と手法: [docs/pilot/README.md](docs/pilot/README.md)
- 出力の列の定義: [docs/pilot/SCHEMA.md](docs/pilot/SCHEMA.md)
- 再現手順: [docs/pilot/REPRODUCE.md](docs/pilot/REPRODUCE.md)
- コード: `py/pilot/`、`lean/JpLaw/Pilot/`、`tools/audit_pilot.sh`

判定は LLM と人の読みによるもので、法的な見解ではありません。

## 構成

- `py/` 抽出・Lean 生成・候補作成・判定・集計のスクリプト (Python 3 の標準ライブラリだけで動きます)
- `lean/` Lean 4 プロジェクト。`lean/JpLaw/Data/` と `lean/JpLaw/Check/` は `py/gen_lean.py` が生成したもの
- `viz/` 可視化。`viz/index.html` は生成済みのページ

## data/ に含めたもの

判定の結果と中間データ (約 19MB) は `data/` に入れています。一括 XML からは作り直せないものが中心です。

- 判定した 739 件の候補とラベル: `candidates.json` (標本)、`newcands.json`・`newcands2.json` (修正後に新しく出た候補)
- Claude の判定: `verified.json`、`verified_new_raw.json`
- 3 モデルのパネル: `crossjudge/`、`crossjudge_new/`
- 裁定と読み直し: `adjudicate/`
- 最終の集計: `final.json`、`final_summary.json`
- 発生時点の追跡: `origins.json`、`origins_new.json`
- 実装レビューと修正の記録: `codereview/`
- Lean の索引とビルドログ、変異テストの結果、修正前の状態 (`before_*.json`)

一括 XML (`data/xml/`)、抽出結果 (`data/extracted/`)、e-Gov API のキャッシュ (`data/revcache/`) は重いので含めていません。

## 再現手順

1. e-Gov 法令検索から法令 XML を一括ダウンロードし、`data/xml/<法令ID_版>/<法令ID_版>.xml` の形に展開する
2. 参照を抽出する: `python3 py/extract.py`
3. Lean を生成して検証する: `python3 py/gen_lean.py`、続けて `cd lean && lake build` (toolchain は `lean/lean-toolchain`)
4. 字句を検査する: `python3 py/textchecks.py`
5. 集計と可視化: `python3 py/finalize.py`、`python3 viz/precompute.py && python3 viz/build.py`

`py/finalize.py` と `viz/precompute.py` は母集団の大きさを数えるのに抽出結果を使うので、2 を先に済ませてください。
可視化だけなら、同梱の `data/viz_cache.json` から `python3 viz/build.py` で作り直せます。

次のスクリプトは同梱のラベルファイルを上書きします。ラベルを残したまま再実行するときは、先に退避してください。

- `py/candidates.py` は `data/candidates.json` を作り直す (標本を引き直す)
- `py/newcands.py` は `data/newcands.json` を作り直す。現在の抽出結果で動かすと、判定済みの 259 件に `newcands2.json` の 5 件が混ざって 264 件になり、番号がずれる
- `py/crossjudge.py` は `data/crossjudge/` を書き換える (実行には `OPENROUTER_API_KEY` が要る)

Claude による読み取り判定と裁定はエージェントのワークフローで行ったため、スクリプトとしては含まれていません。
その結果は上記の JSON として同梱しています。

## ライセンス

[GNU Affero General Public License v3.0](LICENSE)
