# jp_law_lean クロス検証レポート（Fable 席）

目的は、e-Gov 全法令を Lean 4 で形式化して参照切れと字句誤りを検出するパイプラインの正しさを、独立に再現して確かめることです。

結論を先に書きます。

- Python と Lean の `resolve` の意味論の食い違いは見つかりませんでした。
- 空虚な定理も見つかりませんでした。
- REPORT.md の表の数値は、すべて手元で再現できました。
- 問題は Lean の外側にあります。壊れた参照を ok に変える alt 救済と、黙って落ちる参照・法令の 2 系統です。critical は 0 件、major 3 件、minor 7 件です。

表記と前提は次のとおりです。

- `R` = `.`
- `S` = `<scratch>/review_fable`
- リポジトリのファイルは編集していません。スクラッチはすべて `S` にあります。
- `S/laws.pkl` は `python3 S/load.py` で `data/extracted` から作り直せます。
- 他席の出力（`R/data/codereview/`）は読んでいません。

---

## Findings

### F1（major）alt 救済が、実際に壊れている自法令内参照を ok にしている

**場所**
- `R/py/extract.py:609-623`（`cls == "internal"` なら直接参照でも必ず alts を作り、同じ単位で直前に出た他法令 `seen_ext[-3:]` を同じキーで候補に入れる）
- `R/py/resolve.py:87-96`（どれか 1 つ解決すれば `ok_alt`）
- `R/py/gen_lean.py:81-88`（`ok_alt` は alt 側の法令とキーで正の定理に入る）

**何が悪いか**
- 「第N条において同じ」のような定義の射程は、定義上その法令自身の条を指します。その条が自法令で削除済み・不存在でも、同じ段落に出てきた他法令に同番号の条があれば ok になります。
- Lean の定理は「他法令にその条がある」ことを証明しているだけです。それが 552,957 件の「実在の証明」に数えられています。
- `ok_alt` の 3,039 件は母集団（R-INT / R-EXT）から外れ、二重読解の標本にも入っていません。
- REPORT 5章が R-REL で「定義の範囲に削除条が残るもの」として確定したのと同じ型の誤りを、こちらでは系統的に見逃しています。

**再現 1: 射程注記なのに他法令で救済された参照**
```
$ python3 S/q2.py     # ok_alt の内訳
1449 ('external', 'ext->internal', 'samekey')
850 ('internal', 'int->ext law', 'samekey')
262 ('internal', 'int->internal other key', 'diffkey')
259 ('external', 'ext->other ext law', 'samekey') ...
$ （S/scope_rescued.json を作ったワンライナー。internal→他法令の救済のうち、直後が「において同じ／において「」のもの）
internal->ext-law rescues where the ref is a scope note: 17
Counter({'missing_article': 8, 'deleted_article': 4, 'missing_item': 3, 'missing_paragraph': 2})
```
17 件の内訳は次のとおりです。
- 4 件は段階施行の未施行条（507AC0000000042）。
- 1 件は抽出側の継承ミス（首都圏近郊緑地保全法 8条4項）。
- 残り 12 件は、`py/show.py` で自法令側に参照先が無いか削除済みであることを確認しました。

確認した 12 件の例です。
```
$ python3 py/show.py 325AC0000000110 112   → 「第百十一条から第百十三条まで [項1] 削除」
   （資産再評価法 101条「以下この条、第百七条、第百九条及び第百十二条において同じ」。国税通則法 112条で救済）
$ python3 py/show.py 338AC0000000081 15    → 「第十五条 [項1] 削除」（共同溝法 5条。道路法 15条で救済）
$ python3 py/show.py 426M60000400001 41    → 「第三十七条から第五十六条まで 削除」（公認会計士法 41条2項で救済）
$ python3 py/show.py 346M50002000027 14_3  → 「条 14_3 はこの版に存在しない」（勤労者財産形成促進法施行規則 1条の3）
$ python3 py/show.py 411M50000042031 15    → 「条 15 はこの版に存在しない」（同規則は 14条まで）
```
ほかに次の 7 件があります。
- 沖縄復帰・退職手当政令 1条3項 → 7条（削除）
- 会社法整備法 19条2項 → 94条（不存在）
- 入会林野施行規則 17条 → 20条（不存在）
- 一般社団法人法施行規則 4条3号ロ → 58条2号（58条に号なし）
- 協同組織金融機関優先出資法施行令 7条 → 20条2項（1項のみ）
- 金融機関等組織再編内閣府令 4条 → 6条3号、10条2項2号（号なし、2 件）

