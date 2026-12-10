# jp-law-lean

日本の現行法令を Lean 4 で形式化し、条文の参照と字句の誤りを洗い出す試みです。
Lexifina が米国連邦法で行った手法を、日本法に当てはめました。

- 対象: e-Gov 法令データの現行法令 8,999 件 (基準日 2026-12-08)
- 方法: 条文の参照を抽出して Lean の値にし、参照先が存在することを定理として検証する。検証に失敗した参照と字句の候補は、複数のモデルで判定する
- 結果: 全法令に機械の検査と LLM の読解をかけ、確定した不整合は **4,239 件** (1,665 法令)。うち現行の条文の誤りが 3,414 件、役目を終えた規定に残った不整合が 825 件。e-Gov への反映の遅れの疑いを除いた現行の誤りは 3,197 件。抜き取り検査 246 件での精度は 97.9% (保留を誤りに数えて 95.8%)

手法・結果・限界は [REPORT.md](REPORT.md) にまとめています。

判定はすべて LLM によるもので、法的な見解ではありません。

## 全法令の検査 (期間 2・3)

- 結果・手順・抜き取り検査: [docs/FULL.md](docs/FULL.md)
- 機械の検査の全数判定と定義の検査 (期間 2): [docs/CENSUS.md](docs/CENSUS.md)
- 実行と再開の手順: [docs/full/RUNBOOK.md](docs/full/RUNBOOK.md)
- 確定の一覧: `data/full/final.json`、集計: `data/full/summary.json`、抜き取り検査: `data/full/audit.json`
- コード: `py/full/`、`py/census/`

最初の版 (機械の検査を標本で判定) の結果は、法令本文の誤り 119 件と古い規定に残った参照 80 件でした ([REPORT.md](REPORT.md))。

## Lean の検証を米国版と同じ強さにする (期間 4)

全法令の「参照先が実在する」証明 557,667 参照を、すべてカーネル検査 (`decide +kernel`) の定理 12,305 個にし、`native_decide` を使わなくなりました。
全 45,051 定理の公理に `native_decide` 由来のものはありません。
確定した 4,239 件にはすべて Lean の証拠を付け、うち 779 件は誤りの元になった機械的な事実 (参照先が無い・括弧が合わない・法令名が題名と食い違う など) を原文と木に対して確かめます。

- 結果・手順・米国版との対比: [docs/LEAN4.md](docs/LEAN4.md)
- 計画: [docs/PLAN_LEAN.md](docs/PLAN_LEAN.md)
- コード: `py/lean4/`、`lean/JpLaw/Full/`。索引と記録: `data/lean4/`

## 法令系統ごとの試行 (個人情報保護法)

米国版に比べて足りなかった点 (`native_decide` に頼らないカーネル検査、誤りを Lean の値にすること、失効の検査、
全条文の読解による論理の誤りと規範の抽出、CSV などの出力と再現手順、実装のテスト) を、
まず個人情報保護法の系統 (法律・施行令・施行規則と関係する省令の 4 法令) で一通り通しました。
新しく見つかった誤り 1 件 (施行令が引く種苗法の準用関係が、種苗法の改正に追随していない) を含め、確定した誤りは 2 件です。

- 結果と手法: [docs/pilot/README.md](docs/pilot/README.md)
- 出力の列の定義: [docs/pilot/SCHEMA.md](docs/pilot/SCHEMA.md)
- 再現手順: [docs/pilot/REPRODUCE.md](docs/pilot/REPRODUCE.md)
- コード: `py/pilot/`、`lean/JpLaw/Pilot/`、`tools/audit_pilot.sh`

続けて道路の系統 (道路法・高速自動車国道法) を足し、「道路」の定義の循環 5 つを Lean の証拠つきで検出しました ([docs/pilot/ROAD.md](docs/pilot/ROAD.md))。

## 全法令への読解の見積もり (層別標本)

全法令に読解をかける前に、層別に抜き出した 60 法令で、読解 → 二次読解 → 反証の手順をかけました。
確定した不整合は 134 件、別の読み手による抜き取り検査での精度は 95.3% です。
全法令では約 6,200 件 (95% 区間 3,400〜11,600)、e-Gov への反映の遅れの疑い (参照先の過去の版と比べて判定) を除いた控えめな値で約 4,900 件と見込みます。

- 結果と手法: [docs/SURVEY.md](docs/SURVEY.md)
- 不整合の分類 (米国版に揃えた 5 つの種類と 3 つの知り方): [docs/TAXONOMY.md](docs/TAXONOMY.md)
- コード: `py/survey/`、`py/taxonomy.py`

判定は LLM と人の読みによるもので、法的な見解ではありません。

## 構成

