## 結果
12 件の修正はすべて完了し、パイプラインを最初から最後まで再実行しました。`lake build` は `.lake/build` を消したクリーンビルドで 456 ジョブとも成功しています（1分21秒、error・warning・sorry はいずれも 0）。Python と Lean の差分テストは、乱択と実データのどちらも不一致 0 です。git には触れておらず、verified.json の md5 も変わっていません。REPORT.md、viz/、crossjudge/ も変更していません。

指示から外れた点が 2 つあります。

- **修正 1b を狭めました。** 指示どおり「外部法令の連鎖から継承した場合は、現在位置を候補にしない」を全件に適用すると、条件が悪化した参照が 242 件出ました。中身を見ると、括弧の中の単独の「第N号」が自法令を指している誤検出が多く含まれていました。
  - 例：「投資信託及び投資法人に関する法律第二条第十二項に規定する投資法人（第一号に掲げる法人を除く。）」
  - 例：「森林法第十条の十五第四項第四号に規定する治山事業（第七号又は…）」
  - 対処として、括弧書きの親から継承した連鎖（`paren_origin`）に限り、現在位置の候補を残しました。
  - これで 104 件に減り、パネルが挙げた 3 例はいずれも意図どおりの結果になります。
- **修正 7 では、ambiguous にならない場合の戻り値を 2 通りにしました。** 他の項に削除済みの号しかないときは deleted_item、どこにもないときは missing_item を返します。Python と Lean は同じ動作です。

確認に使ったスクリプトは `<scratch>/fixcheck/` にあります。

## 修正ごとの変更と確認

**1. 別の読み方による救済が広すぎた問題**
- 1a（py/extract.py:630, 663）
  - 内部参照が範囲注記になっている場合と、「この法律」などで自法令を明示している場合は、ほかの法令（seen_ext）の候補を作らないようにしました。
  - この判定は「及び」などでつながった後続の参照にも引き継ぎます（`self`）。
- 1b（extract.py:632, 672）
  - 条が明示されている場合と、外部法令の連鎖から継承した場合は、現在位置の候補を作りません。
  - ただし、上に書いたとおり括弧書きから継承した場合は除外しています。
- 確認は `python3 fixcheck/one.py <法令ID> <条> <文脈>` で行いました。
  - 423AC0000000117 45条：法人税法 `141//3` と `141//4` は、ok_alt から **missing_item** に変わりました。
  - 403AC0000000002 9条：同じく **missing_item** になりました。
  - 325AC0000000110 101条：`第百十二条` は、国税通則法による救済がなくなり **deleted_article** になりました。
- 1c（py/gen_lean.py:218-239）
  - 別の読み方でだけ解決する参照は `alt_ok_<法令ID>` という別の定理にし、lean_index に `positive_alt` として記録しました。
  - 生成された Check ファイルを解析して照合した結果は次のとおりです。
    - `refs_ok == primary-only: True`、`alt_ok == alt-only: True`
    - refs_ok に紛れ込んだ別読みのキーは 0 件
    - alt_ok の定理は 640 本

**2. 条のない本則（1,200 法令）**（extract.py:148 `provision_articles`, 784-801／textchecks.py:22）
- 項を偽の条 (0,) で包むようにしました（`no_article=True`）。附則の偽の条も同じ関数で作ります。
- 確認（`fixcheck/stats.py`）：
  - この 1,200 法令の本則から取れた参照は **0 件から 6,179 件** になりました。内訳は external ok 4,810 件、law_unresolved 539 件などです。
  - no_tree は 56 件から 0 件になりました。

**3. 法令名を特定できない前置き**（extract.py:687）
- 捨てていた参照を、kind `unknown_external`、status `law_unresolved`、`law_hint` 付きで記録するようにしました。解決処理はしません。
- 確認：**53,231 件**で、すべて本則です（パネルの値は約 52,733 件。差の 539 件は修正 2 で新たに検査対象になった法令の分です）。

**4. 「附則第N項」**（extract.py:553, 593）
- 前の本則の連鎖から条を継承しないようにし、条は (0,) としました（附則が項だけで書かれている場合の偽の条）。
- 修正の途中で、「新法附則第二項並びに第四十四条」の第四十四条まで附則扱いになる退行が出たため、直しました。
- 確認：
  - 328AC1000000182 の「第五条又は附則第十三項」は、`5/13/ missing_article` から `0/13/ ok` に変わりました。
  - 325AC0000000290 60条の第44・47・55・58条は、以前と同じく ok です。