**再現 2: Lean が別法令を証人にしている**
```
$ grep -n "theorem refs_ok_325AC0000000110 " R/lean/JpLaw/Check/*.lean | grep -o 'T_337AC0000000066, "[^"]*"'
T_337AC0000000066, "112||;117|2|;..."      ← 国税通則法 112条。資産再評価法 112条の不存在定理は無い
$ （S で集計）distinct positive keys: 552957 | keys contributed by ok_alt refs: 2212 | keys supported ONLY by an alt interpretation: 1422
```

**再現 3: 見逃し率の合成推定**（`python3 S/q3.py R`、`python3 S/q5.py R`）

正しい参照の条番号だけを差し替えた合成実験です。実エラーの分布ではありません。
```
internal ok refs starting with explicit 第N条 (main): 248832
  with >=1 external alt law: 34753 14.0%
  article typo -> maxart+1: rescued by alt in 15173 (43.7% of those with ext alt, 6.1% of all)
  article typo -> maxart+37: rescued by alt in 10183 (29.3% ..., 4.1% of all)
external ok refs: 506243  with alts (non-direct): 154590 30.5%
  article typo -> target maxart+1: masked 20086 (13.0% of non-direct, 4.0% of all)
BAD のうち alts 付き: internal 1160 救済 / 1185 残存、external 1874 救済 / 2227 残存
```
- 変異テスト（`R/py/mutate_test.py:73`）は `maxart + 37` で差し替えています。現実的な誤記（+1）では救済率が 29% から 44% に上がるので、REPORT の「検出率 90%」は alt 救済に対して甘めです。

**修正案**
- `SCOPE_NOTE` に当たる参照と「この法律／この省令」明示の参照には、他法令の alt を付けない。
- 直接（`direct`）の internal 参照への `seen_ext` 救済をやめるか、別ステータスにして Lean では「一次解釈は不存在」定理も出す。
- `ok_alt` を独立クラスとして二重読解の標本に入れる。
- 552,957 から alt のみで支えられた 1,422 キーを分けて報告する。

---

### F2（major）本則が条を持たない 1,200 法令は、本則がまったく検査されていない

**場所**
- `R/py/extract.py:113`（`build_articles` は `Article` しか拾わない）
- `R/py/extract.py:747`（本則は `iter_units("main", arts, …)` のみ。附則にある条なし用の fake article 処理（758-763）が本則には無い）
- `R/py/textchecks.py:22`（同様に `Article` 起点）

**何が悪いか**
- REPORT 2章は「本則はすべて検査した」としていますが、項だけで構成される本則を持つ法令は木が空になり、参照も字句も 0 件です。
- これらの法令を指す参照は `no_tree` になり、どこにも集計されません。

**再現**
```
$ python3 S/noart.py R
laws with article-less paragraphs in main: 1200 of which with zero Article: 1200
orphan paragraphs: 1784 ref-like tokens in them: 8516
$ python3 S/q1.py
laws with empty main tree: 1200
main-scope refs extracted from them: 0
external refs pointing at empty-tree laws: Counter({'no_tree': 11, 'ok': 3})
```
- 法令数では 13% ですが、文字量は本則全体の約 0.5% です（`S/tc_scan.py` の出力で noart 445,758 字、条あり 82,432,648 字）。

**修正案**
- 本則でも条なしのときは附則と同じ fake article（`no_article=True`）で単位を作る。
- REPORT の法令数と「本則はすべて検査」の記述に、この除外を明記する。

---

### F3（major・集計）法令を特定できない参照 約 5.3 万件が数えられずに落ち、「検査していない約 2.9 万件」に入っていない

**場所**
- `R/py/extract.py:632-636`（`cls` が internal / external 以外なら `continue`）
- `R/py/extract.py:575-577`（条なしチェーンも同様）
- REPORT.md 注2

**何が悪いか**
- 条・項・号まで読めているのに参照先法令を特定できなかった参照（`unknown_external`）は、記録されずに捨てられます。
- 1,298,008 件にも、注2 の未検査 2.9 万件にも入っていません。
- 除外として REPORT に書かれているのは「旧・改正前」だけです。

