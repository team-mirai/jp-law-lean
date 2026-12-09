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
| type | 種類。reference: `missing_target` `wrong_target` `wrong_law` `stale_numbering` `broken_substitution` (読み替えた後の文が成り立たない)、wording: `typo` `wrong_word` `missing_word` `numeric_mismatch` `bracket`、logic: `contradiction` `circular_definition` `overlapping_definition` `scope_leak` `dead_provision` `uncovered_case` `inverted_wording`、outdated: `expired_deadline` `abolished_body` `abolished_law` `obsolete_system` |
| severity | `strong` (意味が変わる・適用を誤らせる)、`weak` (意味は通じる書き誤り)、`none` |
| spent | 1 なら役目を終えた規定に残った不整合 (確定した誤りとは別に数える) |
| summary | 二次読解の根拠 |
| fix | 直し方の案 |
| evidence_kind | Lean の証拠の種類: `brokenRef` `bracket` `itemGap` `staleName` `expired` `reading` (原文の引用 1 か所) `reading2` (矛盾など、原文の引用 2 か所) `substMissing` (読み替える文言が、参照先の区分のどれにも無い) |
| quote | 証拠の文字列 (参照の文字列か原文の引用) |
| source | `mech:<検査>` か `reading:<モデル>` |
| verifier | 二次読解のモデル |
| lean_theorem | 証拠を確かめる Lean の定理 (`JpLaw.Pilot.<系統>.f_<ID>_ok`) |

## candidates: 二次読解した候補すべて

| 列 | 内容 |
|---|---|
| candidate_id | 候補の ID |
| check | `broken_ref` `bracket` `item_gap` `stale_name` `expired` `definition` (定義の食い違い・循環・範囲外の使用) `yomikae` (読み替える文言が参照先に無い) `reading` (1 回目の読解の指摘 `R…` と論理の読解の指摘 `L…`) |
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

## defs: 拾った定義

`py/pilot/defs.py` が拾った定義です。食い違い・循環・範囲外の使用の突き合わせは、この表の定義どうしと、定義と用語の使い方で行います。

| 列 | 内容 |
|---|---|
| def_id | 定義の ID |
| law_id, unit, unit_id | 定義のある区分 |
| offset | 区分の文の中での用語の位置 (toha・ika は「X」の「の位置、inline・limit・other・bare は X の先頭、kakugo は 0) |
| term | 用語 |
| form | `toha` (「X」とは…をいう)、`ika` ([以下][範囲において]「X」という・と総称する)、`inline` (X（…をいう。[以下][範囲において]同じ。）)、`limit` (X（…に限る／を除く／を含む。…同じ。）: 既にある用語の縮小・拡張)、`other` (X（…当該職員。…同じ。）: 上の形以外で終わる括弧書による言い換え)、`kakugo` (次の各号に掲げる用語の意義は…の号)、`bare` (「」の無い「第三条第二号の一般国道（…）とは、」「X とは、」) |
| scope_text | 範囲の語 (「以下この章」「次号」「次章…を除き、以下」など。「以下」で始まるものは定義のある区分から先。無ければ法令全体) |
| scope_units | 定義が適用される区分の数 |
| scope_partial | 1 なら範囲の語の一部を読めなかった (読めた部分だけで範囲を作った) |
| body | 定義の本文 (言い換えの元の語句。limit・other は「X（…）」の形。続けて付いた括弧書もつなぐ) |
| borrowed_by | 子法令が「<この法令>において使用する用語の例による」と定めているとき、その子法令の ID (範囲に子法令の全区分を加えた) |
| lean_check | `Defn.check` (用語が原文のその位置に定義の形で書かれている: 「」の後が「とは」・「という」、前が「以下」「において」「単に」、用語に続く括弧書が対応して閉じ、その終わりが「をいう。」などと範囲の語「…同じ。」、用語の左が語の切れ目、をカーネルで確かめた) |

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
| lean_check | `Ref.check` (文字列の照合・番号の読み・参照先の現存を検査)、`Ref.checkTarget` (参照先の現存だけ)、`LawRef.check` (略称・題名・「同法」を経由する他法令への参照。法令を示す語と、その語から法令への結び付きも検査) |
| law_word | LawRef の法令を示す語 (略称か題名)。一般語の「法令」の括弧書の中の参照 (この法律自身) は「法令（」 |
| law_word_offset | 法令を示す語の位置 |
| via | `alias` (略称の定義の法令番号で結び付く)、`title` (題名)、`own` (一般語の「法令」の括弧書の中。この法律自身) |
| link | `adjacent` (語の直後に参照)、`same:同法` (「同法」の先行詞。同法・同令・同規則などの種類が参照先の法令番号の種類と合うこともカーネルで確かめる)、`carried` (「同条第一号」「第二項」など、条を書いた参照から続く。並びの間に他の参照が無く、書かれていない条・項を並びから引き継いだ番号と一致することもカーネルで確かめる) |

## defs.json の cycles: 定義の循環

`py/pilot/cycles.py` が探し、`gen_lean.py` が `Cycles.lean` の `cycle_<i>` にする (出力の表には入れず、`defs.json` にだけある)。

| 欄 | 内容 |
|---|---|
| defs | 輪の定義 (`defs` の添字)。辺 i は defs[i] から defs[i+1] (最後は先頭) へ |
| terms | 輪の用語 |
| edges[i].kind | `use` (定義の文に次の用語が現れる)、`ref` (定義の文の参照が指す区分に次の用語が現れるか、参照先が次の定義で「に規定する」と続く)、`lawref` (系統の別の法令を題名で示す参照で、同じ) |
| edges[i].p | 定義の文の中での使用・参照の位置 (`use`・`ref`) |
| edges[i].raw | 参照の文字列 (`ref`) |
| edges[i].r | 他法令への参照 (`lawref`。`LawRef` の欄: u・off・raw・poff・name・tgt・key・pos) |
| edges[i].v, q | 参照が指す区分と、その中で用語が現れる位置 |
| edges[i].borrowed | 用語の定義を、系統の別の法令から借りた (区分の法令が定義していない用語) |

