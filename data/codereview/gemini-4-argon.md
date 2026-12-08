コードレビューパネルの一員として、パイプラインの実装（Python・Lean 4）と `REPORT.md` の記述をクロス検証した結果を報告します。スタイル上の問題ではなく、意味論の不一致、証明の健全性・網羅性の欠陥、抽出ロジックのバグ、集計や主張の矛盾に絞って以下に列挙します。

---

### 1. [Critical] 枝番号の順序比較における Python（タプル比較）と Lean（`lexLe`）の意味論の不一致
* **対象ファイル・関数**: `lean/JpLaw/Basic.lean` (`lexLe`, `findArt`, `findItem`) vs `py/extract.py` (`find_child`)
* **該当コード**:
  `lean/JpLaw/Basic.lean`:
  ```lean
  def lexLe : List Nat → List Nat → Bool
    | [], _ => true
    | _ :: _, [] => false
    | a :: as, b :: bs => if a < b then true else if a == b then lexLe as bs else false

  def findArt (as : Tree) (k : List Nat) : Option Art :=
    as.find? (fun a => lexLe a.lo k && lexLe k a.hi)
  ```
  `py/extract.py`:
  ```python
  def find_child(children, key):
      for c in children:
          if c.lo <= key <= c.hi:
              return c
      return None
  ```
* **引き金となる具体例**:
  「第三条から第五条まで　削除」（`lo = [3]`, `hi = [5]`）のような範囲ノードに対し、枝番号付きの「第五条の二」（`key = [5, 2]`）を検索する場合。
* **期待される動作 vs 実際の動作**:
  Python のタプル比較では `(3,) <= (5, 2) <= (5,)` は `(5, 2) <= (5,)` が `False` となるため範囲外と判定されます。
  しかし、Lean の `lexLe` では第1行目に `| [], _ => true` があるため、`lexLe k a.hi` すなわち `lexLe [5, 2] [5]` を評価すると、1要素目の `5 == 5` の後に再帰で `lexLe [2] []` が呼ばれ、第2行目の `| _ :: _, [] => false` で `false` になります。
  逆に、範囲が「第三条の二から第五条まで」（`lo = [3, 2]`, `hi = [5]`）のとき、単なる「第三条」（`key = [3]`）を検索すると、Python では `(3, 2) <= (3,)` は `False`（範囲外）ですが、Lean の `lexLe a.lo k`（`lexLe [3, 2] [3]`）は `false` となり一致するものの、**`key = [3]` に対して `hi = [3, 2]`（例：`lo = [3], hi = [3, 2]`）の範囲で `key = [3, 2, 1]` を引いた場合や、`a.lo = [3]` で `k = [3, 2]`、`a.hi = [3]`（単一条の第3条）に対して `k = [3, 2]` を引いた場合**を考えます。
  単一条「第3条」（`lo = [3], hi = [3]`）に対して「第3条の2」（`k = [3, 2]`）を検索すると、`lexLe [3] [3, 2]` は `true`、`lexLe [3, 2] [3]` は `false` です。では、**単一の枝番号条「第3条の2」（`lo = [3, 2], hi = [3, 2]`）が存在するときに「第3条」（`k = [3]`）を検索**するとどうなるでしょうか。
  `lexLe [3, 2] [3]` は `false` ですが、もし木の中に「第3条から第3条の2まで」（`lo = [3], hi = [3, 2]`）があり、削除された「第3条」（`k = [3]`）の前の「第2条の2」等を検索する場合や、逆に **`k = []`（`parseKey` が失敗した際のデフォルト値 `art := []`）** が渡された場合、`lexLe a.lo []` は `false` ですが、`a.lo = []` の場合は常に `true` になります。
  さらに深刻なのは、**「第3条の2から第4条まで」（`lo = [3, 2], hi = [4]`）という範囲ノードに対し、「第4条の2」（`k = [4, 2]`）ではなく、もし `hi` が `[4, 2]` で `k = [4]` の場合**です。
  Python では `(3, 2) <= (4,) <= (4, 2)` は `True` です。Lean でも `lexLe [3, 2] [4]` は `true`、`lexLe [4] [4, 2]` は第1行目の `| [], _ => true` により `true` となります。
  しかし、**`lo = [3]`, `hi = [5]` の範囲の途中に枝番号があり、キーのリスト長が異なるケースで、もし `lo` や `hi` に `(0,)`（`num_attr` のフォールバック値）や空リストが混入した場合**、Python と Lean で順序判定が食い違います。