**再現**（`extract.py` を `S/inst/extract_inst.py` にコピーし、`continue` の直前にカウンタだけ足したもの）
```
$ python3 S/inst/run.py R S/inst
laws 8999 re-extraction identical to stored (kind,target seq): 8999 refs 1298008
52733 cls:unknown_external
12649 suppl-nonint:external        ← 附則から他法令（REPORT に記載あり）
11559 term                         ← 「第二号被保険者」等。大半は正当な除外
4732 suppl-nonint:unknown_external
1241 noart-cls:unknown_external ...
$ python3 S/inst/run2.py R S/inst    # 本則の 52,733 の内訳
27479 その他(法令名を特定できず)   例: 「設備規則第四十九条の…」「労組法第七条」「準用会社法第七百二十一条」
11521 同法/同条 等(先行なし)
5335 裸の略称(法/令/規則 等)      例: 無線局免許手続規則の「法第六条第二項第九号」
4372 旧/改正前(stale)   4026 新法/旧法/改正法 等
laws with >=1 dropped unknown_external ref: 2931  laws where dropped > recorded refs: 203
```
- 文書化済みの「旧・改正前・新法旧法」約 8.4 千件を除いても、約 4.4 万件が無記載で落ちています。
- 本則だけで、未検査は 2.9 万件ではなく 8 万件超です。

**修正案**
- `unknown_external` を `status: "law_unresolved"` として記録し、注2 に件数を載せる。
- 「同法」の先行なし 11,521 件は、照応の失敗として別に監視する。

---

### F4（minor・集計）「前条第二項」型は 1 か所の記述が 2 件に数えられている

**場所**: `R/py/extract.py:530-532`（relative を追加）と `:608-637`（同じチェーンを internal / external でも追加）

**再現**
```
$ python3 S/q2.py
relative+nonrelative double records: 46852
```
- 直前のレコードが relative で、raw・loc・ctx が同一の非 relative レコードが続く組を数えました。
- 1,298,008 件のうち 46,852 件は同一箇所の二重計上です。「相対参照 227,401」と「直接指す参照 1,028,910」が重なっています。

**修正案**: 件数は文字列上の一致単位で数えるか、注で重複を明記する。

---

### F5（minor）壊れた候補の一部が、Lean にも二重読解の母集団にも入らない

**場所**
- `R/py/gen_lean.py:89-90`（`suppl_local` は無条件に `continue`）
- `R/py/gen_lean.py:179-196`（附則と号レベルの no_antecedent は `continue`）
- `R/py/candidates.py:32-49`

**再現**（`python3 S/load.py`、`python3 S/q1.py`）
```
('suppl_local','missing_article') 47  ('suppl_local','missing_item') 26  ('suppl_local','missing_paragraph') 8  ('suppl_local','deleted_article') 3
('no_antecedent','main','prev-1-item') 1   ('no_antecedent','main','prev-5-item') 1
('no_antecedent','suppl:original', …) 計 7   ('deleted_article','suppl:original','key') 2
```
- 附則内の自己参照の BAD 84 件、号レベルの先行なし 2 件、附則の相対参照 9 件は、どのクラスにも現れません。
- REPORT 注3 は `suppl_local` の ok 3,890 件にしか触れていません。
- R-REL の母集団 29 は出現数で、同一箇所の重複を除くと 24 です（427M60000100135 の 11条1項「前項」が 5 回）。確定 14 件に重複はありません。

**修正案**: これらを R-SUP / R-REL の母集団に入れるか、除外件数を明記する。

---

### F6（minor）字句チェックの見逃し

**場所**
- `R/py/textchecks.py:16`（`REPEAT_OK` の `にに対`）
- `R/py/textchecks.py:21-29`（`units()` が Subitem を見ない）

**再現**（`python3 S/tc_scan.py R`）
```
suppressed by REPEAT_OK: 1 ('にに対', 'にに')
  ('413M60000800110', '…法第五十九条第一項の登録を受けようとする者にに対し、第三項に規定するもののほか…')
Subitem units (never text-checked): bracket-mismatch units: 9 repeat hits: 27
chars: {'para+item': 82432648, 'subitem': 7442107, 'noart': 445758}
```
- マンション管理適正化法施行規則 70条5項の「者にに対し」は実在の助詞重複です。許可リストの `にに対` がコーパス中で抑止したのはこの 1 件だけで、TXT-REP の「3 件・全件判定」から漏れています。
- イロハ（Subitem）の本文 744 万字（本則の約 8%）は、括弧・重複の検査対象外です。括弧不整合の単位が 9 件あります。Subitem の重複ヒット 27 件は、見た範囲では「までである」等の正当な表現でした。
- `がが` の抑止 14 件は「がけ崩れ」「がん原性」「が床」で、問題ありません。