**5. 題名の後方一致の 40 字上限**（extract.py:216, 257, 782）
- 上限を、いちばん長い題名の長さ（148 字）にしました。前方を見る範囲も max(120, 148) 字に広げています。
- 確認：357M50000040013 の「長期信用銀行法第十七条において準用する…命令第一条第一項」の参照先が、412M50000042039 から正しい **412M50000042040** に変わりました。

**6. 相対参照**（extract.py:377-431）
- 次項と次号は、指す先が削除済みなら deleted_paragraph／deleted_item を返すようにしました。次号の参照先も返すようにしています。
- 前N条・前N項・前N号・前各項などは、ノードの数ではなく、ノードがカバーする番号の数（`covered`）で数えるようにしました。
- 実データでは該当例がなかったため、合成した法令で確かめました（`fixcheck/synth_test.py`）。

| ケース | 修正前（パネルが持っていた旧抽出器の写し） | 修正後 |
|---|---|---|
| 次項→削除された第2項 | ok | deleted_paragraph |
| 次号→削除された第2号 | ok | deleted_item |
| 範囲ノード「1:2」の後の前二条 | no_antecedent | ok（同じ位置の前四条は no_antecedent のまま） |
| 範囲ノード「1:2」の後の前二号 | no_antecedent | ok |

- Lean 側でも `artsBefore rng [3] = some 2` と `itemsBefore … = some 2` を `decide +kernel` で通しました（fixcheck/Fix8.lean）。

**7. 項を省いた号の参照**（extract.py:325／Basic.lean:77-78）
- ambiguous と判定する数に、削除されていない号だけを入れるようにしました。
- 確認：
  - fable の difftest は、`cases=18000 mismatches=0 parseKey-path mismatches=0` でした。
  - opus の実データ diff は 4,800 件で `mismatches 0` でした。旧版の Diff.lean はデータモジュールを import すると noncomputable エラーになるため、木を直接埋め込む形に直して実行しています（fixcheck/opus/）。
  - 合成した例で、「第一条第二号」が ok_ambiguous から deleted_item に変わることも確かめました。

**8. 先行条項なし（noante）の定理**（gen_lean.py:80 `noante_claim`／Basic.lean:152-175 に `artsBefore`／`parasBefore`／`itemIndex`／`itemsBefore`／`itemCount` を追加）
- すべての定理を `(… Option).any (…) = true` の形にしました。参照元の条・項・号が存在しなければ none になり、定理は偽になります。
- 号レベルの前N号と次号も、定理として出すようにしました。
- 定理にしなかった 7 件（すべて附則内）は、理由を付けて `noante_unproven` に記録しました。
- 確認（Fix8.lean）：参照元の条が存在しないとき、旧形式（`getD 0 + 1 = length`）は**真**になり、新形式は false になることを `decide +kernel` で示しました。

**9. 定理名の安定化**（gen_lean.py:62, 244）
- 定理名を `fail_<src>_<sha1 の先頭 8 桁>` にしました。noante も同じ方式です。
- 確認：
  - gen_lean を再実行すると、`lean_index identical after regeneration` になりました。
  - 6,539 件すべてで、名前がハッシュと一致し、Check ファイルに定理が実在し、重複はありません。

**10. lint.py と resolve.py の共通化**（resolve.py:54 `resolve_ref`／lint.py:14, 51）
- 両方が同じ関数を使うようにしました。lint の検査対象に suppl_to_main と suppl_local を加え、別読みの解決は参照が附則なら附則の木に対して行います。
- 確認（`fixcheck/lint_vs_pipe.py 300`）：300 法令の 106,123 参照で、status と alt_used がすべて一致しました（不一致 0）。BAD かどうかと lint の指摘の有無の食い違いも 0 です。

**11. textchecks**（textchecks.py:36, 60, 32）
- REPEAT_OK は、許可パターンが一致箇所そのものと重なるときだけ抑制するようにしました。
- 許可リストから「にに対」を外し、Subitem も検査対象に加えました。
- 確認：
  - 語の重複の検出は 69 件から 97 件になりました。新しく、本物の誤記「者にに対し」（413M60000800110 70条）が見つかりました。
  - 単体テストでは、「ゆでがに…をを」の「をを」が抑制されなくなりました。