---

### 2. [Critical] 項番号を省略した号参照（複数項にまたがる場合）における Python と Lean の解決結果の不一致
* **対象ファイル・関数**: `py/extract.py` (`resolve_in_tree`) vs `lean/JpLaw/Basic.lean` (`resolve`)
* **該当コード**:
  `py/extract.py`:
  ```python
    else:
        if not art.children:
            return "missing_paragraph"
        p = art.children[0]
        if len(art.children) > 1 and not find_child(p.children, item_no):
            return "ok_ambiguous" if any(find_child(pp.children, item_no) for pp in art.children) else "missing_item"
    if item_no is not None:
        it = find_child(p.children, item_no)
        if it is None:
            return "missing_item"
        if it.deleted:
            return "deleted_item"
    return "ok"
  ```
  `lean/JpLaw/Basic.lean`:
  ```lean
    | none, some ik =>
      match a.paras with
      | [] => .missingPara
      | p :: rest =>
        match findItem p.items ik with
        | some i => if i.del then .deletedItem else .ok
        | none =>
          if rest.isEmpty then .missingItem
          else if rest.any (fun pp => (findItem pp.items ik).isSome) then .ambiguous
          else .missingItem
  ```
* **引き金となる具体例**:
  2つ以上の項を持つ条（例：第1項と第2項がある第5条）に対し、項番号を省略して「第五条第三号」（`key = ((5,), None, (3,))`）と参照したとき、第1項には第3号が無く、第2項に第3号が存在する場合（かつ第2項の第3号が削除済み、または未削除の場合）。
* **期待される動作 vs 実際の動作**:
  1. **Python のバグ（`ok_ambiguous` がデッドコード化している）**:
     Python の `resolve_in_tree` では、`else:` ブロックの中で `any(find_child(pp.children, item_no) for pp in art.children)` が真のとき `return "ok_ambiguous"` を返します。そのため、`REPORT.md` 8章にある「項を省いて号だけを指す参照が複数の項にまたがる場合も、解決済みとした」の通り、Python は第2項の該当号が**たとえ削除済み（`deleted == True`）であっても** `find_child` がノードを返すため無条件に `"ok_ambiguous"` と判定してしまいます（`if it.deleted:` のチェックに到達しません）。
  2. **Lean も削除済み号を `.ambiguous`（解決済み）と証明してしまう**:
     Lean 側でも `rest.any (fun pp => (findItem pp.items ik).isSome)` は、見つかった `Item` の `del` フラグを一切チェックしていません。そのため、第2項の第3号が「第三号　削除」（`del = true`）であり、かつ第2項全体が削除済み（`pp.del = true`）であっても、Lean は `.ambiguous` を返し、`St.resolved` が `true` になるため、**削除済みの項・号への壊れた参照を Lean が「実在する正しい参照（`refs_ok`）」として定理証明してしまいます**。

---

### 3. [Major] 先行条項なしの定理（`noante`）における Lean の証明命題の欠陥（条番号と木インデックスの混同およびフォールバック値による自明な成立）
* **対象ファイル・関数**: `py/gen_lean.py` (`main`) および `lean/JpLaw/Basic.lean` (`artIndex`, `paraIndex`)
* **該当コード**:
  `py/gen_lean.py`:
  ```python
  ak = "[" + ",".join(art.split("_")) + "]"
  n = len(index["noante"])
  thm = f"noante_{lid}_{n}"
  tgt = r["target"]
  if tgt.endswith("-paragraph") and tgt.startswith("prev"):
      need = int(tgt.split("-")[1])
      stmt = f"((paraIndex T_{lid} {ak} {r['loc']['para']}).getD 1000) < {need}"
  elif tgt.endswith("-article") and tgt.startswith("prev"):
      need = int(tgt.split("-")[1])
      stmt = f"((artIndex T_{lid} {ak}).getD 1000) < {need}"
  elif tgt == "next-article":
      stmt = f"(artIndex T_{lid} {ak}).getD 0 + 1 = T_{lid}.length"
  elif tgt == "next-paragraph":
      stmt = f"((findArt T_{lid} {ak}).map (fun a => a.paras.length)).getD 0 = (paraIndex T_{lid} {ak} {r['loc']['para']}).getD 1000 + 1"
  ```
