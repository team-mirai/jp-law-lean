# 系統ごとの試行の再現手順

## 必要なもの

- Python 3 (標準ライブラリだけで動きます)
- Lean 4: elan を入れると、`lean/lean-toolchain` の版 (v4.36.0) が自動で使われます
- OpenRouter の API キー (読解と二次読解を新しく行うときだけ)。環境変数 `OPENROUTER_API_KEY` か、リポジトリ直下の `.env.local` に
  `OPENROUTER_API_KEY=...` と書きます。worktree で作業しているときは、本体のチェックアウト直下の `.env.local` も読みます

## 1. 法令 XML の取得

e-Gov 法令検索の一括ダウンロード (全法令の XML、約 280MB) を取得して展開します。

```bash
mkdir -p data/dl data/xml
```

```bash
curl -L -o data/dl/all_xml.zip "https://laws.e-gov.go.jp/bulkdownload?file_section=1&only_xml_flag=true"
```

```bash
unzip -q data/dl/all_xml.zip -d data/xml
```

`data/xml/<法令ID_施行日_改正法令ID>/<同じ名前>.xml` の形になります。この試行で使った版は `data/current.txt` に列挙してあります
(基準日 2026-12-08 に施行中の版)。e-Gov のデータは日々更新されるため、後日取得すると版が変わり、結果が変わることがあります。

## 2. 参照の抽出 (全法令)

系統の外の法令への参照も木で確かめるため、抽出は全法令について行います。

```bash
python3 py/extract.py
```

`data/extracted/<法令ID>.json` ができます。

## 3. 系統の検査

```bash
py/pilot/run.sh appi
```

中で次を順に実行します。

| 手順 | スクリプト | 出力 (`data/pilot/appi/`) |
|---|---|---|
| 区分分け | `py/pilot/units.py` | `units.json` |
| 略称・「同法」の解決 | `py/pilot/lawrefs.py` | `lawrefs.json` |
| 定義の抽出と突き合わせ | `py/pilot/defs.py` | `defs.json` |
| 機械チェック | `py/pilot/checks.py` | `mech.json` |
| 全条文の読解 | `py/pilot/read.py` | `read/` (応答そのまま)、`reading.json` |
| 論理の読解 (2 モデル) | `py/pilot/logic.py` | `logic/` (応答そのまま)、`logic.json` |
| 二次読解 | `py/pilot/verify.py` | `verify/` (応答そのまま)、`verified.json` |
| 捕獲再捕獲の見積もり | `py/pilot/logic.py appi --estimate` | `logic.json` の `estimate` |
| まとめ | `py/pilot/assemble.py` (二次読解の判定を覆したもの `adjudicated.json` を読む) | `faults.json` |
| Lean の生成 | `py/pilot/gen_lean.py` | `lean/JpLaw/Pilot/Appi/`、`lean_index.json` |
| Lean の検証 | `lake build JpLaw.Pilot.Appi` | |
| 公理の監査 | `tools/audit_pilot.sh Appi` | |
| 出力 | `py/pilot/export.py` | `out/` |
| 独立の再計算 | `py/pilot/recompute.py` | `recompute_results.json` |
| 変異テスト | `py/pilot/mutate.py` | `mutation_results.json` |
| 再現率の測定 (誤りの埋め込み) | `py/pilot/recall.py` | `recall/` (応答そのまま)、`recall_results.json` |

`py/pilot/defs.py --selftest` は、系統に無い「次の各号に掲げる用語の意義は」型の抽出を、行政手続法第2条で試します。

読解と二次読解の応答は、プロンプトのハッシュを名前に含めて `read/` と `verify/` に保存してあります。
プロンプトと入力が同じなら保存済みの応答を使うので、キーなしで同じ結果を作り直せます。
プロンプトか入力を変えたときだけ、新しく依頼します (費用はこの系統で、読解・論理の読解・二次読解が計 6.6 ドル程度、再現率の測定が 5 ドル程度。定義の一覧が変わると論理の読解は依頼し直しになる)。

## 4. Lean だけを確かめる

生成済みの Lean ファイルはリポジトリに含めてあります。データの取得なしで、証明だけを検査できます。

```bash
cd lean && lake build JpLaw.Pilot.Appi
```

```bash
tools/audit_pilot.sh Appi
```

## 別の系統を試す

`py/pilot/family.py` の `FAMILIES` に、親の法律の題名を足します。Lean のモジュール名は系統名の先頭を大文字にしたものです。

```python
FAMILIES = {
    "appi": {"title": "個人情報の保護に関する法律", "name": "個人情報保護法"},
    "companies": {"title": "会社法", "name": "会社法"},
}
```

複数の法律をまとめるときは `titles` に題名を並べます (各題名の施行令・施行規則も入る)。道路の系統 (`road`) は
道路法と高速自動車国道法で、LLM を使わない手順だけを走らせました ([ROAD.md](ROAD.md))。

```bash
py/pilot/run.sh companies
```