**修正案**: `にに対` を外す。`units()` に Subitem を加える（`extract.iter_units` と同じ走査）。

---

### F7（minor）題名の接尾辞照合が 40 字で打ち切られ、別法令に取り違える

**場所**: `R/py/extract.py:229`（`range(min(len(seg), 40), 0, -1)`）

**再現**（`python3 S/q6.py R`）
```
titles 8941 dup titles dropped: 25 titles >40 chars: 1979
attributed to a law whose title is only a SUFFIX of the title actually written: 62
   (>40 chars, 'ok') 55   (>40 chars,'missing_paragraph') 5   ('deleted_article') 1
例: 「長期信用銀行法第十七条において準用する銀行法第二十六条第二項に規定する区分等を定める命令」第一条第七項
    → 「銀行法第二十六条第二項に規定する区分等を定める命令」に解決して ok
```
- ctx の前 45 字で判定しているので下限値です。うち 55 件は誤った法令で ok になっています。

**修正案**: 上限を最長題名の長さにする。

---

### F8（minor）verified.json / candidates.json の Lean 定理名が現行ビルドと対応していない

**場所**: `R/py/gen_lean.py:168-169`（定理名が通し番号 `fail_<src>_<n>`）、`R/py/candidates.py:39-40`

**再現**（`S` で実行）
```
verified rows w/ lean_thm: name still denotes same ref: 12  stale name: 238
confirmed rows citing a lean_thm: 32  name exists & denotes same ref in current build: 10
C0018 cites fail_413M60000008104_4398 -> in current index: False | current name: ['fail_413M60000008104_4151']
```
- 標本を取った後に再生成したため、番号がずれています。
- 参照そのものは現行ビルドでも証明済みですが、確定例から定理を辿れません。

**修正案**: 定理名を (src, tgt, key, status) のハッシュ等の安定名にする。

---

### F9（minor）リンターが本体パイプラインと違う判定をする

**場所**: `R/py/lint.py:50-62`

**再現**（`python3 S/q7.py R`、附則参照を持つ 250 法令・70,735 参照）
```
DISAGREE ('external', 'suppl_extract_skip', 'lint flags') 12
DISAGREE ('suppl_to_main', 'missing_article', 'lint silent') 34   deleted_article 18, missing_item 11, missing_paragraph 11
```
- 抄録附則への参照（本体は skip）を、リンターは不存在として指摘します。
- 附則から本則への壊れた参照（本体では R-SUP）は、リンターは一切出しません。
- `lint.py:55` の alt は `suppl` を無視して本則の木で解決します。`resolve.py:65` は附則の木を使います。
- 新法試用と変異テストは、このリンターの挙動で測られています。

**修正案**: 判定を `resolve.py` と共通の関数にまとめる。

---

### F10（minor・記述）REPORT と成果物のずれ

- **注2 のラベル**: 「改正法の附則にあるもの（3,610 件）」の実体は `suppl_extract_skip` です（`R/py/resolve.py:82-83`）。他法令の原始附則が抄録なので検査しなかった参照で、改正法附則ではありません。
- **注2 に無い未検査**: `no_original_suppl` 131 件と `no_tree` 56 件があります。
- **集計スクリプトとの不一致**: `R/py/aggregate.py:25` は古い `candidates_summary.json`（R-INT 1905/100、R-EXT 4020/120）を使います。`verify_summary.json` の R-EXT 推定は 670 で、REPORT の 667 と合いません。REPORT の表は `aggregate.py` の出力からは再現できず、手計算です。
- **点推定の合計**: 表の値の和は 114+667+14+35+77+15+3 = 925 です（REPORT は「約 920」）。
- **新法試用の 1 件**: REPORT 7章の「未施行条への相対参照 1 件」は、`data/newlaw_lint.txt` では `[missing_item] 82条1項「前条第二号」→ 78//2` です。未施行の 79〜81 条が現行版に無いため、「前条」が 78 条に束縛されています。段階施行法では、前条・次条が隣の施行済み条に黙って付く一般的な問題です。