* **引き金となる具体例**:
  1. 法令内に同じ条番号を持つ Article が重複して存在する場合（STRUCT で検出されている `duplicate_article` や `duplicate_paragraph`）、第2の方の条・項の末尾にある「次条」「次項」、または先頭にある「前条」「前項」。
  2. `next-article` において、もし `artIndex` が `none` になった場合で `T_{lid}.length == 1` の法令。
  3. 「前号」「次号」（`prev-1-item`, `next-item`）の `no_antecedent`。
* **期待される動作 vs 実際の動作**:
  * Python の `relative_base` は XML の出現順インデックス `u.art_idx` と `u.pi` を使って `no_antecedent` を判定しています。しかし Lean の `artIndex` / `paraIndex` は `findIdx?` で**最初に見つかった条番号・項番号**のインデックスを返します。重複条番号がある場合、異なる条のインデックスで検査してしまいます。
  * さらに、「前号」「次号」の先行・後続なし（`prev-N-item`, `next-item`）は、`if ... elif ... else: continue` の `else` に落ちて**無言で捨てられており、Lean の定理が生成されません**。`REPORT.md` 1章・4章では R-REL（母集団29件）のうち先行条項なしの証明を 18 定理としていますが、号レベルの `no_antecedent` は Lean で検証されていません。

---

### 4. [Major] `ok_alt`（代替候補による救済）における `suppl`（附則フラグ）の不整合による誤解決・証明漏れ
* **対象ファイル・関数**: `py/extract.py` (`extract_unit`), `py/resolve.py` (`main`), `py/lint.py` (`lint`), `py/gen_lean.py` (`main`)
* **該当コード**:
  `py/extract.py`:
  ```python
  if item_key is not None and not g["para"] and not g["art"]:
      for src in (recent["para"],):
          if src is not None and src["full"] is not None and src is not entry:
              sc = src["ctx"]
              alts.append(["internal" if sc[0] == "internal" else sc[1], key_str((src["full"][0], src["full"][1], item_key))])
      alts.append(["internal", key_str((u.a.lo, u.pnum, item_key))])
  ```
  `py/resolve.py`:
  ```python
  for r in d["refs"]:
      if r["status"] in BAD and r.get("alts"):
          for law, k in r["alts"]:
              st = resolve_alt(lid, law, k, r.get("suppl", False))
  ```
  `py/lint.py`:
  ```python
  if st in BAD and r.get("alts"):
      for law, k in r["alts"]:
          law2 = res["law_id"] if law == "internal" else law
          t = own if law2 == res["law_id"] else (tree_of(law2) if law2 and not law2.startswith("LN:") else None)
          if t and E.resolve_in_tree(t, parse_key(k)) in ("ok", "ok_ambiguous"):
              st = "ok_alt"
              break
  ```
* **引き金となる具体例**:
  1. 本則（例：第10条第1項）の中で、「附則第二条第一項又は第三号」のように附則への参照の後に号のみの参照が続き、主解釈では `suppl=True`（附則第2条第1項第3号）として継承されたが附則には第3号がなく、実際には本則の自条自項（第10条第1項第3号）を指しているケース。
  2. 逆に、`lint.py` で附則参照（`r.get("suppl") == True`）を代替解決するケース。
