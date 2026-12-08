ゴールは、e-Gov の現行法令 8,999 件を Lean で形式化して参照の誤りを検出するパイプラインを独立に検証し、正しさに関わるバグを見つけることです。リポジトリ内のファイルは一切編集していません。スクラッチファイルはすべて <scratch>/review_opus/ に置きました。

# 指摘

## 1. [major] 本則に Article 要素が無い法令 1,200 件は、本則を一切抽出していない。REPORT の「本則はすべて検査した」は事実と異なる
- 箇所: py/extract.py:731 と 747（本則は `build_articles(main)` と `iter_units("main", arts, ...)` だけで処理している）。附則側には条の無い場合の救済（extract.py:759-763 の `fake_el`）があるが、本則側には無い。主張は REPORT.md:36。
- 内容: MainProvision の直下が Paragraph だけの法令（「〜の身分を示す証明書の様式を定める省令」のような単項の省令や政令）は木が空になる。このため参照が 0 件になる。他法令からこれらの法令への参照も `no_tree` になり、検査されない（56 件）。
- 再現: `python3 <scratch>/review_opus/notree.py`
  ```
  1200 main-scope refs extracted: 0 "第N条/項/号" occurrences in their MainProvision: 6693
  [(('Paragraph',), 1200)]
  ```
  種別の内訳は MinisterialOrdinance 648、CabinetOrder 361、Act 113、Rule 56、ImperialOrder 22。現役の例を挙げる。
  ```
  508M60000002056 公益通報者保護法第十六条第一項の規定による立入検査をする職員の携帯する身分を示す refs: 0
  508M60000008074 日本電信電話株式会社等に関する法律第二条第六項第一号及び第二号の区域を定める省令 refs: 0
  ```
- 修正案: 本則に Article が無いときも、附則と同じく仮の Article で包んで抽出する。参照先の木も同じように作る。直すまでは、REPORT の適用範囲に「条の無い法令 1,200 件（本文中の『第N条』6,693 箇所）は未検査」と書く。

## 2. [major] alt による救済が広すぎて、正しく抽出できた壊れた参照まで ok にしている
- 箇所: 救済候補の生成は py/extract.py:609-622（特に 622 行の、現在位置の条・項に同じ号番号を足す候補 `["internal", (u.a.lo, u.pnum, item_key)]`）。救済の実行は py/resolve.py:88-95、py/lint.py:52-58。Lean への反映は py/gen_lean.py:81-88。
- 実例: 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 第45条第2項第4号の「法人税法第百四十一条第一号から第三号までに掲げる外国法人又は同条第四号に掲げる外国法人」。
  - 現行の法人税法第141条には号が2つしかない。抽出器は参照先（340AC0000000034 の 141//3 と 141//4）を正しく取り、`missing_item` と判定していた。
  - ところが救済で自法令の 45/2/3 と 45/2/4 が当たり、`ok_alt` になった。そのうえ Lean の refs_ok 定理が `45|2|3` と `45|2|4` を「実在」として証明している。
  - 同じ文言の法令が 403AC0000000002、403CO0000000035、404AC0000000015、404CO0000000089 にもある。
- 再現
  ```
  $ python3 -c "...403AC0000000002 の 9条2項4号の参照を表示"
  {'raw': '第三号', 'kind': 'external', 'law': '340AC0000000034', 'target': '141//3', 'status': 'ok_alt', 'status_primary': 'missing_item', 'alt_used': ['internal', '9/2/3'], ...}
  {'raw': '同条第四号', ... 'target': '141//4', 'status': 'ok_alt', 'status_primary': 'missing_item', 'alt_used': ['internal', '9/2/4'], ...}
  法人税法 [{'lo': [141], ... 'i': [{'lo': [1]...}, {'lo': [2]...}]}]}]
  $ python3 py/lint.py data/xml/423AC0000000117_20261201_508M60000400018...xml | grep "45条"   # 141条の指摘は出ない
  $ grep ... lean/JpLaw/Check/*.lean   →  45|2|3 / 45|2|4 / 45|2|5
  ```
