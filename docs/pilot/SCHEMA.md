# 出力の列の定義

`python3 py/pilot/export.py <系統>` が `data/pilot/<系統>/out/` に書く表です。
同じ内容を `<表>.csv` (UTF-8、見出し行あり)、`<表>.jsonl` (1 行 1 レコード)、`<系統>.sqlite` (表名は同じ) で出します。

## units: 文言の区分

| 列 | 内容 |
|---|---|
| unit | 区分の番号 (0 から)。Lean の `units` のリスト上の位置と同じ |
| unit_id | 「法令ID\|範囲\|条\|項\|号\|細分」。同じ ID が重なるときは末尾に `#n` |
| law_id | e-Gov の法令 ID |
| law_title | 法令の題名 |
| scope | `main` (本則)、`suppl` (原始附則)、`suppl:<改正法令番号>` (改正附則)、`appdx:<n>` (別表) |
| article | 条の番号 (`23_2` は第二十三条の二、`3-5` は範囲、`-` は条の無い法令) |
| paragraph | 項の番号 |
| item | 号の番号 (無ければ空) |
| subitem | 細分の番号の並び (`1/2` はイの (2) など) |
| label | 読みやすい位置の表示 |
| caption | 条の見出し (別表は表の題名) |
| text | 区分そのものの文 (子の号・細分の文を含めない)。ルビの読みと空白は除く |

## faults: 誤り

| 列 | 内容 |
|---|---|
| fault_id | 候補の ID。`M` は機械チェック、`R` は読解の指摘 |
| law_id, law_title, unit_id | 誤りのある法令と区分 |
| location | 位置の表示 |
| category | `reference` (参照)、`wording` (字句)、`logic` (論理)、`outdated` (失効) |
| type | 種類。reference: `missing_target` `wrong_target` `wrong_law` `stale_numbering`、wording: `typo` `wrong_word` `missing_word` `numeric_mismatch` `bracket`、logic: `contradiction` `circular_definition` `overlapping_definition` `dead_provision` `uncovered_case` `inverted_wording`、outdated: `expired_deadline` `abolished_body` `abolished_law` `obsolete_system` |
| severity | `strong` (意味が変わる・適用を誤らせる)、`weak` (意味は通じる書き誤り)、`none` |
| spent | 1 なら役目を終えた規定に残った不整合 (確定した誤りとは別に数える) |
| summary | 二次読解の根拠 |
| fix | 直し方の案 |
| evidence_kind | Lean の証拠の種類: `brokenRef` `bracket` `itemGap` `staleName` `expired` `reading` |
| quote | 証拠の文字列 (参照の文字列か原文の引用) |
| source | `mech:<検査>` か `reading:<モデル>` |
| verifier | 二次読解のモデル |
| lean_theorem | 証拠を確かめる Lean の定理 (`JpLaw.Pilot.<系統>.f_<ID>_ok`) |

## candidates: 二次読解した候補すべて

| 列 | 内容 |
|---|---|
| candidate_id | 候補の ID |
| check | `broken_ref` `bracket` `item_gap` `stale_name` `expired` `definition` `reading` |
| law_id, unit_id | 位置 |
| category | 二次読解の分類 (無ければ候補の分類) |
| claim | 二次読解に示した指摘の文 |
| verdict | `real_error` `spent_provision` `not_error` `unsure` |
| severity, reason | 二次読解の判断と根拠 |
| verifier | 二次読解のモデル |

## norms: 規範

| 列 | 内容 |
|---|---|
| norm_id | 規範の ID |
| unit, unit_id, law_id | 区分 |
| kind | `purpose` (目的) `definition` (定義) `scope` (適用範囲) `obligation` (義務) `prohibition` (禁止) `permission` (許可・できる) `power` (権限) `procedure` (手続) `delegation` (委任) `penalty` (罰則) `effective` (施行期日) `transitional` (経過措置) `amendment` (他法令の改正) `deleted` (削除) `other` (規範を含まない区分) |
| subject | 名宛人・主体 |
| offset | 区分の文の中での引用の位置 (文字単位、0 から) |
| quote | 原文の引用。Lean の `norms_*_ok` が、この位置に一字一句あることを確かめる |

## refs: 証明した参照

| 列 | 内容 |
|---|---|
| ref_id | 参照の ID |
| law_id, unit_id | 参照元 |
| offset | 区分の文の中での参照の文字列の位置 |
| raw | 参照の文字列 (「第二十三条第二項」など) |
| target_law_id | 参照先の法令 |
| target_tree | `main` (本則) か `suppl` (原始附則) |
| target_key | 参照先の番号「条/項/号」 (`23_2/1/` は第二十三条の二第一項) |
| status | 抽出時の状態 (`ok`、号の項が決まらない `ok_ambiguous`、別の読み方で通る `ok_alt`) |
| lean_check | `Ref.check` (文字列の照合・番号の読み・参照先の現存を検査) か `Ref.checkTarget` (参照先の現存だけ) |