* **期待される動作 vs 実際の動作**:
  * `extract.py` は `alts.append(["internal", key_str((u.a.lo, u.pnum, item_key))])` として「本則の現在の条・項」を代替候補に入れますが、`alts` にはそれが本則（`suppl=False`）であるという情報が含まれません。そのため、`resolve.py` と `gen_lean.py` は元の参照 `r` の `r.get("suppl", False)`（＝`True`）をそのまま使って**附則の木（`strees` / `S_<law>`）に対して本則の条番号 `u.a.lo` を検索**してしまいます。
  * さらに、`resolve.py` では `resolve_alt(lid, law, k, r.get("suppl", False))` として `suppl` を渡しているのに対し、`lint.py` では `tree_of(law2)` の第2引数 `suppl` を省略（デフォルト `False`）しており、`law2 == res["law_id"]` のときも無条件に本則の木 `own` を使っています。つまり **`resolve.py`（および Lean 定理）と `lint.py` で `ok_alt` の解決先ツリーが食い違っています**。

---

### 5. [Major] 「前二条」「前各項」「前各号」「次号」で参照先の削除チェックが完全にスキップされる（偽陰性）
* **対象ファイル・関数**: `py/extract.py` (`relative_base`)
* **該当コード**:
  ```python
  need = kanji_num(reln) if reln else 1
  if u.art_idx < need:
      return {"status": "no_antecedent", "target": f"prev-{need}-article"}, None
  if need > 1 or rel == "前各条":
      return {"status": "ok", "target": f"prev-{need}-article"}, None
  ```
  （項についても同様：`if need > 1 or rel == "前各項": return {"status": "ok", ...}`）
  （号について）：
  ```python
  if rel == "次号":
      if u.item_idx + 1 >= len(p.children):
          return {"status": "no_antecedent", "target": "next-item"}, None
      return {"status": "ok", "target": "next-item"}, None
  ```
* **引き金となる具体例**:
  * 第1号の本文に「次号に掲げる者」とあり、第2号が「二　削除」となっている条文。
  * 第3条が「第三条　削除」となっている状態で、第4条に「前二条の規定により」と書かれている条文。
  * 第1項から第3項まである条で、第1項と第2項がいずれも「削除」なのに第3項で「前各項の規定は」と参照している条文。
* **期待される動作 vs 実際の動作**:
  * 「次条」「前条」「前項」「前号」では参照先ノード `t.deleted` を調べて `"deleted_article"` / `"deleted_paragraph"` / `"deleted_item"` を返していますが、**「次号」では `p.children[u.item_idx + 1].deleted` のチェックが完全に抜けており、次号が「削除」でも無条件に `"ok"` になります**。
  * また、「次項」でも `t = a.children[u.pi + 1]` を取得しながら `t.deleted` をチェックせず無条件に `{"status": "ok", ...}` を返しています（219行目）。
  * 「前二条」「前三項」「前各条」「前各項」「前各号」でも、対象範囲内の条・項・号が削除されているか（極端な場合、対象が**すべて削除**されているか）を一切検査せず、数さえ足りていればハードコードで `"ok"` を返しています。

---

### 6. [Major] 「から〜まで」の範囲参照において端点しか検査しておらず、中間の全削除や逆転を見逃す
* **対象ファイル・関数**: `py/extract.py` (`CONNECTOR_RE`, `extract_unit`)
* **該当コード**:
  ```python
  CONNECTOR_RE = re.compile(r"^(?:及び|又は|並びに|若しくは|並ニ|又ハ|若ハ|若クハ|及ビ|及|並|又|ヨリ|迄|ニ|、|・|から|まで|ないし|乃至|...")
  ```
  および `extract_unit` 内の `inherit` 処理（332〜342行目）。
* **引き金となる具体例**:
  `REPORT.md` 5章（strong の1件目）で言及されている「特定周波数変更対策業務及び特定周波数終了対策業務に関する規則 第3条第1号」の「第五号から第十号まで」のような範囲参照において、たとえば「第五号から第八号まで」と書かれており、第5号と第8号は実在するが間の第6号・第7号が「削除」または欠番になっている場合、あるいは「第八号から第五号まで」のように範囲が逆転している場合。