- 規模
  - 他法令の条を指す参照が、自法令の現在位置の号で救済された件数は 159 件（inherited 130、relative 29）。現在位置による救済の全体は 249 件。どちらも python3 で ok_alt を分類して数えた。
  - 誤りを注入する再現実験（`python3 <scratch>/review_opus/rescue_sim2.py`、alt を持つ ok 参照の 15% を標本にし、明示された部分だけを壊した）では、壊した参照のうち次の割合が救済で隠れた。
    ```
    internal para+1 trials 9524 rescued 1796 18.9%
    internal item+1 trials 12752 rescued 1047 8.2%
    external para+1 trials 15102 rescued 1192 7.9%
    external item+1 trials 4400 rescued 722 16.4%
    ```
  - alt を持つ参照は約 30 万件ある（internal 145,773、external 154,590）。このため見逃しは数千件の規模になりうる（推定）。
- 修正案: 参照文が条を明示しているもの（前条・同条・第N条や、他法令から継承した条）には、現在位置を使う候補を付けない。他法令への参照を自法令で救済するのは、その条が自法令に「も」実在するときではなく、文脈上あいまいなときだけに限る。救済したものは ok に含めず、別の区分として数える。

## 3. [major] 「実在の証明 552,957 参照」には、抽出した参照先とは別の (法令, キー) の証明が含まれる
- 箇所: py/gen_lean.py:81-88。ok_alt のときは `alt_used` のキーを refs_ok に入れている。
- 内容: Lean が証明しているのは「救済候補のキーが、救済候補の法令の木に在る」ことで、抽出器が出した参照先の実在ではない。指摘 2 の 45|2|3 もこの経路で入っている。REPORT §3 は「保証するのは抽出器が出した参照先が木に存在するかどうか」と書いており、これと食い違う。
- 再現: `python3 -` で ok_alt 以外の正のキー集合と差を取った。
  ```
  positive Lean keys present only because of alt rescue: 1422
  ```
  ok_alt の参照は計 3,039 件。主たる解釈の木と救済の木が別の法令か別のキーになる。
- 修正案: refs_ok と救済分を別の定理（例: `alt_ok_<id>`）に分け、REPORT の実在件数から除く。

## 4. [minor] lint.py は附則から本則への参照を検査せず、附則の救済も resolve.py と違う木で行う
- 箇所: py/lint.py:59（`r["kind"] in ("internal","external","suppl_internal")` だけを対象にし、suppl_to_main 766 件と suppl_local 84 件を落とす）、py/lint.py:55（救済で常に本則の木を引く。`own` か `tree_of(law2)` を使い、suppl フラグを無視する）。
- 再現
  ```
  $ python3 py/lint.py data/xml/405M50000400070_...xml | head -2
  # 特定計量器検定検査規則 ...: 参照 544 件を検査、指摘 4 件
  $ python3 -c "...Counter suppl_to_main 非ok"
  Counter({('suppl_to_main','deleted_article'): 65, ('suppl_to_main','missing_item'): 14, ('suppl_to_main','missing_paragraph'): 8})
  ```
  本則の木で引くと救済されてしまう附則の BAD 参照は 9 件ある（例: 362M50000800006 の suppl_internal「同項第一号」が 71/1/1 で救済される）。
- 影響: REPORT §7 の変異テストと新法 23 本への試用はどちらも lint を使っている。このため原始附則から本則への参照は対象外のまま「実質的な誤りは見つからなかった」と書いている。
- 修正案: lint の判定を resolve.py の関数に一本化し、suppl_to_main と suppl_local も指摘の対象にする。

## 5. [minor] R-REL の「全件判定 29」は、相対参照の問題をすべて含んではいない
- 箇所: py/gen_lean.py:179-196（scope が main でないものと、号の相対参照 prev-N-item / next-item を黙って捨てる）、py/candidates.py:41-49。
- 再現
  ```
  11 ('deleted_article','-','main',True) / 2 ('deleted_article','-','suppl:original',False)
  1 ('no_antecedent','prev-1-item','main',False) / 1 ('no_antecedent','prev-5-item','main',False)
  ...（suppl:original の no_antecedent 7 件）
  11   ← R-REL の母集団に入っていない件数
  ```
  抽出器が出した相対参照の問題は 40 件で、母集団は 29 件。例: 419M60000002052 233条の2 第1項第1号の「前号」、413M60000400001 314条 第5号の「前五号」。suppl_local の BAD 84 件も、Lean・標本・lint のどこにも入っていない。
