# jp-law-lean

日本の現行法令を Lean 4 で形式化し、条文の参照と字句の誤りを洗い出す試みです。
Lexifina が米国連邦法で行った手法を、日本法に当てはめました。

- 対象: e-Gov 法令データの現行法令 8,999 件 (基準日 2026-12-08)
- 方法: 条文の参照を抽出して Lean の値にし、参照先が存在することを定理として検証する。検証に失敗した参照と字句の候補は、複数のモデルで判定する
- 結果: 法令本文の誤りは 113 件 (重い誤り 12 件、軽い書き誤り 101 件)。役目を終えた規定に古い条番号が残ったものが別に 47 件

手法・結果・限界は [REPORT.md](REPORT.md) にまとめています。

判定は LLM と人の読みによるもので、法的な見解ではありません。

## 構成

- `py/` 抽出・Lean 生成・候補作成・判定・集計のスクリプト (Python 3 の標準ライブラリだけで動きます)
- `lean/` Lean 4 プロジェクト。`lean/JpLaw/Data/` と `lean/JpLaw/Check/` は `py/gen_lean.py` が生成したもの
- `viz/` 可視化。`viz/index.html` は生成済みのページ

## 再現手順

`data/` はリポジトリに含めていません (約 4GB)。REPORT.md に出てくる `data/` のファイルは、次の手順で作り直します。

1. e-Gov 法令検索から法令 XML を一括ダウンロードし、`data/xml/<法令ID_版>/<法令ID_版>.xml` の形に展開する
2. 参照を抽出する: `python3 py/extract.py`
3. Lean を生成して検証する: `python3 py/gen_lean.py`、続けて `cd lean && lake build` (toolchain は `lean/lean-toolchain`)
4. 字句の検査と候補の作成: `python3 py/textchecks.py`、`python3 py/candidates.py`
5. 3 モデルのパネル判定: `OPENROUTER_API_KEY=... python3 py/crossjudge.py`
6. 集計と可視化: `python3 py/finalize.py`、`python3 viz/precompute.py && python3 viz/build.py`

Claude による読み取り判定と裁定はエージェントのワークフローで行ったため、スクリプトとしては含まれていません。
その結果は `data/` 以下の JSON として集計に使っています。

## ライセンス

[GNU Affero General Public License v3.0](LICENSE)