* **期待される動作 vs 実際の動作**:
  `CONNECTOR_RE` は「から」「まで」「ないし」を単なる接続詞（「及び」「又は」と同じ）として扱っています。そのため、「第A条から第B条まで」は「第A条」という単一参照と「第B条」という単一参照の2つに分解されるだけで、範囲として展開されません。
  結果として、両端の A と B さえ実在すれば、間にある条項がすべて削除されていても、あるいは `A > B` という不正な範囲であっても、Python でも Lean でも `"ok"` として証明されてしまいます。

---

### 7. [Major] 複数条・複数号がまとめられた削除ノード（`lo < hi`）に対する相対参照のインデックスずれ
* **対象ファイル・関数**: `py/extract.py` (`build_articles`, `relative_base`)
* **該当コード**:
  ```python
  def build_articles(provision_el):
      arts = []
      for art in provision_el.iter("Article"):
          lo, hi = parse_num_range(art.get("Num", "0"))
          n = Node(lo, hi, "article", text_of(art.find("ArticleTitle")))
  ```
  ```python
  need = kanji_num(reln) if reln else 1
  if u.art_idx < need:
      return {"status": "no_antecedent", "target": f"prev-{need}-article"}, None
  ```
* **引き金となる具体例**:
  e-Gov XML で「第二条及び第三条　削除」が1つの `<Article Num="2:3">` 要素（`lo=(2,)`, `hi=(3,)`）として表現されている法令において、第4条（`u.art_idx == 2`：第1条が idx 0、第2〜3条が idx 1、第4条が idx 2）に「前三条」と書かれている場合、または第3条（もし第1〜2条が `<Article Num="1:2">` で統合されていれば `u.art_idx == 1`）に「前二条」と書かれている場合。
* **期待される動作 vs 実際の動作**:
  `REPORT.md` 1章の注1にある通り、「第X条から第Y条まで削除」は木の上で1つの `Node`（1要素）になっています。
  しかし `relative_base` は条番号の差ではなく `arts` リスト上の要素インデックス `u.art_idx` と `need` を直接比較（`u.art_idx < need`）しています。そのため、第1条と第2条が `<Article Num="1:2">第一条及び第二条　削除</Article>` として1ノードにまとめられていると、第3条の `u.art_idx` は `1` になり、第3条にある「前二条」が `u.art_idx < 2`（`1 < 2`）と判定されて、**実際には第1条・第2条があるにもかかわらず `"no_antecedent"`（先行条項なし）と誤判定されます**。さらに Lean の `artIndex` もリストの長さを数えるため、この誤判定がそのまま Lean の定理として「証明」されてしまいます。

---

### 8. [Major] 漢数字パーサ `kanji_num` の位取りバグによる条・号番号の誤変換
* **対象ファイル・関数**: `py/extract.py` (`kanji_num`)
* **該当コード**:
  ```python
  KDIG = {"〇": 0, "一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6, "七": 7, "八": 8, "九": 9}
  KUNIT = {"十": 10, "百": 100, "千": 1000}

  def kanji_num(s):
      total, cur = 0, 0
      for ch in s:
          if ch in KDIG:
              cur = cur * 10 + KDIG[ch]
          elif ch in KUNIT:
              total += (cur or 1) * KUNIT[ch]
              cur = 0
      return total + cur
  ```
* **引き金となる具体例**:
  法令番号や条番号に「百十」（110）や「千百」（1100）ではなく、単位が連続する表現や、戦前・明治期の法令や告示番号等で「二十百」のような変則表記、あるいは「第百〇五条」ではなく `K` にマッチする「十百」等が入った場合。より具体的には、`text_flags` の `missing_dai` 検出対象のような誤記条文で「第二十百三条」（正しくは二百十三条など）と書かれていた場合。
* **期待される動作 vs 実際の動作**:
  `kanji_num` は `ch in KUNIT` のとき `total += (cur or 1) * KUNIT[ch]` としているため、直前に数字がない単位文字をすべて「1×単位」として加算します。これは「百十」＝ 100 + 10 = 110 では正しく動きますが、もし条文中に誤記で「第十十条」や「第百百条」とあった場合、`10 + 10 = 20`（第20条）、`100 + 100 = 200`（第200条）という実在する条番号に変換してしまい、本来検出すべき条番号の字句誤りを実在する第20条・第200条への正常な参照（`"ok"`）として処理してしまいます。