---

## 確認して問題なかった点

**1. Python と Lean の `resolve` の意味論**
- ランダム木 6,000 ケース（範囲・削除・枝番・項なし号を含む）で不一致 0 件でした。
  ```
  $ python3 S/difftest.py R 1000 S/diff1.lean && cd R/lean && lake env lean S/diff1.lean
  cases=6000 mismatches=0 parseKey-path mismatches=0
  ```
- 実データ 534 件（全ステータス層別、`ok_alt` と附則木を含む）でも不一致 0 件でした。保存ステータスと JSON 木での再計算の不一致も 0 件です。
  ```
  $ python3 S/real_diff.py R && lake env lean S/real_diff.lean
  real-data cases=534 mismatches=0
  ```
- `lexLe` は Python のタプル比較と同値で、項を省いた号の `ambiguous` 分岐も同じ挙動です。

**2. 生成物とビルドの整合**
- `gen_lean.py` を `S/regen` に再実行した結果は、`lean/JpLaw/Check`、`Data`、`JpLaw.lean`、`lean_index.json` と完全に一致しました（`IDENTICAL`、552,957 / 6,335 / 18）。
- スクラッチのコピーで `lake build --no-build` を実行し、`All targets up-to-date (456 jobs)` を確認しました。
- `sorry` は 0 件です。
- `#print axioms` の結果は次のとおりです。`fail_*` と `noante_*` は公理なし、`refs_ok_*` は `native_decide` の公理のみです。
- noante の 18 定理は、条や項が見つからない場合に偽になる形（`getD 1000`）で、空虚ではありません。

**3. 抽出の再現性**
- 現行の `extract.py` で全 8,999 法令を再抽出し、保存データと (kind, target) 列が全法令で一致しました。

**4. gen_lean の取りこぼし**
- TREE_KINDS の OK と `ok_alt` の合計 1,028,910 件は、すべて正の定理に入っています。
- 同じく BAD 8,147 件は、重複を除いた 6,335 定理に入っています。
- 落ちるのは F5 に挙げたものだけです。

**5. REPORT の数値**
- 再計算で一致した規模の数値は次のとおりです。
  - 10,328 版、8,999 法令、選版の誤り 0 件
  - 242,639 条、504,014 項、464,862 号
  - 参照 1,298,008 件、相対 227,401 件、附則内 3,890 件
  - 未検査 15,961 / 9,778 / 3,610 件
  - 定理 7,448 本、削除 850 件、`ok_alt` 3,039 件、`future_ok` 112 件
- 4章の表（母集団・判定数・確定数・Wilson 区間・推定値）も一致しました。
- 一致したその他の数値は次のとおりです。
  - 確定 98 件（strong 16、slip 82、参照 strong 14、字句 42 slip）
  - 除外 8 件がすべて parser FP であること
  - R-INT 87%、R-EXT 46% と 35%
  - r2 の同意 98/98、重さの修正 3 件
  - 変異テストの各率、新法 23 本と指摘 8 件

**6. その他**
- `origin.py`: broke_later の 6 件は、すべて破壊日より前の参照元版が存在し、判定は妥当でした。追跡 26 件はすべて本則の木です。
- 本則内に入れ子の `Article` は 0 件、数字以外の Paragraph Num も 0 件で、木の汚染はありません。
- `candidates.py` の TXT-REP フィルタが落とした 66 件は、「ののれん」「までである」等の正当な表現でした。
- 法令番号キーの衝突は 2 組ありますが、影響する参照は 0 件です。

---

## スクラッチの場所

- スクリプトと出力: `<scratch>/review_fable/`
  - `load.py`、`q1.py`〜`q7.py`、`difftest.py`、`real_diff.py`、`nested.py`、`noart.py`、`tc_scan.py`
  - `inst/extract_inst.py`、`inst/run.py`、`inst/run2.py`
  - `scope_rescued.json`、`diff1.lean`、`real_diff.lean`、`ax.lean`
- 1.3GB の Lean コピーは削除済みです。

適用した原則は 2 つです。

- Prove It Works: すべての指摘を実データと Lean の実行で確認しました。
- Explain the Number: F1 の見逃し率は合成実験であること、F7 は下限値であることを明記しました。
