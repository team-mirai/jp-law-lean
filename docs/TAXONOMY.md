# 不整合の分類

公開する不整合は、米国版 ([lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)) と同じく、
**種類** (読み手がその不整合について問うこと) と **型** (その答え。直し方が変わる単位)、**知り方** で分類します。
コードでは `py/taxonomy.py` に対応をまとめています。

## 種類と型

| 種類 | 問い | 型 |
|---|---|---|
| reference (参照) | 参照は正しい先を指しているか | `missing` 参照先が無い・削除済み / `repealed_or_moved` 改正で移った・廃止された先を引いたまま / `mismatch` 先はあるが、文脈に合わない (法令名と法令番号の食い違い、読み替える文言が参照先に無い、を含む) |
| numbering (番号) | 法令自身の番号付けは健全か | `duplicate` 同じ番号が 2 つ / `skipped` 番号が飛んでいる |
| wording (字句) | 言葉は意図どおりか (意味は読み取れる書き誤り) | `wrong_word` 誤字・誤った語 / `missing_word` 脱字・脱語 / `extra_word` 衍字・重複 / `punctuation` 括弧・句読点 / `figure` 数値・合計・件数の不一致 |
| logic (論理) | 意図どおりに読んで、法令は働くか | `conflict` 両立しない規定 / `uncovered_case` どの場合分けにも入らない場合 / `never_applies` 適用されることのない規定 / `circular_definition` 自分に依存して意味が決まらない定義 / `ambiguous_term` 同じ用語に 2 つの意味 / `inverted` 向きが逆の文言 |
| outdated (失効) | 法令は時代に追い越されていないか | `deadline_passed` 期限が過ぎたのに現役の言い方 / `defunct_body` 廃止された機関名 / `defunct_law` 廃止された法令名 / `defunct_system` 無くなった制度 |

役目を終えた規定 (適用の終わった附則の経過措置など) に残った不整合は、型はそのままにし、`spent` の印を付けて別に数えます。
米国版も、改正で移った・廃止された先を引く参照を reference の不整合に数えています。

## 知り方

| 知り方 | 意味 |
|---|---|
| proved | Lean のカーネルが証明した (参照先が無い、号の欠番など)。誤りかどうかの判断は、別に読解で確かめたものだけを公開する |
| mechanical | 機械の検査で見つけ、証明はしていない |
| reading | 読解で見つけ、別のモデルの二次読解と、さらに別のモデルの反証の試みを経て残ったものだけ |

米国版は、読解の指摘を二次読解 1 回で確定としています。こちらは精度を優先し、反証の試みで崩れなかったものだけを確定とします。
パイロットで、二次読解が誤りとした指摘を反証が覆した例があったためです ([docs/pilot/README.md](pilot/README.md) の「限界」)。

## 既存の分類との対応

| 出どころ | 分類 | 種類 / 型 |
|---|---|---|
| 全法令版 (`py/candidates.py`) | R-INT・R-EXT・R-SUP・R-REL・LNIF | reference / missing (役目を終えた規定に残ったものは repealed_or_moved) |
| | CITE | reference / mismatch |
| | STRUCT | numbering / duplicate |
| | TXT-DAI | wording / missing_word |
| | TXT-BR | wording / punctuation |
| | TXT-REP | wording / extra_word |
| パイロット (`py/pilot/checks.py`) | broken_ref | reference / missing |
| | yomikae | reference / mismatch |
| | bracket | wording / punctuation |
| | item_gap | numbering / skipped |
| | stale_name | outdated / defunct_body |
| | expired | outdated / deadline_passed |
| | definition (conflict・scope_leak / cycle) | logic / ambiguous_term・circular_definition |
| 読解 (`py/pilot/read.py`・`py/survey/reading.py`) | category / type | `py/taxonomy.py` の `READING_TYPES` |