- `py/` 抽出・Lean 生成・候補作成・判定・集計のスクリプト (Python 3 の標準ライブラリだけで動きます)
- `lean/` Lean 4 プロジェクト。`lean/JpLaw/Data/` と `lean/JpLaw/Check/` は `py/gen_lean.py` が、`lean/JpLaw/Full/R*.lean` と `lean/JpLaw/Full/Faults/` は `py/lean4/` が生成したもの
- `viz/` 可視化。`viz/index.html` は期間 1 (標本) の全体の結果、`viz/findings.html` は期間 4 までに確定した 4,239 件を、意味内容の誤りも含めて条文とともに一件ずつ見るページ (どちらも生成済み)

## 法令 XML の入手

e-Gov 法令検索の一括ダウンロード (https://laws.e-gov.go.jp/bulkdownload?file_section=1&only_xml_flag=true) から、全法令の XML を `all_xml.zip` として取得しました。
使ったファイルは 276,973,430 バイト、SHA-256 は `4f8bcec405f4fe9611eeefcc91a6884d4f442a0172f6d435fdb4aae603c28d15` で、2026-12-08 に取得したものです。
一括ダウンロードの中身は日々更新されるので、後日取得すると版が変わり、件数も合わなくなります。

```sh
mkdir -p data/dl
# ブラウザなどで取得した all_xml.zip を data/dl/ に置く
shasum -a 256 data/dl/all_xml.zip
unzip -q data/dl/all_xml.zip -d data/xml
```

展開すると、`data/xml/<法令ID>_<施行日>_<改正法令ID>/<法令ID>_<施行日>_<改正法令ID>.xml` の形の 10,327 版と、一覧の all_law_list.csv ができます。
一つの法令に、基準日より後に施行される版も含まれます。
`py/select_versions.py` が、法令ごとに施行日が基準日以前で最も新しい版を選びます。

## data/ に含めたもの

判定の結果と中間データ (約 119MB) は `data/` に入れています。
一括 XML からは作り直せないもの (LLM の判定とラベル) と、作り直しに時間がかかるものです。

版の選択と抽出

- `current.txt` 基準日時点の版の一覧 (8,999 件)。`py/select_versions.py` が書く
- `index.json` 題名と法令番号から法令 ID を引く表。`py/extract.py` が書く
- `mis_titles.json` 法令名と法令番号が食い違う引用 (298 件)。`py/resolve.py` が書く
- `future_ok.json` 現行版に無く将来施行版にある参照 (116 件)。`py/future.py` が書く
- `textchecks.json` 字句の機械チェック (括弧・語の重複など) の結果。`py/textchecks.py` が書く

Lean

- `lean_index.json` 定理と参照の対応。`py/gen_lean.py` が書く
- `lean_build.log` `lean/` のクリーンビルドのログ (期間 3 まで)
- `lean4/groups.json` 実在を確かめる参照の束。`lean4/index.json` そのカーネル検査の定理の索引。`py/lean4/gen_kernel.py` が書く
- `lean4/faults.json` 確定 1 件ごとの Lean の証拠と定理。`py/lean4/gen_faults.py` が書く
- `lean4/progress.jsonl`・`lean4/clean_build.log` ビルドの記録、`lean4/axioms.json` 全定理の公理、`lean4/mutation.json` 証拠の変異の検査、`lean4/measure_text.json` 段 C の測定

候補と判定

- 判定した候補は 789 件 (標本 483 件のうち 475 件と、修正で新しく出た候補 314 件)
- `candidates.json` 修正前の候補から引いた標本。`candidates_summary.json` は標本を引いたときの各クラスの母集団と標本の大きさ
- `newcands.json`・`newcands2.json` 1 回目の修正で新しく出た候補 (259 件と 5 件)、`newcands3.json` 2 回目の修正で新しく出た候補 (50 件)
- `batches/`・`batches_new/` Claude の読み手に渡した候補の束 (標本と、1 回目の修正で出た候補)
- `verified.json`・`verified_new_raw.json`・`verified_new3_raw.json` Claude の読み手の判定
- `crossjudge/`・`crossjudge_new/`・`crossjudge_new3/` 3 モデルのパネルの票
- `adjudicate/` 裁定と読み直し
- `final.json`・`final_summary.json` 最終の集計。2 回目の修正で母集団から外れた候補は `in_pool` が false で (89 件)、件数と推定から除いている
- `origins.json` 誤りと古い規定の発生時点。`py/origin.py` が書く
- `viz_cache.json` 可視化に使う集計。`viz/precompute.py` が書く

検査と修正の記録

- `mutation_results.json` 変異テストの結果。`py/mutate_test.py` が書く
- `newlaw_lint.txt` 令和7〜8年の新法に `py/lint.py` をかけた出力
- `codereview/` 実装レビューと修正の記録
- `before_*.json` 1 回目の修正前の Lean の索引、参照の状態、変異テストの結果
- `newly_bad.json` 1 回目の修正で、別の読み方による「解決」から不存在・削除済みに移った参照 (104 件)
- `fixcheck/` 修正の前後の比較
  - `empty_before.json` 条を置かない本則の法令で、1 回目の修正前は本則から参照を取っていなかったもの (1,200 法令)
  - `pools_before_round3.json` 2 回目の修正前の候補のキー (クラス・参照元の法令・位置・文字列の組)。LNIF と STRUCT を除く 8 クラスで 6,952 個。同じ位置の同じ文字列を 1 個と数えるので、クラスごとの母集団の大きさとは合わない。`py/newcands3.py` が新しい候補を見分けるのに使う
  - `seamA_newly_bad.json`・`seamA_no_longer_bad.json` 2 回目の修正で不存在・削除済みになった参照 (78 件) と、そうでなくなった参照 (898 件)

一括 XML (`data/xml/`)、抽出結果 (`data/extracted/`)、e-Gov API のキャッシュ (`data/revcache/`)、ダウンロードした zip (`data/dl/`) は重いので含めていません。

## 再現手順

1. 上の手順で法令 XML を `data/xml/` に展開する
2. 基準日時点の版を選ぶ: `python3 py/select_versions.py`
3. 参照を抽出する: `python3 py/extract.py`、続けて他の法令への参照を解決する: `python3 py/resolve.py` (`data/extracted/` を書き換える。飛ばすと他法令への参照が Lean に入らない)
4. 未施行条への参照を将来施行版と照合する: `python3 py/future.py`
5. Lean を生成して検証する: `python3 py/gen_lean.py`、続けて `cd lean && lake build` (toolchain は `lean/lean-toolchain`。同梱の `data/lean_build.log` は `lean/.lake` を消してからのクリーンビルドのもの)
6. 字句を検査する: `python3 py/textchecks.py`
7. 候補を作って判定する (下の注意を参照。同梱のラベルを使うなら飛ばす)
8. 集計する: `python3 py/finalize.py`
9. 発生時点を追う: `python3 py/origin.py` (e-Gov API を呼び、応答を `data/revcache/` に保存する)
10. リンターと変異テスト: 法令 1 本には `python3 py/lint.py <XML のパス>`、変異テストは `python3 py/mutate_test.py` (乱数の種は 42、種類ごとに 40 回)
11. 可視化: `python3 viz/precompute.py && python3 viz/build.py`
12. 文書の数を照合する: `python3 py/check_docs.py`

`py/finalize.py` と `viz/precompute.py` は、抽出結果 (3)、`data/lean_index.json` (5)、`data/textchecks.json` (6) から母集団を数えるので、3〜6 を先に済ませてください。
可視化だけなら、同梱の `data/viz_cache.json` から `python3 viz/build.py` で作り直せます。
`viz/findings.html` は、同梱の `data/full/`・`data/lean4/` と、段 B で生成した `lean/JpLaw/Full/Faults/` (区分の文言) から `python3 viz/build_findings.py` で作り直せます。

`py/check_docs.py` は、README・REPORT・`viz/index.html` に書いた数を `data/` と `lean/` から数え直して照合し、一つでも合わなければ 0 以外で終わります。
1 回目の修正後の値は commit `1fa9993` の `data/` から読むので、この commit を含む git の履歴が要ります。浅い clone や git の履歴の無いアーカイブでは、その旨を表示して止まります。
抽出結果と一括 XML が無いときは、それらを使う照合を飛ばして SKIP と表示します。
`data/dl/all_xml.zip` があれば、その大きさと SHA-256 も照合します (別の場所にあるときは、zip のパスを引数に渡す)。

次のスクリプトは同梱のラベルファイルを上書きします。ラベルを残したまま再実行するときは、先に退避してください。

- `py/candidates.py` は `data/candidates.json` と `data/candidates_summary.json` を作り直す (標本を引き直す)
- `py/newcands.py` は `data/newcands.json` を作り直す。1 回目の修正の直後の抽出結果で作ったものなので、いまの抽出結果で動かすと、判定済みの候補と件数も番号も合わない
- `py/newcands3.py` は `data/newcands3.json` を作り直す。いまの抽出結果からは同じ候補ができる
- `py/crossjudge.py` は `data/crossjudge/` を書き換える。`--new` を付けると `data/crossjudge_new/`、`--new3` を付けると `data/crossjudge_new3/` を書き換える (実行には `OPENROUTER_API_KEY` が要る)
- `py/codereview.py` は `data/codereview/` に他社 2 席の実装レビューを書く (実行には `OPENROUTER_API_KEY` が要る)

Claude による読み取り判定と裁定はエージェントのワークフローで行ったため、スクリプトとしては含まれていません。
その結果は上記の JSON として同梱しています。

## ライセンス

[GNU Affero General Public License v3.0](LICENSE)