- 修正案: これらを R-REL と R-SUP の母集団に入れる。入れないなら、REPORT に除外を明記する。

## 6. [minor] 「附則第N項」が直前の本則の条番号を継承する
- 箇所: py/extract.py の継承分岐（`elif inherit is not None and inherit["full"] is not None:` で、suppl が真でも `art_key = inherit["full"][0]` にする）。
- 再現: 328AC1000000182 の「第五条又は附則第十三項」が key `5/13/`（suppl_local、missing_article）になる。同じ型の参照は 101 件あり、うち suppl_local の ok が 12 件、no_tree・suppl_extract_skip などの未検査が 75 件。`python3 -c` で `附則第…項` かつ inherited のものを数えた。
- 修正案: 継承元が本則で、継承先に「附則」があるときは、条を継承しない（条の無い附則として扱う）。

## 7. [minor] 括弧と語の重複の検査が号の細分（イロハ）を読んでいない
- 箇所: py/textchecks.py:21-29（units が Paragraph と Item しか返さない）。一方 mutate_test.py の `plain_sentences` は Subitem にも誤りを入れる。
- 再現: `python3 <scratch>/review_opus/subitem_scan.py` で、細分だけに括弧の不一致が 9 件出た。例: 417M60000200027 第204条の「次に掲げる事項（ｘｉｉｉ）から（ｘｖｉｉ）までに掲げる事項については、…に限る。）」は、開き括弧が抜けているように見える（未判定）。
- 修正案: 細分も units に含める。

# 確かめて健全だったもの
- Python の `resolve_in_tree` と Lean の `resolve` の意味は一致した。D000 の 120 法令について、存在するキー、存在しない条・枝番・項・号、項を省いた号を混ぜた 3,240 キーを、Python と Lean の両方で評価した。結果は `cases 3240 mismatches 0`（`lake env lean --run .../Diff.lean`）。`lexLe` は Python のタプルの辞書式比較と同じで、ambiguous と ok_ambiguous の扱いも同じ。
- gen_lean が出した正の定理のキー集合は、現在の data/extracted から再計算した集合と完全に一致した（`expected 552957 got 552957`、欠落 0、余剰 0）。Check/*.lean より新しい extracted ファイルは無かった。
- refs_ok に空のキー列は無い（`checkKeys t "" = true` になる経路は使われていない）。不存在の定理と先行条項なしの定理は、対象が見つからなければ失敗する形で、空虚な真ではない。
- REPORT の数値を再計算すると一致した。法令 8,999、条 242,639、項 504,014、号 464,862、参照 1,298,008、直接参照 1,028,910、未検査 2.9 万の内訳、不存在 6,335（うち削除 850）、先行条項なし 18、母集団 R-INT 1,874 / R-EXT 3,771 / R-SUP 690、確定 98、点推定と Wilson 区間。標本から外した 8 件はどれも確定ではなく、確定した R-INT と R-EXT の 26 件はすべて最終の母集団に残っている。origins の 6/20 も一致した。
- MainProvision 内に構造要素以外の下に入れ子になった Article は 0 件で、偽の条で木が膨らんではいない。
- `chain_is_term` による除外 13,003 件の上位はどれも用語（第一号被保険者、附則第四十一条退職共済年金など）だった。CITE の文脈ガードで抑えたもののうち、目印が名称から離れているのは 4 件だけで、どれも正しい抑制だった。項番号に枝番がある XML は 1 件だけで影響は無い。

# この判断に効いた原則
- Prove It Works: Lean と Python が同じかどうかを、コードを読んで結論せず、実キー 3,240 件を両方で実行して確かめた。
- Explain the Number: 救済の影響を事例で終わらせず、注入実験で隠れる率（8〜19%）として出した。