**12. aggregate.py**
- 母数を現行のプールから取るようにしました。共通化のため、candidates.py を `build_pools()` に切り出し、`__main__` ガードを付けています。
- 指定された古い ID 8 件は集計から外します。
- 引数なしで実行すると verified.json は読むだけで、書き換えるのは verify_summary.json だけです。
- 確認：`judged 475 after dropping 8 stale ids`、推定総数は 928 から 955 になりました。verified.json の md5（7292fab3…）は変わっていません。

## 修正前後の比較

| 指標 | 修正前 | 修正後 |
|---|---|---|
| 参照の総数 | 1,298,008 | 1,358,618 |
| ok | 1,257,123 | 1,263,616 |
| ok_alt | 3,039 | 2,965 |
| ok_ambiguous | 39 | 39 |
| missing_article | 3,765 | 3,883 |
| missing_paragraph | 1,333 | 1,372 |
| missing_item | 1,952 | 2,029 |
| deleted_article | 1,184 | 1,200 |
| deleted_item | 10 | 16 |
| BAD の合計 | 8,244 | 8,500 |
| law_unresolved | 0 | 53,231 |
| law_not_in_force_dataset | 15,961 | 16,452 |
| no_tree | 56 | 0 |
| no_original_suppl | 131 | 0 |
| no_antecedent | 27 | 30 |
| refs_ok のキー数 | 552,957（7,448 定理。別読みだけで解決するキー 1,422 件が混入） | 556,200（8,320 定理。主たる読み方のみ） |
| alt_ok のキー数 | 別の定理としては無し | 2,148（640 定理） |
| 不存在・削除済みの定理 | 6,335 | 6,539 |
| noante | 18 定理 | 17 定理と未証明 7 件（30 参照、重複を除くと 24 件） |

変異テストの検出率（各 40 試行）：

| 変異の種類 | 修正前 | 修正後 |
|---|---|---|
| dangling | 0.90 | 0.925 |
| deleted_target | 0.925 | 0.95 |
| no_antecedent | 1.0 | 1.0 |
| repeat | 0.975 | 1.0 |
| missing_dai | 0.975 | 0.975 |
| bracket | 0.975 | 1.0 |

新法令の lint：指摘数は 8 件で変わりません。附則の参照も検査するようになったため、「未施行条への参照」として除外された件数が増えています（例：35 件から 49 件）。

## ok／ok_alt から BAD に変わった参照
`data/newly_bad.json` に 104 件を書き出しました。フィールドは src_law, loc, raw, ctx, kind, law, target, status と、修正前の値（before_status, before_kind, before_law, before_target, before_alt_used）です。

- 104 件すべてが ok_alt からの移動です。ok から BAD になったものは 0 件です。
- 修正前に救済していた読み方の内訳は、現在位置が 84 件、ほかの法令が 20 件です。
- kind と status の内訳：

| kind | status | 件数 |
|---|---|---|
| external | missing_item | 53 |
| internal | missing_item | 14 |
| internal | missing_article | 9 |
| internal | deleted_item | 5 |
| external | missing_article | 5 |
| external | deleted_article | 4 |
| internal | deleted_article | 4 |
| external | missing_paragraph | 4 |
| suppl_internal | missing_article | 3 |
| internal | missing_paragraph | 2 |
| external | deleted_item | 1 |

このほか、ok／ok_alt 以外の状態から BAD に移った参照があり、newly_bad.json には入っていません。

- no_original_suppl から missing_article が 26 件、missing_paragraph が 21 件。
  - 項だけで書かれた附則にも木ができ、検査されるようになったためです。
  - 「立法第百四十九号附則第十三条」のように、参照先の法令の判定を誤った抽出が含まれます。
- no_tree から missing_article が 19 件。

## 完了できなかったもの
ありません。

## 主なファイル
- 変更したコード：`py/extract.py`, `py/resolve.py`, `py/lint.py`, `py/gen_lean.py`, `py/textchecks.py`, `py/aggregate.py`, `py/candidates.py`, `lean/JpLaw/Basic.lean`
- 生成物：`data/lean_index.json`, `data/newly_bad.json`, `data/before_lean_index.json`, `data/before_status.json`, `data/before_mutation_results.json`, `data/mutation_results.json`, `data/verify_summary.json`, `data/newlaw_lint.txt`, `data/lean_build_fix.log`（クリーンビルドのログ）
- 修正前の抽出データ全体：`<scratch>/before_extracted/`
- ok／ok_alt 以外も含む全状態遷移の表：`<scratch>/fixcheck/transitions.json`