---

### 9. [Major] 略称抽出 `law_abbrevs` における引用符ストリップの未実装（`strip_quotes_light` が恒等関数）
* **対象ファイル・関数**: `py/extract.py` (`process_law`, `strip_quotes_light`, `law_abbrevs`)
* **該当コード**:
  ```python
  body_text = strip_quotes_light(text_of(root.find("LawBody")))
  abbrev = law_abbrevs(body_text, title, law_id, titles, lawnums)
  ...
  def strip_quotes_light(s):
      return s
  ```
* **引き金となる具体例**:
  ある法令の本則または附則（改正規定や読替規定）の中に、「……『○○法（平成△年法律第×号。以下「法」という。）』とあるのは……」のように、他法令の条文を引用したり読み替えたりする「」内のテキストに「以下「法」という。」が含まれており、かつその法令自体の冒頭では別の法律を「以下「法」という。」と定義するより先に（あるいは定義せずに）この引用が現れる場合。
* **期待される動作 vs 実際の動作**:
  `strip_quotes_light(s)` が何もせず `s` をそのまま返しており、さらに `root.find("LawBody")` の全文（改正附則や読替規定のかぎ括弧内も含む）に対して `law_abbrevs` を実行し、`ab.setdefault(m.group(2), ...)` で**最初に見つかったもの**を固定しています。
  そのため、本則第1条では略称「法」を定義していない（施行令なので本来は親法が「法」になるべき）のに、後ろの条文の読替規定のかぎ括弧内や附則の経過措置にある「（……以下「法」という。）」が先にマッチし、`ab.setdefault("法", ...)` によって法令全体の「法」の参照先が誤った他法令に乗っ取られます。`REPORT.md` 4章で R-INT / R-EXT の誤検出の最大原因として「参照先法令の取り違え」が挙げられていますが、この `strip_quotes_light` の実装漏れがその直接的な一因になっています。

---

### 10. [Major] `origin.py`（発生時点の追跡）における二分探索の単調性仮定の破綻と、文字空白・ルビ処理の不一致
* **対象ファイル・関数**: `py/origin.py` (`source_has`, `first_true`, `trace`)
* **該当コード**:
  ```python
  def source_has(rid, art_key, raw):
      for a, el in main_arts(revision_root(rid)):
          if E.key_str((a.lo, None, None)).split("/")[0] == art_key:
              return raw in E.strip_quotes(E.text_of(el))
      return False

  def first_true(revs, pred):
      lo, hi = 0, len(revs)
      while lo < hi:
          mid = (lo + hi) // 2
          if pred(revs[mid]):
              hi = mid
          else:
              lo = mid + 1
      return lo
  ```
* **引き金となる具体例**:
  1. `source_has` のテキスト不一致：`extract.py` では `u.raw` は `sentences_text(p)`（`ParagraphSentence` 等のみを結合し、`<Column>` 間には全角空白 `"　"` を挿入したもの）から作られ、`u.text = strip_quotes(u.raw)` の部分文字列が `r["raw"]` になります。一方、`origin.py` の `source_has` は `E.strip_quotes(E.text_of(el))` を使っており、`text_of` は `re.sub(r"\s+", "", ...)` で**全角空白を含むすべての空白を削除**し、かつ `<ItemTitle>` 等のタグ文字列もすべて連結します。
     もし `r["raw"]` が `<Column>` をまたぐ文字列や、`strip_quotes` のかぎ括弧の深さが条全体（`el`）と項単位（`u.raw`）でズレる場合（閉じ括弧欠落がある条など）、最新リビジョン `srevs[-1]` でも `s_has(srevs[-1])` が `False` となり `"source_text_not_found"` になります。
  2. 二分探索 `first_true` の非単調性：条番号の繰り上げ・繰り下げ改正により、ある条が一度削除・移動された後に別の改正で再び同番号の条が追加された場合や、参照側で一度該当条文が別条に繰り下がり、後の改正で元の条番号に戻った場合、`t_bad` や `s_has` はリビジョン列に対して単調（`False, ..., False, True, ..., True`）になりません。にもかかわらず `first_true` で二分探索しているため、誤った改正リビジョンを `broken_by` / `written_by` として特定する可能性があります。

