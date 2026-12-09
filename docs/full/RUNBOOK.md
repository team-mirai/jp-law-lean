# 期間 2・3 の実行と再開の手順

全法令にかける段は数時間かかり、途中で止まることがあります。どの段も、保存済みの応答と書き出した結果を使って
続きから再開できます。同じ段を二つ同時に走らせないでください (同じ保存先に書くため)。

API キーは `OPENROUTER_API_KEY`、またはリポジトリ直下 (worktree なら本体のチェックアウト直下) の `.env.local` から読みます。

## 段の一覧

| 段 | コマンド | 結果 | ログ | 再開 |
|---|---|---|---|---|
| 期間 2: 機械検査の候補の全数判定 | `python3 py/census/census.py --workers 32` | `data/census/judged.json` | `data/census/run.log` (標準出力をリダイレクト) | 同じコマンドを再実行。応答は `data/census/{verify,refute}/` に保存済みで、済んだ依頼は API を呼ばない |
| 期間 2: 定義の検査 (全法令) | `python3 py/census/defs_all.py --judge --workers 32` | `data/census/defs/<束>.json`、`data/census/defs_summary.json` | `data/census/defs_run.log`、失敗は `data/census/defs_failures.jsonl` | 同じコマンドを再実行。判定済みで依頼の失敗が無い束は飛ばす |
| 期間 3: 全法令の読解 | `python3 py/full/run.py --workers 48 --laws 24 --budget 1300` | `data/full/laws/<法令ID>.json` | `data/full/run.log`、`done.jsonl` (完了)、`failures.jsonl` (失敗)、`progress.json` (最新の要約) | 同じコマンドを再実行。`laws/` にある法令は飛ばし、無い法令は保存済みの応答を使って続きから |

裏で走らせるときは、たとえば次のようにします。

```bash
nohup python3 py/full/run.py --workers 48 --laws 24 --budget 1300 >> data/full/stdout.log 2>&1 &
```

## 進み具合の見方

```bash
cat data/full/progress.json
```

```bash
tail -20 data/full/run.log
```

```bash
wc -l data/full/done.jsonl data/full/failures.jsonl
```

```bash
pgrep -fl "py/full/run.py|py/census/census.py|py/census/defs_all.py"
```

`progress.json` の `laws_done` が `laws_total` (8,999) に達し、`failures.jsonl` の最後の失敗より後に再実行が
`例外 0  依頼失敗 0` で終わっていれば、期間 3 の読解は完了です。

## 失敗したとき

- **依頼の失敗 (HTTP 429・5xx・応答の途切れ)**: その法令の結果は書かれません (`failures.jsonl` に `request_errors` で残る)。再実行で、失敗した依頼だけをやり直します
- **例外**: `failures.jsonl` の `traceback` に原因があります。直してから再実行します。同じ法令が毎回落ちるなら `--only <法令ID>` で一つずつ確かめます
- **予算**: 費用の合計 (`progress.json` の `cost_usd`。保存済みの応答の費用も含む) が `--budget` を超えると、新しい法令を始めずに止まります。続けるなら `--budget` を上げて再実行します
- **プロセスが消えた**: 再起動・スリープなど。同じコマンドで再開します
- **クレジットの不足 (HTTP 402)**: OpenRouter のアカウントの残高か、API キーの上限が尽きています。失敗が 60 秒に 20 件を超えると、新しい法令を始めずに 120 秒待ちます。残高を足すのは人の作業です。足したら同じコマンドで再開します
- **応答が切れる・JSON の後ろに文字が付く**: 二次読解と反証は、切れたら上限を 4 倍にして 1 回だけ依頼し直し、JSON は最初の値だけを読みます (`py/census/lawctx.py`)

## 実績 (2026-12-09)

- 期間 2 の機械検査の全数: $110。定義の検査: $123
- 期間 3 の読解: $762 (全 8,999 法令、約 4 時間。途中でクレジットの不足で一度止まり、再開した)
- 集計 (反映の遅れの API の取り寄せを含む): 約 15 分。抜き取り検査: Claude のサブエージェント 6 体で約 10 分

## 段のつながり

読解が済んだら、次を順にかけます。

1. `python3 py/full/aggregate.py`: 読解と機械の層の確定を集め、重複を除き、反映の遅れを判定して `data/full/final.json` と `summary.json` を書く (取り寄せた本文は `lag_cache.json`、`--offline` ではそれだけを使う)
2. `python3 py/full/audit_pack.py`: 確定から出どころごとに比例して約 250 件を引き、束 `data/full/audit/packets/A<nn>.md` を書く
3. 検査役 (Claude のエージェント) が束を読み、`data/full/audit/results/A<nn>.json` に判定を書く
4. `python3 py/full/audit_collect.py`: 判定をまとめて `data/full/audit.json` に精度を書く

結果は [../FULL.md](../FULL.md) にまとめています。