---

### 11. [Minor] `REPORT.md` の記載と `gen_lean.py` / `future.py` の実装の不一致（附則から本則への参照 `suppl_to_main` の扱い）
* **対象ファイル・関数**: `py/gen_lean.py` (`TREE_KINDS`, `main`), `py/lint.py` (`lint`), `REPORT.md` (1章 注3, 4章)
* **該当コード**:
  `py/gen_lean.py`:
  ```python
  TREE_KINDS = {"internal": "main", "suppl_to_main": "main", "external": "main", "suppl_internal": "suppl", "suppl_local": "suppl-self"}
  ...
  if kind == "suppl_local":
      continue
  ```
  `py/lint.py`:
  ```python
  if st in BAD and r["kind"] in ("internal", "external", "suppl_internal"):
      tl = r["law"] if r["kind"] == "external" else res["law_id"]
      issues.append({"type": "not_yet_in_force" if st.startswith("missing_") and resolves_in_future(tl, r["target"]) else st, "ref": r})
  ```
* **引き金となる具体例**:
  原始附則から本則の条を指す参照（`kind == "suppl_to_main"`）が壊れている場合。
* **期待される動作 vs 実際の動作**:
  * `REPORT.md` 1章の注3には「前項・前条などの相対参照 227,401 件と附則内の自己参照 3,890 件は Python 側で解決しただけで、Lean の証明には入っていない」と書かれています（これは `suppl_local` のみを除外し、`suppl_to_main` は Lean の証明に入れていることと整合します）。
  * しかし、`py/lint.py` の52行目では、`st in BAD` のエラー出力対象を `r["kind"] in ("internal", "external", "suppl_internal")` に限定しており、**`suppl_to_main` と `suppl_local`（すなわち `REPORT.md` 4章の R-SUP クラス：原始附則からの参照 690件）がリンター `lint.py` では完全に無視され、1件も報告されない実装になっています**。

---

### 12. [Minor] 重複語検出（`textchecks.py`）における除外正規表現 `REPEAT_OK` の過剰マッチによる見逃し
* **対象ファイル・関数**: `py/textchecks.py` (`REPEAT_RE`, `REPEAT_OK`, `check`)
* **該当コード**:
  ```python
  REPEAT_RE = re.compile(r"((?<![もかたこそあどがでの])のの|をを|にに|がが|でで|へへ|、、|。。|，，|ととと|ももも|及び及び|又は又は|並びに並びに|若しくは若しくは|するする|ないない|規定規定|場合場合|第第)")
  REPEAT_OK = re.compile(r"(内でできる|でできる限り|負ののれん|ゆでがに|ででき|がが|ののしる|にに対|のの字|ないない尽|もものふ|ももの節)")
  ...
  for m in REPEAT_RE.finditer(txt):
      win = txt[max(0, m.start() - 25):m.end() + 25]
      if REPEAT_OK.search(win):
          continue
  ```
* **引き金となる具体例**:
  1. 条文中に誤記で「〜がが〜」という助詞「が」の重複がある場合。
  2. 条文中に「〜内でできる〜」や「〜にに対し〜」という正常な表現があり、その前後25文字以内に「をを」や「第第」などの本物の重複誤記がある場合。
* **期待される動作 vs 実際の動作**:
  1. `REPEAT_RE` に `がが` を入れておきながら、`REPEAT_OK` にも無条件の `がが` が入っているため、**「がが」という重複誤記は 100% 除外され絶対に検出されません**。
  2. `REPEAT_OK` をマッチ箇所 `m.group(0)` の周辺ではなく前後25文字のウィンドウ `win` 全体に対して `search` しているため、25文字以内に「ででき」（例：「〜でできるものとする。」）や「にに対」（例：「〜にに対し、」）が1つでもあると、同じ文にある無関係な「をを」や「第第」まで巻き添えで無視（偽陰性）されます。