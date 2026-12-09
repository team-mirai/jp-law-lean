import JpLaw.Basic

/-!
# 法令系統ごとの検証カーネル (試行版)

全法令版 (`JpLaw.Check.*`) との違い:

* 参照は、参照先の区分を「位置」(条・項・号のリスト上の添字) で指し、その位置の 1 件だけを照合する。
  木の全体を探索しないので、コンパイラでの評価 (全法令版で使った native 版の decide) に頼らず、すべて `decide +kernel` (カーネルの評価) で検査できる。
  `holdsAt_sound` が、照合に通れば番号どおりの区分が木の中に削除されずにあることを保証する。
* 参照の文字列 (「第二十三条第二項」など) を Lean の中で番号に読み、抽出した番号と食い違わないことも確かめる。
* 誤りは `Fault` 型の値で、種類ごとの証拠を持つ。`Fault.check` が証拠を確かめる。
* 条文の文言 (`TextUnit`) を Lean の値として持ち、引用・括弧・期限・廃止名の証拠はこの文言に対して確かめる。
* 規範 (`Norm`) は原文の引用を持ち、引用が一字一句一致することと、文言のある区分がすべて扱われていることを定理にする。
-/

namespace JpLaw.Pilot
open JpLaw

/-! ## 番号と位置 -/

def covers (lo hi k : List Nat) : Bool := lexLe lo k && lexLe k hi

/-- 木の中の位置。条・項・号のリスト上の添字 -/
structure Pos where
  art : Nat
  para : Option Nat := none
  item : Option Nat := none
  deriving DecidableEq, Repr

def itemAt (p : Para) (ii : Nat) (ik : List Nat) : Bool :=
  match p.items[ii]? with
  | none => false
  | some i => covers i.lo i.hi ik && !i.del

def paraNumOk (p : Para) : Option Nat → Bool
  | none => true
  | some pn => decide (p.lo ≤ pn) && decide (pn ≤ p.hi)

def paraAt (a : Art) (pos : Pos) (k : Key) : Bool :=
  match pos.para with
  | none => k.para.isNone && k.item.isNone && pos.item.isNone
  | some pi =>
    match a.paras[pi]? with
    | none => false
    | some p =>
      (k.para.isSome || k.item.isSome) && !p.del && paraNumOk p k.para &&
      (match k.item, pos.item with
       | none, none => true
       | some ik, some ii => itemAt p ii ik
       | _, _ => false)

/-- 位置 `pos` の区分が、番号 `k` を含む現存の区分であること -/
def holdsAt (t : Tree) (pos : Pos) (k : Key) : Bool :=
  match t[pos.art]? with
  | none => false
  | some a => covers a.lo a.hi k.art && !a.del && paraAt a pos k

/-- 参照の意味: 番号 `k` の条 (と項・号) が、削除されずに木の中にある -/
def Present (t : Tree) (k : Key) : Prop :=
  ∃ a ∈ t, covers a.lo a.hi k.art = true ∧ a.del = false ∧
    (k.para = none → k.item = none → True) ∧
    (∀ pn, k.para = some pn →
      ∃ p ∈ a.paras, p.lo ≤ pn ∧ pn ≤ p.hi ∧ p.del = false ∧
        ∀ ik, k.item = some ik → ∃ i ∈ p.items, covers i.lo i.hi ik = true ∧ i.del = false) ∧
    (k.para = none → ∀ ik, k.item = some ik →
      ∃ p ∈ a.paras, p.del = false ∧ ∃ i ∈ p.items, covers i.lo i.hi ik = true ∧ i.del = false)

theorem itemAt_sound {p : Para} {ii : Nat} {ik : List Nat} (h : itemAt p ii ik = true) :
    ∃ i ∈ p.items, covers i.lo i.hi ik = true ∧ i.del = false := by
  unfold itemAt at h
  split at h
  · simp at h
  · rename_i i hi
    simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at h
    exact ⟨i, List.mem_of_getElem? hi, h.1, h.2⟩

/-- 健全性: 位置での照合に通れば、番号どおりの区分が削除されずに木の中にある -/
theorem holdsAt_sound {t : Tree} {pos : Pos} {k : Key} (h : holdsAt t pos k = true) : Present t k := by
  unfold holdsAt at h
  split at h
  · simp at h
  · rename_i a ha
    simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at h
    obtain ⟨⟨hc, hd⟩, hp⟩ := h
    refine ⟨a, List.mem_of_getElem? ha, hc, hd, fun _ _ => trivial, ?_, ?_⟩
    · intro pn hpn
      unfold paraAt at hp
      split at hp
      · simp [hpn] at hp
      · split at hp
        · simp at hp
        · rename_i pi _ p hpi
          simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at hp
          obtain ⟨⟨⟨_, hpd⟩, hnum⟩, hit⟩ := hp
          simp only [paraNumOk, hpn, Bool.and_eq_true, decide_eq_true_eq] at hnum
          refine ⟨p, List.mem_of_getElem? hpi, hnum.1, hnum.2, hpd, ?_⟩
          intro ik hik
          rw [hik] at hit
          cases hq : pos.item with
          | none => simp [hq] at hit
          | some ii => simp only [hq] at hit; exact itemAt_sound hit
    · intro hpn ik hik
      unfold paraAt at hp
      split at hp
      · simp [hik] at hp
      · split at hp
        · simp at hp
        · rename_i pi _ p hpi
          simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at hp
          obtain ⟨⟨⟨_, hpd⟩, _⟩, hit⟩ := hp
          refine ⟨p, List.mem_of_getElem? hpi, hpd, ?_⟩
          rw [hik] at hit
          cases hq : pos.item with
          | none => simp [hq] at hit
          | some ii => simp only [hq] at hit; exact itemAt_sound hit

/-- 健全性: `resolve` が「条が無い」を返すなら、番号を含む条は木のどこにも無い -/
theorem resolve_missingArticle {t : Tree} {k : Key} (h : resolve t k = .missingArticle) :
    findArt t k.art = none := by
  cases hf : findArt t k.art with
  | none => rfl
  | some a =>
    simp only [resolve, hf] at h
    repeat' (first | split at h | simp_all [itemSt])

theorem missingArticle_sound {t : Tree} {k : Key} (h : resolve t k = .missingArticle) :
    ∀ a ∈ t, covers a.lo a.hi k.art = false := by
  intro a ha
  have := List.find?_eq_none.mp (resolve_missingArticle h) a ha
  simpa [covers] using this

/-! ## 参照の文字列を番号に読む -/

def kdig : Char → Option Nat
  | '〇' => some 0 | '一' => some 1 | '二' => some 2 | '三' => some 3 | '四' => some 4
  | '五' => some 5 | '六' => some 6 | '七' => some 7 | '八' => some 8 | '九' => some 9
  | _ => none

def kunit : Char → Option Nat
  | '十' => some 10 | '百' => some 100 | '千' => some 1000
  | _ => none

def isKanjiNum (c : Char) : Bool := (kdig c).isSome || (kunit c).isSome

/-- 漢数字の列を数にする (「二十三」→ 23、「百五」→ 105) -/
def kanjiVal : List Char → Nat → Nat → Nat
  | [], tot, cur => tot + cur
  | c :: cs, tot, cur =>
    match kdig c with
    | some d => kanjiVal cs tot (cur * 10 + d)
    | none =>
      match kunit c with
      | some u => kanjiVal cs (tot + (if cur == 0 then 1 else cur) * u) 0
      | none => kanjiVal cs tot cur

/-- 読んだ番号。文字列に書かれていない部分は `none` -/
structure Parsed where
  art : Option (List Nat) := none
  para : Option Nat := none
  item : Option (List Nat) := none
  deriving DecidableEq, Repr

/-- 「の二」「の三」と続く枝番号を読む。`fuel` は文字数で足りる (構造的な再帰にしてカーネルで評価できるようにする) -/
def branches : Nat → List Char → List Nat × List Char
  | 0, cs => ([], cs)
  | fuel + 1, 'の' :: cs =>
    let ds := cs.takeWhile isKanjiNum
    if ds.isEmpty then ([], 'の' :: cs) else
    let (bs, rest) := branches fuel (cs.dropWhile isKanjiNum)
    (kanjiVal ds 0 0 :: bs, rest)
  | _ + 1, cs => ([], cs)

/-- 「第〇〇条」「第〇項」「第〇号」を左から読む。条・項・号の外の文字は読み飛ばす -/
def parseGo : Nat → List Char → Parsed → Parsed
  | 0, _, p => p
  | _ + 1, [], p => p
  | fuel + 1, '第' :: cs, p =>
    let ds := cs.takeWhile isKanjiNum
    let rest := cs.dropWhile isKanjiNum
    let n := kanjiVal ds 0 0
    if ds.isEmpty then parseGo fuel cs p else
    match rest with
    | '条' :: r =>
      let (bs, r') := branches r.length r
      parseGo fuel r' { p with art := some (n :: bs) }
    | '項' :: r => parseGo fuel r { p with para := some n }
    | '号' :: r =>
      let (bs, r') := branches r.length r
      parseGo fuel r' { p with item := some (n :: bs) }
    | _ => parseGo fuel rest p
  | fuel + 1, _ :: cs, p => parseGo fuel cs p

def parseRef (s : List Char) : Parsed := parseGo (s.length + 1) s {}

/-- 文字列に書かれている部分が、抽出した番号と一致する -/
def agrees (p : Parsed) (k : Key) : Bool :=
  p.art.all (· == k.art) && p.para.all (some · == k.para) && p.item.all (some · == k.item)

/-! ## 条文の文言 -/

/-- 文言の区分 (項・号・細分・別表)。`id` は「法令ID|範囲|条|項|号|細分」。
本文は文字のリストで持つ (`String` のままだとカーネルが UTF-8 の復号から評価することになり、遅すぎる) -/
structure TextUnit where
  id : String
  text : List Char
  deriving Repr

/-- 文字列 `s` の位置 `off` (文字単位) から `q` がそのまま現れる -/
def occursAt (s : List Char) (off : Nat) (q : List Char) : Bool :=
  !q.isEmpty && q.isPrefixOf (s.drop off)

def unitText (us : List TextUnit) (u : Nat) : List Char :=
  match us[u]? with
  | some x => x.text
  | none => []

/-! ## 参照 -/

/-- 参照 1 件: 区分 `u` の位置 `off` にある文字列 `raw` が、木 `t` の位置 `pos` にある番号 `k` を指す -/
structure Ref where
  u : Nat
  off : Nat
  raw : List Char
  t : Tree
  pos : Pos
  k : Key

/-- 参照の文字列 (`off` から `len` 字) の右端: 直後に番号の続き (漢数字、「の二」の枝番号、「第…」) が無い。
文字列を途中で切って別の番号として読ませることを防ぐ -/
def rawEnd (t : List Char) (off len : Nat) : Bool :=
  match t.drop (off + len) with
  | c :: d :: _ => !isKanjiNum c && !(c == 'の' && isKanjiNum d) && !(c == '第' && isKanjiNum d)
  | [c] => !isKanjiNum c
  | [] => true

/-- 参照の検査: 文字列が原文にあり、文字列から読める番号が `k` と食い違わず、参照先が現存する。
文字列の直後に番号の続きが無い (途中で切った文字列ではない) -/
def Ref.check (us : List TextUnit) (r : Ref) : Bool :=
  occursAt (unitText us r.u) r.off r.raw && agrees (parseRef r.raw) r.k && holdsAt r.t r.pos r.k &&
  rawEnd (unitText us r.u) r.off r.raw.length

/-- 文字列との照合を省いた参照 (前項・同条など、文字列から番号が読めないもの) -/
def Ref.checkTarget (r : Ref) : Bool := holdsAt r.t r.pos r.k

theorem Ref.check_sound {us : List TextUnit} {r : Ref} (h : r.check us = true) : Present r.t r.k := by
  simp only [Ref.check, Bool.and_eq_true] at h
  exact holdsAt_sound h.1.2

/-! ## 略称・題名を経由する他法令への参照 -/

/-- 参照先の法令: 法令番号 (「平成十一年法律第四十二号」)、題名、木 -/
structure LawTree where
  num : List Char
  title : List Char
  t : Tree

/-- `q` が `s` のどこかに現れる -/
def isInfix (q : List Char) : List Char → Bool
  | [] => q.isEmpty
  | c :: cs => q.isPrefixOf (c :: cs) || isInfix q cs

/-- `s` が `q` で終わる -/
def endsWith (s q : List Char) : Bool := q.reverse.isPrefixOf s.reverse

/-- 文字列の終わりでの「」の深さ -/
def quoteDepth : List Char → Nat → Nat
  | [], d => d
  | c :: cs, d => quoteDepth cs (if c == '「' then d + 1 else if c == '」' then d - 1 else d)

/-- 「」の外 (深さ `d` から始めて深さ 0 の位置) に、`names` のどれも現れない -/
def freeOf (names : List (List Char)) : List Char → Nat → Bool
  | [], _ => true
  | c :: cs, d =>
    (d != 0 || names.all (fun n => !n.isPrefixOf (c :: cs))) &&
      freeOf names cs (if c == '「' then d + 1 else if c == '」' then d - 1 else d)

/-- 区分の文 `t` の `a` から `b` の手前までに、「」の外で `names` のどれも現れない -/
def gapFree (names : List (List Char)) (t : List Char) (a b : Nat) : Bool :=
  freeOf names ((t.drop a).take (b - a)) (quoteDepth (t.take a) 0)

/-- 区分の文 `t` の `a` から `b` の手前までに、「」の外で条・項・号・附則・別表の字と句点が無い
(間に別の参照が無く、文が切れていない) -/
def levelFree (t : List Char) (a b : Nat) : Bool := gapFree [['条'], ['項'], ['号'], ['附', '則'], ['別', '表'], ['。']] t a b

/-- 並べる語の字 (「、」「及び」「並びに」「又は」「若しくは」「から」「まで」) -/
def joinChar (c : Char) : Bool :=
  c == '、' || c == '及' || c == 'び' || c == '並' || c == 'に' || c == '又' || c == 'は' || c == '若' ||
  c == 'し' || c == 'く' || c == 'か' || c == 'ら' || c == 'ま' || c == 'で'

/-- `a` から `b` の手前までが並べる語だけ (「第五条及び第六条」の「及び」) -/
def joinGap (t : List Char) (a b : Nat) : Bool := ((t.drop a).take (b - a)).all joinChar

/-- 「」の外の丸括弧が、始めの深さより外に閉じない (「…の改正規定を除く。）、第三十条」のように括弧書の外へ出ない) -/
def parenStay : List Char → Nat → Nat → Bool
  | [], _, _ => true
  | c :: cs, d, q =>
    if c == '「' then parenStay cs d (q + 1)
    else if c == '」' then parenStay cs d (q - 1)
    else if q > 0 then parenStay cs d q
    else if c == '（' then parenStay cs (d + 1) q
    else if c == '）' then d != 0 && parenStay cs (d - 1) q
    else parenStay cs d q

/-- 参照の文字列に使える字: 漢数字と「第」「条」「項」「号」「の」「同」 -/
def refChar (c : Char) : Bool :=
  isKanjiNum c || c == '第' || c == '条' || c == '項' || c == '号' || c == 'の' || c == '同'

/-- 参照の文字列の形: 参照の字だけからなり、「第」か「同条」で始まり、条・項・号か枝番号 (「の二」) で終わる -/
def rawShape (raw : List Char) : Bool :=
  raw.all refChar && (raw.head? == some '第' || ['同', '条'].isPrefixOf raw) &&
  (let r := raw.reverse
   let ks := r.takeWhile isKanjiNum
   let rest := r.dropWhile isKanjiNum
   (ks.isEmpty && (rest.head? == some '条' || rest.head? == some '項' || rest.head? == some '号')) ||
     (!ks.isEmpty && rest.head? == some 'の'))


/-- 法令番号の形: 「号」で終わり、括弧・句点・読点を含まない -/
def numShape (num : List Char) : Bool :=
  endsWith num ['号'] && num.all (fun c => c != '（' && c != '）' && c != '「' && c != '」' && c != '。' && c != '、')

/-- 法令の中の略称の定義: 区分 `u` の位置 `off` の直前が「（」で、そこから
`num`「。以下」`mid`「「」`name`「」という」と書かれている
(例: 「（平成十一年法律第四十二号。以下この章において「行政機関情報公開法」という。）」)。
括弧書は直前の題名の法律の番号を示し、その法律を `name` と呼ぶと定める。`mid` は範囲の語 (空でもよい) で、括弧・「」・句点を含まない。
略称を使える区分は `lo` 以上 `hi` 未満 (定義のある章・節・条、または法令の本則全体。生成器が XML の構造から決める。信頼の前提) -/
structure Alias where
  u : Nat
  off : Nat
  num : List Char
  mid : List Char
  name : List Char
  lo : Nat
  hi : Nat

def Alias.text (a : Alias) : List Char :=
  a.num ++ ['。', '以', '下'] ++ a.mid ++ ['「'] ++ a.name ++ ['」', 'と', 'い', 'う']

def Alias.check (us : List TextUnit) (a : Alias) : Bool :=
  decide (1 ≤ a.off) && occursAt (unitText us a.u) (a.off - 1) ['（'] && occursAt (unitText us a.u) a.off a.text &&
    quoteDepth ((unitText us a.u).take a.off) 0 == 0 &&
    numShape a.num && !a.name.isEmpty && a.name.all (fun c => c != '」' && c != '「') &&
    a.mid.all (fun c => c != '（' && c != '）' && c != '「' && c != '」' && c != '。') &&
    decide (a.lo ≤ a.u) && decide (a.u < a.hi)

/-- 法令名をどう書いたか: 略称、題名 -/
inductive Via where
  | alias (a : Alias)
  | title

/-- 「同法」の類 -/
def sameWords : List (List Char) := [['同', '法'], ['同', '令'], ['同', '規', '則'], ['同', '省', '令'], ['同', '政', '令']]

/-- 「同法」の類 `w` が、法令番号 `num` の種類 (法律・政令・規則・省令) に合う -/
def sameKind (w num : List Char) : Bool :=
  if w == ['同', '法'] then isInfix ['法', '律', '第'] num
  else if w == ['同', '令'] then isInfix ['令', '第'] num
  else if w == ['同', '政', '令'] then isInfix ['政', '令', '第'] num
  else if w == ['同', '規', '則'] then isInfix ['規', '則', '第'] num
  else if w == ['同', '省', '令'] then isInfix ['省', '令', '第'] num
  else false

/-- 法令を示す語の直後に来てよい字 (「行政不服審査法第…」「…法律（平成…）」「…法、…」など)。
「施行令」「の一部を改正する法律」のように長い題名の一部であることを防ぐ -/
def nameFollow (c : Char) : Bool :=
  c == '第' || c == '（' || c == '、' || c == '及' || c == '並' || c == '又' || c == '若' ||
  c == 'に' || c == 'は' || c == 'を' || c == 'が' || c == 'と' || c == '。' || c == '）'

/-- 法令を示す語の直前に来てよい字 (区分の先頭も可)。漢字・片仮名や「る」などで終わる修飾 (「旧」「行政機関の保有する」) に続く、
長い題名の一部であることを防ぐ -/
def namePrecede (c : Char) : Bool :=
  c == '（' || c == '、' || c == '。' || c == '」' || c == '）' || c == 'に' || c == 'は' || c == 'を' ||
  c == 'が' || c == 'と' || c == 'び' || c == 'の' || c == '　' || c == '「'

/-- 法令を示す語と参照の文字列のつながり方 -/
inductive Link where
  /-- 法令を示す語の直後に参照の文字列がある (「行政機関情報公開法第五条」) -/
  | adjacent
  /-- 参照の直前に「同法」の類 `w` があり、`w` が参照先の法令の種類に合う -/
  | same (w : List Char)
  /-- 前の参照から続く (「同条第一号」「第二項」)。`chain` は、法令を示す語に続く条を書いた参照 (先頭) から、
  この参照の直前までの参照の文字列とその位置。先頭は法令を示す語の直後か「同法」の類の直後にあり、
  並びの間とこの参照までの間には、「」の外に条・項・号の字が無い (他の参照を飛ばしていない)。
  書かれていない上位の番号 (条、項) は、並びを順にたどって引き継いだものと一致しなければならない -/
  | carried (chain : List (Nat × List Char))

/-- 他法令への参照 1 件。同じ区分の手前 (`poff`、「」の外) に法令を示す語 `name` (略称か題名) があり、
その語が略称の定義か題名で法令 `law` に結び付く -/
structure LawRef where
  u : Nat
  off : Nat
  raw : List Char
  poff : Nat
  name : List Char
  law : LawTree
  via : Via
  link : Link
  pos : Pos
  k : Key

/-- 前の参照の番号 `acc` から、文字列 `s` の参照の番号を引き継ぐ: 書かれた最上位より上の番号を引き継ぐ。
「同条」は条を引き継ぐ -/
def inherit (acc : Key) (s : List Char) : Key :=
  let p := parseRef s
  match p.art with
  | some a => ⟨a, p.para, p.item⟩
  | none =>
    if ['同', '条'].isPrefixOf s then ⟨acc.art, p.para, p.item⟩
    else match p.para with
      | some _ => ⟨acc.art, p.para, p.item⟩
      | none => ⟨acc.art, acc.para, p.item⟩

/-- 参照の並びの位置と間の検査。条を書いた参照 (「第六条」) が続くときは、前の参照との間が並べる語だけ
(「行政不服審査法第五条及び第六条」は同じ法令、「…第五条に規定する…第六条」は別の文脈なので引き継がない)。
`fin` は並びの後の参照 (この参照) が条を書いているか -/
def chainOk (t : List Char) (fin : Bool) : Nat → List (Nat × List Char) → Nat → Bool
  | a, [], b => decide (a ≤ b) && levelFree t a b && (!fin || joinGap t a b)
  | a, (o, s) :: rest, b =>
    decide (a ≤ o) && levelFree t a o && occursAt t o s && rawShape s && rawEnd t o s.length &&
      quoteDepth (t.take o) 0 == 0 && ((parseRef s).art.isNone || joinGap t a o) && chainOk t fin (o + s.length) rest b

/-- 位置 `o` の直前に、法令番号 `num` の種類に合う「同法」の類がある -/
def sameBefore (t : List Char) (o : Nat) (num : List Char) : Bool :=
  sameWords.any (fun w => decide (w.length ≤ o) && occursAt t (o - w.length) w && sameKind w num)

def Link.check (l : Link) (t : List Char) (r : LawRef) : Bool :=
  let e := r.poff + r.name.length
  match l with
  | .adjacent => e == r.off && (parseRef r.raw).art.isSome && r.raw.head? == some '第'
  | .same w => sameWords.contains w && sameKind w r.law.num && decide (w.length ≤ r.off) &&
      occursAt t (r.off - w.length) w && decide (e ≤ r.off - w.length) &&
      (parseRef r.raw).art.isSome && r.raw.head? == some '第'
  | .carried chain =>
    match chain with
    | [] => false
    | (o, s) :: rest =>
      match (parseRef s).art with
      | none => false
      | some a =>
        (o == e || sameBefore t o r.law.num) && decide (e ≤ o) && s.head? == some '第' &&
          quoteDepth (t.take o) 0 == 0 &&
          occursAt t o s && rawShape s && rawEnd t o s.length &&
          chainOk t (parseRef r.raw).art.isSome (o + s.length) rest r.off &&
          parenStay ((t.drop e).take (r.off - e)) 0 0 &&
          (rest.map (·.2) ++ [r.raw]).foldl inherit ⟨a, (parseRef s).para, (parseRef s).item⟩ == r.k

/-- 法令を示す語の左の境界: `names` のうち `name` より長い語が、`name` を覆う位置に現れない
(「行政機関の保有する個人情報の保護に関する法律」の中の「個人情報の保護に関する法律」を防ぐ) -/
def leftEdge (names : List (List Char)) (t : List Char) (poff : Nat) (name : List Char) : Bool :=
  names.all (fun w => decide (w.length ≤ name.length) ||
    (List.range (w.length - name.length + 1)).all (fun i => decide (poff < i) || !occursAt t (poff - i) w))

/-- 他法令への参照の検査。`names` は参照のある法令で使われる法令名の一覧
(系統の文言に現れる 2 字以上の題名、その法令の略称、「この法律」の類、「施行令」「施行規則」)。生成器が作る一覧で、信頼の前提:
法令を示す語と参照の間に `names` のどれも無いこと、語が `names` のより長い語の一部でないことを確かめる -/
def LawRef.check (us : List TextUnit) (names : List (List Char)) (r : LawRef) : Bool :=
  let t := unitText us r.u
  occursAt t r.off r.raw && rawShape r.raw && agrees (parseRef r.raw) r.k && holdsAt r.law.t r.pos r.k &&
  rawEnd t r.off r.raw.length &&
  decide (r.poff + r.name.length ≤ r.off) && occursAt t r.poff r.name &&
  quoteDepth (t.take r.poff) 0 == 0 && quoteDepth (t.take r.off) 0 == 0 &&
  (match t.drop (r.poff + r.name.length) with
   | c :: _ => nameFollow c
   | [] => false) &&
  (r.poff == 0 || namePrecede ((t.drop (r.poff - 1)).headD ' ')) &&
  leftEdge names t r.poff r.name &&
  gapFree names t (r.poff + r.name.length) r.off &&
  r.link.check t r &&
  match r.via with
  | .alias a => a.check us && a.name == r.name && a.num == r.law.num &&
      (decide (a.u < r.u) || (a.u == r.u && decide (a.off + a.text.length ≤ r.poff))) &&
      decide (a.lo ≤ r.u) && decide (r.u < a.hi)
  | .title => r.name == r.law.title

/-- 健全性 (木の側): 検査に通れば、番号どおりの区分が参照先の法令の木に削除されずにある。
文字列との結び付き (略称・同法・境界・引き継ぎ) は `LawRef.check` そのものが述べ、この定理は木の側だけを取り出す -/
theorem LawRef.check_sound {us : List TextUnit} {names : List (List Char)} {r : LawRef}
    (h : r.check us names = true) : Present r.law.t r.k := by
  simp only [LawRef.check, Bool.and_eq_true] at h
  exact holdsAt_sound h.1.1.1.1.1.1.1.1.1.1.1.2

/-! ## 字句: 括弧の対応 -/

/-- 「」の中を除いて丸括弧の対応を確かめる。「」自体も対応していなければならない -/
def parenOk : List Char → Nat → Nat → Bool
  | [], d, q => d == 0 && q == 0
  | c :: cs, d, q =>
    if c == '「' then parenOk cs d (q + 1)
    else if c == '」' then (if q == 0 then false else parenOk cs d (q - 1))
    else if q > 0 then parenOk cs d q
    else if c == '（' then parenOk cs (d + 1) q
    else if c == '）' then (if d == 0 then false else parenOk cs (d - 1) q)
    else parenOk cs d q

def balanced (s : List Char) : Bool := parenOk s 0 0

/-! ## 定義 -/

/-- 区分の `id` (「法令ID|範囲|条|項|号|細分」) を `|` で区切ったもの -/
def fields (us : List TextUnit) (u : Nat) : List (List Char) :=
  match us[u]? with
  | some x => x.id.toList.splitOn '|'
  | none => []

def fieldAt (us : List TextUnit) (u i : Nat) : List Char := (fields us u).getD i []

/-- 番号 (枝番号を含む) を `id` の書き方にする ([3, 2] → 「3_2」) -/
def numStr (ns : List Nat) : List Char := ['_'].intercalate (ns.map (Nat.toDigits 10))

/-- 文の終わりの部分: 最後の句点より後 (句点が無ければ全体) -/
def sentTail (s : List Char) : List Char := (s.reverse.takeWhile (· != '。')).reverse

/-- 定義の形: 「X」とは / 以下「X」という (と総称する) / X（…をいう。以下同じ。） /
X（…に限る・を除く・を含む。以下同じ。） (既にある用語の縮小・拡張) /
X（…当該職員。以下同じ。） (その他の終わり方の括弧書) / 各号型の号「X　…」 /
「」の無い「第三条第二号の一般国道（…）とは、」(参照の「…号の」に続く用語か、文の始めの漢数字で始まらない用語) -/
inductive DefForm where
  | toha | ika | inline | limit | other | kakugo | bare
  deriving DecidableEq, Repr

/-- 定義 1 件: 区分 `u` の位置 `off` に用語 `term` が定義の形で書かれている。
inline・limit では、`e` は用語に続く括弧書の閉じ括弧の位置、`m` は括弧書の終わりの「をいう。」「に限る。」などの位置。
kakugo では、`e` は「次の各号に掲げる用語の意義は」がある区分。bare では、`e` は用語 (と続く括弧書) の後の「とは、」の位置 -/
structure Defn where
  u : Nat
  off : Nat
  term : List Char
  form : DefForm
  e : Nat := 0
  m : Nat := 0

/-- 漢字・片仮名 (用語の字) -/
def wordChar (c : Char) : Bool :=
  (0x4E00 ≤ c.toNat && c.toNat ≤ 0x9FFF) || c == '々' || (0x30A1 ≤ c.toNat && c.toNat ≤ 0x30FC)

/-- 丸括弧の外に句点が無い -/
def dotFree : List Char → Nat → Bool
  | [], _ => true
  | c :: cs, d =>
    if c == '（' then dotFree cs (d + 1)
    else if c == '）' then dotFree cs (d - 1)
    else if c == '。' && d == 0 then false
    else dotFree cs d

/-- 括弧書の終わり: 「」を含まず、丸括弧が対応し、括弧の外に句点が無く、「同じ」か「同じ。」で終わる
(「以下この章において同じ。」「以下この条及び次条（…を含む。）において同じ。」) -/
def tailOk (s : List Char) : Bool :=
  s.all (fun c => c != '「' && c != '」') && balanced s &&
    ((endsWith s ['同', 'じ'] && dotFree s 0) || (endsWith s ['同', 'じ', '。'] && dotFree s.dropLast 0))

def inlineTails : List (List Char) := [['を', 'い', 'う', '。']]
def limitTails : List (List Char) := [['に', '限', 'る', '。'], ['を', '除', 'く', '。'], ['を', '含', 'む', '。']]
def otherTails : List (List Char) := [['。']]

/-- 用語の直後の括弧書が `e` で閉じ、その終わりが `tails` のどれかと範囲の語である。
用語は 2 字以上で、漢字・片仮名で始まり読点を含まず、左は語の切れ目 (直前が漢字・片仮名でないか「その他」の直後で、「その他の」の「他」から始まらない) -/
def parenDef (t : List Char) (d : Defn) (tails : List (List Char)) : Bool :=
  let p := d.off + d.term.length
  occursAt t d.off (d.term ++ ['（']) && decide (2 ≤ d.term.length) && wordChar (d.term.headD ' ') && d.term.all (· != '、') &&
  (d.off == 0 || !wordChar ((t.drop (d.off - 1)).headD ' ') || endsWith (t.take d.off) ['そ', 'の', '他']) &&
  !endsWith (t.take (d.off + 1)) ['そ', 'の', '他'] &&
  decide (p < d.m) && decide (d.m < d.e) && occursAt t d.e ['）'] &&
  balanced ((t.drop (p + 1)).take (d.e - p - 1)) &&
  tails.any (fun w => occursAt t d.m w && tailOk ((t.drop (d.m + w.length)).take (d.e - d.m - w.length)))

def Defn.check (us : List TextUnit) (d : Defn) : Bool :=
  let t := unitText us d.u
  !d.term.isEmpty && d.term.all (fun c => c != '「' && c != '」' && c != '（' && c != '）') &&
  quoteDepth (t.take d.off) 0 == 0 &&
  match d.form with
  | .toha => occursAt t d.off ('「' :: d.term ++ ['」', 'と', 'は'])
  | .ika =>
    (occursAt t d.off ('「' :: d.term ++ ['」', 'と', 'い', 'う']) ||
      occursAt t d.off ('「' :: d.term ++ ['」', 'と', '総', '称', 'す', 'る'])) &&
    (endsWith (t.take d.off) ['以', '下'] || endsWith (t.take d.off) ['に', 'お', 'い', 'て'] ||
      endsWith (t.take d.off) ['単', 'に'])
  | .inline => parenDef t d inlineTails
  | .limit => parenDef t d limitTails
  | .other => parenDef t d otherTails &&
      !(inlineTails ++ limitTails).any (fun w => endsWith (t.take (d.m + 1)) w)
  | .kakugo => d.off == 0 && occursAt t 0 (d.term ++ ['　']) && decide (d.e < d.u) &&
      !freeOf [['次', 'の', '各', '号', 'に', '掲', 'げ', 'る', '用', '語', 'の', '意', '義', 'は']] (unitText us d.e) 0 &&
      (fields us d.u).take 4 == (fields us d.e).take 4 && !(fieldAt us d.u 4).isEmpty && (fieldAt us d.e 4).isEmpty &&
      (fieldAt us d.u 5).isEmpty && (fieldAt us d.e 5).isEmpty
  | .bare =>
    let p := d.off + d.term.length
    occursAt t d.off d.term && decide (2 ≤ d.term.length) && d.term.all wordChar &&
      quoteDepth (t.take d.off) 0 == 0 &&
      balanced (t.take d.off) &&
      (let pre := sentTail (t.take d.off)
       (pre.isEmpty && !isKanjiNum (d.term.headD ' ')) || (endsWith pre ['の'] && rawShape pre.dropLast)) &&
      occursAt t d.e ['と', 'は', '、'] &&
      (d.e == p || (occursAt t p ['（'] && decide (p + 2 ≤ d.e) && occursAt t (d.e - 1) ['）'] &&
        balanced ((t.drop (p + 1)).take (d.e - 1 - (p + 1)))))

/-! ## 定義の循環 -/

/-- 定義の文の始め (用語と定義の語の後)。ika は定義の文の範囲が決まらないので扱わない -/
def Defn.bodyStart (d : Defn) : Option Nat :=
  match d.form with
  | .toha => some (d.off + d.term.length + 4)
  | .bare => some (d.e + 3)
  | .kakugo => some (d.term.length + 1)
  | .inline | .limit | .other => some (d.off + d.term.length + 1)
  | .ika => none

/-- 定義の文の続き: 「」の外で、丸括弧の外の句点・「とは」(同じ文の次の定義の始まり)、始めより外に閉じる丸括弧・「」が無い
(「丁（この条において「甲」とは、戊をいう）に基づき、乙を」の「）」で甲の定義の文は終わる) -/
def bodyFree : List Char → Nat → Nat → Bool
  | [], _, _ => true
  | c :: cs, d, q =>
    if q == 0 && d == 0 && c == 'と' && cs.head? == some 'は' then false
    else if c == '「' then bodyFree cs d (q + 1)
    else if c == '」' then q != 0 && bodyFree cs d (q - 1)
    else if q > 0 then bodyFree cs d q
    else if c == '（' then bodyFree cs (d + 1) q
    else if c == '）' then d != 0 && bodyFree cs (d - 1) q
    else if c == '。' && d == 0 then false
    else bodyFree cs d q

/-- 丸括弧の深さ (「」の外で数える) -/
def pdepth : List Char → Nat → Nat → Nat
  | [], d, _ => d
  | c :: cs, d, q =>
    if c == '「' then pdepth cs d (q + 1)
    else if c == '」' then pdepth cs d (q - 1)
    else if q > 0 then pdepth cs d q
    else if c == '（' then pdepth cs (d + 1) q
    else if c == '）' then pdepth cs (d - 1) q
    else pdepth cs d q

/-- 定義の語: 「をいい」「をいう」「を意味」「を指し」「を指す」「を総称」「とし、」「とする」 -/
def verbAt (c : Char) (cs : List Char) : Bool :=
  (c == 'を' && [['い', 'い'], ['い', 'う'], ['意', '味'], ['指', 'し'], ['指', 'す'], ['総', '称']].any (fun w => w.isPrefixOf cs)) ||
    (c == 'と' && (['し', '、'].isPrefixOf cs || ['す', 'る'].isPrefixOf cs))

/-- 丸括弧と「」の外に、定義の語 (`verbAt`) が無い (定義の中身の部分) -/
def verbFree : List Char → Nat → Nat → Bool
  | [], _, _ => true
  | c :: cs, d, q =>
    if q == 0 && d == 0 && verbAt c cs then false
    else if c == '「' then verbFree cs d (q + 1)
    else if c == '」' then verbFree cs d (q - 1)
    else if q > 0 then verbFree cs d q
    else if c == '（' then verbFree cs (d + 1) q
    else if c == '）' then verbFree cs (d - 1) q
    else verbFree cs d q

/-- 深さ `d` から、定義の文の終わり (丸括弧の外の句点、外へ閉じる括弧・「」) の手前までの文 -/
def untilEnd : List Char → Nat → Nat → List Char
  | [], _, _ => []
  | c :: cs, d, q =>
    if q == 0 && d == 0 && c == '。' then []
    else if c == '「' then c :: untilEnd cs d (q + 1)
    else if c == '」' then (if q == 0 then [] else c :: untilEnd cs d (q - 1))
    else if q > 0 then c :: untilEnd cs d q
    else if c == '（' then c :: untilEnd cs (d + 1) q
    else if c == '）' then (if d == 0 then [] else c :: untilEnd cs (d - 1) q)
    else c :: untilEnd cs d q

/-- 「に」に続いてよい動詞の頭 (「に附属する」「に設ける」「に掲げる」「に規定する」「に関する」「に係る」「に含まれる」など)。
形で動詞を見分けると「貸付け」「払込み」「一つ」「法人たる」のような名詞・数詞が動詞に見えるので、動詞を一つずつ挙げる -/
def niVerbs : List (List Char) :=
  [['附', '属', 'す'], ['附', '属', 'し'], ['附', '属', 'さ'], ['附', '帯', 'す'], ['附', '帯', 'し'], ['付', '属', 'す'], ['付', '属', 'し'], ['設', 'け', 'る'], ['設', 'け', 'ら'], ['設', 'け', 'て'], ['設', '置', 'す'], ['設', '置', 'し'], ['設', '置', 'さ'], ['掲', 'げ', 'る'], ['掲', 'げ', 'ら'], ['規', '定', 'す'], ['規', '定', 'し'], ['規', '定', 'さ'], ['定', 'め', 'る'], ['定', 'め', 'ら'], ['関', 'す', 'る'], ['関', 'し'], ['係', 'る'], ['属', 'す', 'る'], ['属', 'し'], ['供', 'す', 'る'], ['供', 'さ'], ['供', 'し'], ['基', 'づ', 'く'], ['基', 'づ', 'き'], ['準', 'ず', 'る'], ['準', 'じ'], ['該', '当', 'す'], ['該', '当', 'し'], ['接', '続', 'す'], ['接', '続', 'し'], ['接', '続', 'さ'], ['存', 'す', 'る'], ['存', 'し'], ['要', 'す', 'る'], ['要', 'し'], ['面', 'す', 'る'], ['面', 'し'], ['応', 'じ'], ['対', 'す', 'る'], ['対', 'し'], ['従', 'い'], ['従', 'う'], ['限', 'る'], ['限', 'り'], ['限', 'ら'], ['類', 'す', 'る'], ['相', '当', 'す'], ['相', '当', 'し'], ['隣', '接', 'す'], ['隣', '接', 'し'], ['沿', 'う'], ['沿', 'っ'], ['沿', 'い'], ['置', 'か'], ['置', 'く'], ['含', 'ま'], ['包', '含', 'さ'], ['帰', '属', 'す'], ['帰', '属', 'し']]

/-- 「に」の後が `niVerbs` の動詞で始まる。「丙に乙を」「丙に戊及び乙を」「乙の額に貸付けの額を」の「に」は入れ物の印 -/
def verbAfterNi (cs : List Char) : Bool :=
  niVerbs.any (fun w => w.isPrefixOf cs)

/-- 丸括弧と「」の外に、主題・主語・入れ物の印 (「は」(「又は」を除く)「が」「へ」「も」(「もの」を除く)、`niVerbs` の続かない「に」) が無い。
含める句「…をいい、…を含むものとする。」の主語が定義の用語であること
(「丙には、乙を含むものとする」「丙に乙を含むものとする」は丙を広げる句。「当該道路に附属して設けられているもの」は定義の用語を広げる) -/
def topicFree : List Char → Char → Nat → Nat → Bool
  | [], _, _, _ => true
  | c :: cs, pr, d, q =>
    if q == 0 && d == 0 &&
        ((c == 'は' && pr != '又') || c == 'が' || c == 'へ' || (c == 'も' && cs.head? != some 'の') || (c == 'に' && !verbAfterNi cs))
    then false
    else if c == '「' then topicFree cs c d (q + 1)
    else if c == '」' then topicFree cs c d (q - 1)
    else if q > 0 then topicFree cs c d q
    else if c == '（' then topicFree cs c (d + 1) q
    else if c == '）' then topicFree cs c (d - 1) q
    else topicFree cs c d q

/-- 丸括弧と「」の外に、平仮名に続く読点 (「丙とし、」「乙に含め、」「丙の用に供し、」の句の切れ目) が無い。
間の括弧書は飛ばして直前の字を見る (「丙とし（己に限る。）、」)。
含める句の中で、使用から文の終わりまでが一つの句 (「…を含むものとする」の目的語) であること -/
def clauseFree : List Char → Char → Nat → Nat → Bool
  | [], _, _, _ => true
  | c :: cs, pr, d, q =>
    if q == 0 && d == 0 && c == '、' && 'ぁ' ≤ pr && pr ≤ 'ゖ' then false
    else if c == '「' then clauseFree cs (if d == 0 then c else pr) d (q + 1)
    else if c == '」' then clauseFree cs (if d == 0 then c else pr) d (q - 1)
    else if q > 0 then clauseFree cs pr d q
    else if c == '（' then clauseFree cs pr (d + 1) q
    else if c == '）' then clauseFree cs pr (d - 1) q
    else clauseFree cs (if d == 0 then c else pr) d q

/-- 位置 `p` が定義 `d` の文の中にある: 文の始めから `p` の手前までが `bodyFree` で、
定義の語 (`verbAt`) より前 (定義の中身) か、「をいい、…を含むものとする。」の含める句の中
(丸括弧の外にあり、文の始めから文の終わりまでに主題・主語の印が無い。`topicFree`)。
「「甲」とは、丁をいい、乙は、戊が管理する。」の乙は甲の定義でない。
括弧書の定義 (inline・limit・other) では、括弧書の終わりの語 (`m`) より前 -/
def Defn.inBody (us : List TextUnit) (d : Defn) (p : Nat) : Bool :=
  match d.bodyStart with
  | none => false
  | some s =>
    let t := unitText us d.u
    let seg := (t.drop s).take (p - s)
    decide (s ≤ p) && bodyFree seg 0 0 &&
      (verbFree seg 0 0 ||
        (pdepth seg 0 0 == 0 && topicFree seg ' ' 0 0 && topicFree (untilEnd (t.drop p) 0 0) ' ' 0 0 &&
          clauseFree (untilEnd (t.drop p) 0 0) ' ' 0 0 &&
          endsWith (untilEnd (t.drop p) 0 0) ['を', '含', 'む', 'も', 'の', 'と', 'す', 'る'])) &&
      (match d.form with
       | .inline | .limit | .other => decide (p < d.m)
       | _ => true)

/-- 区分 `u` の位置 `p` に用語 `w` が「」の外で一語として現れる: 前後の字が漢字・片仮名でなく、
`terms` (系統の定義の用語の一覧) のより長い用語の一部でもない -/
def termAt (us : List TextUnit) (terms : List (List Char)) (u p : Nat) (w : List Char) : Bool :=
  let t := unitText us u
  occursAt t p w && quoteDepth (t.take p) 0 == 0 && leftEdge terms t p w &&
    (p == 0 || !wordChar ((t.drop (p - 1)).headD ' ')) && !wordChar ((t.drop (p + w.length)).headD ' ')


/-- 条の欄の並びが、`x` の続きのあと `y` だけになる -/
def artSeq (x y : List Char) : Bool → List (List Char) → Bool
  | _, [] => true
  | false, c :: cs => if c == x then artSeq x y false cs else c == y && artSeq x y true cs
  | true, c :: cs => c == y && artSeq x y true cs

def natOf (s : List Char) : Nat := s.foldl (fun n c => n * 10 + (c.toNat - '0'.toNat)) 0

/-- 条の欄 `y` が条の欄 `x` の次の番号: 「3」の次は「4」「3_2」、「3_2」の次は「3_3」「4」。
範囲の欄 (「80-84」、削除された条) は、`x` では終わり、`y` では始まりの番号で見る (抄録の附則で抜けた条を飛ばさない) -/
def artSucc (x y : List Char) : Bool :=
  let xs := ((x.splitOn '-').getLastD []).splitOn '_' |>.map natOf
  let y0 := (y.splitOn '-').headD []
  match xs with
  | [] => false
  | a :: _ => y0 == numStr [a + 1] || y0 == numStr (xs ++ [2]) || y0 == numStr (xs.dropLast ++ [xs.getLastD 0 + 1])

/-- 区分 `b` が、区分 `a` の次の条にある: `a` から `b` までの区分がすべて同じ法令・範囲で、
条の欄が `a` の条の続きのあと `b` の条だけになり、`b` の条が `a` の条の次の番号 (区分の一覧は条文の順。信頼の前提) -/
def nextArt (us : List TextUnit) (a b : Nat) : Bool :=
  let x := fieldAt us a 2
  let y := fieldAt us b 2
  decide (a < b) && x != y && x != ['-'] && artSucc x y &&
    (List.range (b - a + 1)).all (fun i => (fields us (a + i)).take 2 == (fields us a).take 2) &&
    artSeq x y false ((List.range (b - a + 1)).map (fun i => fieldAt us (a + i) 2))

/-- 区分 `v` の項の欄: 書かれた番号か、書かれていなければ第一項 (「第三条第二号」は第三条第一項第二号) -/
def unitPara (us : List TextUnit) (v : Nat) : Option Nat → Bool
  | some n => fieldAt us v 3 == Nat.toDigits 10 n
  | none => fieldAt us v 3 == ['1']

/-- 区分 `v` の号の欄: 書かれた番号か、書かれていなければ号でない (「各号」が続くときは号でもよい)。細分 (欄 5) は指さない -/
def unitItem (us : List TextUnit) (v : Nat) (each : Bool) : Option (List Nat) → Bool
  | some ns => fieldAt us v 4 == numStr ns && (fieldAt us v 5).isEmpty
  | none => (each || (fieldAt us v 4).isEmpty) && (fieldAt us v 5).isEmpty

/-- 参照の残り (「各号」「第二号」「第二項」、または無し) が区分 `v` に合う -/
def tailTo (us : List TextUnit) (s : List Char) (v : Nat) : Bool :=
  (s.isEmpty && unitPara us v none && unitItem us v false none) ||
    (s == ['各', '号'] && unitPara us v none && !(fieldAt us v 4).isEmpty && (fieldAt us v 5).isEmpty) ||
    (rawShape s && s.head? == some '第' && (parseRef s).art.isNone &&
      unitPara us v (parseRef s).para && unitItem us v false (parseRef s).item)

/-- 区分 `u` の位置 `p` の参照の文字列 `raw` が、区分 `v` を指す。
「次条」「前条」(に「各号」「第K号」などが続くもの) は区分の並びから、「第K条…」は同じ法令・範囲の `id` の番号から確かめる。
「第K条…」は本則の区分からだけ読み (附則の「第K条」は本則を指すのが通例)、直前が漢字・片仮名でも「）」でもない
(「道路交通法第二条」「…法（昭和…号）第三条」のような他法令の参照を除く。前に他法令の名が無いことは `Edge.check` が確かめる) -/
def refTo (us : List TextUnit) (u p : Nat) (raw : List Char) (v : Nat) : Bool :=
  let t := unitText us u
  if ['次', '条'].isPrefixOf raw then fieldAt us u 1 == ['m', 'a', 'i', 'n'] && nextArt us u v && tailTo us (raw.drop 2) v
  else if ['前', '条'].isPrefixOf raw then fieldAt us u 1 == ['m', 'a', 'i', 'n'] && nextArt us v u && tailTo us (raw.drop 2) v
  else
    let r := parseRef raw
    raw.head? == some '第' && rawShape raw &&
      (p == 0 || (let c := (t.drop (p - 1)).headD ' '; !wordChar c && c != '）')) &&
      fieldAt us u 1 == ['m', 'a', 'i', 'n'] && (fields us u).take 2 == (fields us v).take 2 &&
      r.art.any (fun a => fieldAt us v 2 == numStr a) &&
      unitPara us v r.para && unitItem us v (occursAt t (p + raw.length) ['各', '号']) r.item

/-- 定義から次の定義への辺の証拠 -/
inductive Edge where
  /-- 定義の文の位置 `p` に、次の定義の用語が一語として現れる -/
  | use (p : Nat)
  /-- 定義の文の位置 `p` に参照 `raw` があり、それが指す区分 `v` の位置 `q` に、次の定義の用語が一語として現れる
  (「次条各号に掲げるもの」→ 第三条第二号「一般国道」)。または `v` が次の定義のある区分で、参照の後が「に規定する」と用語。
  定義の文の始めから参照の直前の字までに、法令名 (`Cycle.check` の `names`) と他法令の参照の形 (`otherLawMark`) が無い -/
  | ref (p : Nat) (raw : List Char) (v q : Nat)
  /-- 定義の文にある他法令への参照 `r` (`Cycle.check` の `names` で `LawRef.check` に通るもの) が
  法令 `lid` の区分 `v` を指し、その位置 `q` に次の定義の用語が現れる (「道路法第二条第一項に規定する道路」)。
  `lid` (法令の ID) と `r.law` (法令番号・題名・木) の対応は生成器が決める (信頼の前提) -/
  | lawref (r : LawRef) (lid : List Char) (v q : Nat)

/-- 参照の後が「に規定する」「に定める」と用語 `w` (「道路法第二条第一項に規定する道路」)。
用語は一語として現れる (`termAt`。「に規定する道路管理者」を「道路」としない)。参照先が `w` の定義のある区分なら、参照は定義そのものを指す -/
def defRefTail (us : List TextUnit) (terms : List (List Char)) (u e : Nat) (w : List Char) : Bool :=
  let t := unitText us u
  (occursAt t e ['に', '規', '定', 'す', 'る'] && termAt us terms u (e + 5) w) ||
    (occursAt t e ['に', '定', 'め', 'る'] && termAt us terms u (e + 4) w)

/-- 参照の後が (「各号」を挟んでもよく)「に掲げる」。号の見出しの語 (左の欄) を文に取り込む言い方はこれだけを認める
(「に定める者」は右の欄、「の規定」「の場合において」「の適用」は号の語を使わない) -/
def refTail (t : List Char) (e0 : Nat) : Bool :=
  let e := if occursAt t e0 ['各', '号'] then e0 + 2 else e0
  occursAt t e ['に', '掲', 'げ', 'る']

/-- 参照が指す区分 `v` が用語を掲げる号 (文が用語だけか、用語に括弧書・全角空白が続く) で参照の後が `refTail` であるか、
`v` が定義 `b` のある区分で、参照の後が「に規定する」「に定める」と用語 -/
def refHits (us : List TextUnit) (terms : List (List Char)) (u e : Nat) (b : Defn) (v q : Nat) : Bool :=
  (q == 0 && refTail (unitText us u) e && !(fieldAt us v 4).isEmpty && (fieldAt us v 5).isEmpty &&
    termAt us terms v 0 b.term &&
    ((unitText us v).drop b.term.length).isEmpty) ||
  (v == b.u && defRefTail us terms u e b.term)

/-- 他法令の参照の形: 「第」の直前が、条・項・漢数字以外の漢字・片仮名か「）」
(「…法第」「…に関する法律第」「…号第」「…条約第」「…（…）第」。「第三条第二号」の「条第」は除く) -/
def otherLawMark (c d : Char) : Bool :=
  d == '第' && ((wordChar c && c != '条' && c != '項' && !isKanjiNum c) || c == '）')

/-- 旧版の参照の印 (「改正前の第七十二条」「廃止前の前条」「改正前の規定」)。今の版の条や用語でない -/
def oldWords : List (List Char) :=
  [['前', 'の', '第'], ['前', 'の', '前', '条'], ['前', 'の', '次', '条'], ['前', 'の', '同'], ['前', 'の', '規', '定'], ['前', 'の', '附', '則'], ['前', 'の', '別', '表']]

/-- 法令名の一覧に載らない他の法規の語 (「都道府県の退職年金条例に規定する準教育職員」「外国の法令」「条約に規定する」)。
定義の中身でこれより後ろの用語は、その法規の用語でありうる -/
def foreignWords : List (List Char) :=
  [['条', '例'], ['条', '約'], ['協', '定'], ['議', '定', '書'], ['規', '約'], ['憲', '章'], ['協', '約'], ['取', '極'], ['外', '国'], ['規', '則'], ['規', '程']]

/-- 題名の終わりの語 (条約・協定・法令の題名)。「日本国における国際連合の軍隊の地位に関する協定」の「国際連合の軍隊」は使用でない -/
def titleWords : List (List Char) :=
  [['協', '定'], ['条', '約'], ['議', '定', '書'], ['規', '約'], ['憲', '章'], ['協', '約'], ['取', '極'], ['取', '決', 'め'], ['交', '換', '公', '文'], ['宣', '言'], ['法', '律'], ['政', '令'], ['府', '令'], ['省', '令'], ['規', '則'], ['条', '例'], ['勅', '令']]

/-- 使われた用語の後ろ、読点・句点・括弧・「」・「を」「が」までに題名の終わりの語がある (用語が題名の一部) -/
def titleAfter : List Char → Bool
  | [] => false
  | c :: cs =>
    if titleWords.any (fun w => w.isPrefixOf (c :: cs)) then true
    else if ['、', '。', '（', '）', '「', '」', 'を', 'が'].contains c then false
    else titleAfter cs

/-- `s` (区分の文の一部) に「」の外で他法令の参照の形が無い -/
def noOtherLaw : List Char → Nat → Bool
  | [], _ => true
  | [_], _ => true
  | c :: d :: cs, q =>
    (q != 0 || !otherLawMark c d) &&
      noOtherLaw (d :: cs) (if c == '「' then q + 1 else if c == '」' then q - 1 else q)

/-- 定義 `a` の文の始めから位置 `p` までに、法令名 (`names`) も他法令の参照の形も無い
(「道路交通法第二条第一項に規定する乙」「同法に規定する乙」「他の法律に規定する乙」の乙は、この法令の乙でない) -/
def otherLawWords : List (List Char) :=
  sameWords ++ [['同', '条'], ['同', '項'], ['同', '号'], ['他', 'の', '法'], ['別', 'に', '法']] ++ oldWords ++ foreignWords

def lawFree (us : List TextUnit) (names : List (List Char)) (a : Defn) (p : Nat) : Bool :=
  let t := unitText us a.u
  let s := a.bodyStart.getD 0
  gapFree (names ++ otherLawWords) t s p && noOtherLaw ((t.drop s).take (p + 1 - s)) (quoteDepth (t.take s) 0)

/-- 使われた用語の後ろ、定義の文の終わり (丸括弧の外の句点、外へ閉じる括弧・「」) までに、丸括弧と「」の外で
「とは」も「…」と (「…」という・と総称する・とする・と称する・とし) も無い (用語が同じ文の次の定義の頭や中身でない:
「乙とは、」「乙、丙とは、」「乙を含むものを「丙」という。」の乙は甲の使用でない) -/
def restFree : List Char → Nat → Nat → Bool
  | [], _, _ => true
  | c :: cs, d, q =>
    if q == 0 && d == 0 && c == 'と' && cs.head? == some 'は' then false
    else if c == '「' then restFree cs d (q + 1)
    else if c == '」' then
      (if q == 0 then true
       else if q == 1 && d == 0 && cs.head? == some 'と' then false
       else restFree cs d (q - 1))
    else if q > 0 then restFree cs d q
    else if c == '（' then restFree cs (d + 1) q
    else if c == '）' then (if d == 0 then true else restFree cs (d - 1) q)
    else if c == '。' && d == 0 then true
    else restFree cs d q

/-- 定義の文 (文の始めから文の終わりまで) に、「」の外で「それぞれ」「おのおの」「…にあつては」「…については」
「…に関しては」「…の場合には」「…の場合においては」がある -/
def eachIn : List Char → Nat → Nat → Bool
  | [], _, _ => false
  | c :: cs, d, q =>
    if q == 0 && [['そ', 'れ', 'ぞ', 'れ'], ['お', 'の', 'お', 'の'], ['に', 'あ', 'つ', 'て', 'は'], ['に', 'あ', 'っ', 'て', 'は'],
        ['に', 'つ', 'い', 'て', 'は'], ['に', '関', 'し', 'て', 'は'], ['の', '場', '合', 'に', 'は'],
        ['の', '場', '合', 'に', 'お', 'い', 'て', 'は']].any
        (fun w => w.isPrefixOf (c :: cs)) then true
    else if c == '「' then eachIn cs d (q + 1)
    else if c == '」' then (if q == 0 then false else eachIn cs d (q - 1))
    else if q > 0 then eachIn cs d q
    else if c == '（' then eachIn cs (d + 1) q
    else if c == '）' then (if d == 0 then false else eachIn cs (d - 1) q)
    else if c == '。' && d == 0 then false
    else eachIn cs d q

/-- 逆順の文字列 `r` の先頭から、丸括弧の外の「。」までの部分 (文の始めまで)。`r` は区分の文の手前を逆順にしたもの -/
def revHead : List Char → Nat → List Char
  | [], _ => []
  | c :: cs, d =>
    if c == '。' && d == 0 then []
    else if c == '）' then c :: revHead cs (d + 1)
    else if c == '（' then c :: revHead cs (d - 1)
    else c :: revHead cs d

/-- 名前 `names` のどれかが位置 `p` を覆って現れる (「原子力損害の賠償に関する法律」の中の「原子力損害」) -/
def nameCovers (names : List (List Char)) (t : List Char) (p : Nat) : Bool :=
  names.any (fun w => (List.range w.length).any (fun i => decide (i ≤ p) && occursAt t (p - i) w))

/-- 定義の文を別の定義と分け合う定義 (「「甲」又は「乙」とは、それぞれ丙、丁をいう。」「市道及び県道（それぞれ丙、丁をいう。…）」):
文に「それぞれ」「おのおの」「…にあつては」「…については」などがあるか、「とは」の定義の頭に「」が二つ以上ある
(「「丁」又は「乙」とは、甲（乙にあつては、戊）をいう。」「「丁」又は「乙」とは、甲を設置する者又は戊を設置する者をいう。」は
用語ごとに意味が分かれうる)。辺の出発点にしない -/
def Defn.shared (us : List TextUnit) (d : Defn) : Bool :=
  match d.bodyStart with
  | none => false
  | some s =>
    eachIn ((unitText us d.u).drop s) 0 0 ||
      (d.form == .toha && decide (2 ≤ (revHead ((unitText us d.u).take s).reverse 0).count '「'))

def Edge.check (us : List TextUnit) (terms names : List (List Char)) (a b : Defn) : Edge → Bool
  | .use p =>
    let t := unitText us a.u
    a.inBody us p && termAt us terms a.u p b.term && lawFree us names a p &&
      !nameCovers names t p && !endsWith (t.take p) ['前', 'の'] && (t.drop (p + b.term.length)).head? != some '（' &&
      !titleAfter (t.drop (p + b.term.length)) &&
      restFree (t.drop (p + b.term.length)) (pdepth ((t.drop (a.bodyStart.getD 0)).take (p - a.bodyStart.getD 0)) 0 0) 0
  | .ref p raw v q =>
    let t := unitText us a.u
    a.inBody us p && occursAt t p raw && quoteDepth (t.take p) 0 == 0 && rawEnd t p raw.length &&
      lawFree us names a p && !endsWith (t.take p) ['前', 'の'] &&
      restFree (t.drop (p + raw.length)) (pdepth ((t.drop (a.bodyStart.getD 0)).take (p - a.bodyStart.getD 0)) 0 0) 0 &&
      refTo us a.u p raw v && refHits us terms a.u (p + raw.length) b v q
  | .lawref r lid v q =>
    (match r.via, r.link with | .title, .adjacent => true | _, _ => false) && r.u == a.u && a.inBody us r.off && LawRef.check us names r &&
      !endsWith ((unitText us a.u).take r.poff) ['前', 'の'] &&
      restFree ((unitText us a.u).drop (r.off + r.raw.length))
        (pdepth (((unitText us a.u).drop (a.bodyStart.getD 0)).take (r.off - a.bodyStart.getD 0)) 0 0) 0 &&
      fieldAt us v 0 == lid && fieldAt us v 1 == ['m', 'a', 'i', 'n'] && fieldAt us v 2 == numStr r.k.art &&
      r.k.para == (parseRef r.raw).para && r.k.item == (parseRef r.raw).item &&
      unitPara us v r.k.para && unitItem us v (occursAt (unitText us a.u) (r.off + r.raw.length) ['各', '号']) r.k.item &&
      refHits us terms a.u (r.off + r.raw.length) b v q

def nodupB : List (List Char) → Bool
  | [] => true
  | x :: xs => !xs.contains x && nodupB xs

/-- 定義の名前: 法令の ID と用語 (法令が違えば同じ用語でも別の定義) -/
def defKey (us : List TextUnit) (d : Defn) : List Char := fieldAt us d.u 0 ++ ['|'] ++ d.term

/-- 定義の場所: 区分と用語の終わり。「車両の附属物（…）」の「車両の附属物」と「附属物」は同じ場所 -/
def siteKey (d : Defn) : List Char := Nat.toDigits 10 d.u ++ ['|'] ++ Nat.toDigits 10 (d.off + d.term.length)

/-- 定義の循環: 定義 `defs[i]` の文が `edges[i]` で定義 `defs[i+1]` (最後は先頭) の用語を使う。
定義はすべて異なる (2 つ以上。同じ法令の中では用語が異なり、場所 `siteKey` も異なる)。各定義は `Defn.check` に通り、`Defn.shared` でない。
信頼の前提: 使われた位置が使われた用語の定義の範囲に入るか、その位置の法令が用語を定義しておらず、題名で引き合う系統の別の法令の
法令全体に及ぶ定義を借りること (範囲の句の読みと借用は生成器が行う。借りた辺は生成した定理の説明に書く)、
`terms` が系統の定義の用語を尽くすこと、`names` (系統の各法令で使われる法令名の和) が法令名を尽くすこと、区分の一覧が条文の順であること -/
structure Cycle where
  defs : List Defn
  edges : List Edge

def Cycle.check (us : List TextUnit) (terms names : List (List Char)) (c : Cycle) : Bool :=
  let n := c.defs.length
  decide (2 ≤ n) && c.edges.length == n && c.defs.all (Defn.check us) && nodupB (c.defs.map (defKey us)) &&
    nodupB (c.defs.map siteKey) && c.defs.all (fun d => !d.shared us) &&
    (List.range n).all (fun i =>
      match c.defs[i]?, c.defs[(i + 1) % n]?, c.edges[i]? with
      | some a, some b, some e => e.check us terms names a b
      | _, _, _ => false)

/-! ## 番号の欠け -/

/-- 隣り合う号の番号が飛んでいる (枝番号でなく、前の号の次の番号より大きい) -/
def jumps (a b : Item) : Bool :=
  b.lo.length == 1 && decide (a.hi.headD 0 + 1 < b.lo.headD 0)

def itemGapAt (t : Tree) (ai pi ii : Nat) : Bool :=
  match t[ai]? with
  | none => false
  | some a =>
    match a.paras[pi]? with
    | none => false
    | some p =>
      match p.items[ii]?, p.items[ii + 1]? with
      | some x, some y => jumps x y
      | _, _ => false

/-! ## 日付と期限 -/

structure Date where
  y : Nat
  m : Nat
  d : Nat
  deriving DecidableEq, Repr

def Date.lt (a b : Date) : Bool :=
  a.y < b.y || (a.y == b.y && (a.m < b.m || (a.m == b.m && a.d < b.d)))

inductive Era where
  | meiji | taisho | showa | heisei | reiwa
  deriving DecidableEq, Repr

def Era.name : Era → List Char
  | .meiji => ['明', '治'] | .taisho => ['大', '正'] | .showa => ['昭', '和'] | .heisei => ['平', '成'] | .reiwa => ['令', '和']

def Era.base : Era → Nat
  | .meiji => 1867 | .taisho => 1911 | .showa => 1925 | .heisei => 1988 | .reiwa => 2018

def kd : Nat → List Char
  | 1 => ['一'] | 2 => ['二'] | 3 => ['三'] | 4 => ['四'] | 5 => ['五']
  | 6 => ['六'] | 7 => ['七'] | 8 => ['八'] | 9 => ['九'] | _ => []

/-- 1 から 99 までの漢数字 -/
def kanji (n : Nat) : List Char :=
  if n < 10 then kd n
  else (if n / 10 == 1 then [] else kd (n / 10)) ++ ['十'] ++ kd (n % 10)

/-- 和暦の日付の書き方 (「令和五年三月三十一日」) -/
def eraDate (e : Era) (y m d : Nat) : List Char :=
  e.name ++ (if y == 1 then ['元'] else kanji y) ++ ['年'] ++ kanji m ++ ['月'] ++ kanji d ++ ['日']

/-- 基準日。この日の現行法令を検査している -/
def baseDate : Date := ⟨2026, 12, 8⟩

/-! ## 廃止された機関名・法令名 -/

/-- 廃止された名称。`excl` は、この名称を含む現行の名称と、その中での位置 (例: 厚生労働省 の 2 文字目から 労働省) -/
structure Abolished where
  name : List Char
  abolished : Date
  successor : String
  excl : List (List Char × Nat) := []
  deriving Repr

/-- 位置 `off` の名称が、現行の名称の一部として現れているのではない -/
def notInside (s : List Char) (off : Nat) (excl : List (List Char × Nat)) : Bool :=
  excl.all (fun (e, j) => !(decide (j ≤ off) && occursAt s (off - j) e))

/-! ## 誤り -/

inductive Category where
  | reference | wording | logic | outdated
  deriving DecidableEq, Repr

/-- 誤り 1 件と、その証拠。証拠は `Fault.check` が原文と木に対して確かめる -/
inductive Fault where
  /-- 参照先が無い・削除されている: 区分 `u` の位置 `off` にある `raw` を番号 `k` と読むと、木 `t` での結果は `st` -/
  | brokenRef (u off : Nat) (raw : List Char) (t : Tree) (k : Key) (st : St)
  /-- 括弧が対応していない -/
  | bracket (u : Nat)
  /-- 号の番号が飛んでいる -/
  | itemGap (t : Tree) (ai pi ii : Nat)
  /-- 廃止された名称が残っている -/
  | staleName (u off : Nat) (a : Abolished)
  /-- 期限が過ぎた日付が、現役の言い方のまま残っている -/
  | expired (u off : Nat) (e : Era) (y m d : Nat)
  /-- 読解で見つけた誤り (論理・字句など)。証拠は原文の引用 -/
  | reading (cat : Category) (u off : Nat) (quote : List Char)
  /-- 2 か所に関わる読解の誤り (矛盾など)。証拠は、重ならない 2 か所の原文の引用 -/
  | reading2 (cat : Category) (u off : Nat) (quote : List Char) (u2 off2 : Nat) (quote2 : List Char)
  /-- 読み替え規定の読み替える文言「x」(直後が「とあるのは」) が、参照先の区分 `targets` のどれにも無い。
  `targets` は読み替え規定が参照する条・項・号の全区分で、生成器が参照の抽出から決める (信頼の前提) -/
  | substMissing (u off : Nat) (x : List Char) (targets : List Nat)

def Fault.category : Fault → Category
  | .brokenRef .. => .reference
  | .bracket .. => .wording
  | .itemGap .. => .wording
  | .staleName .. => .outdated
  | .expired .. => .outdated
  | .reading c .. => c
  | .reading2 c .. => c
  | .substMissing .. => .reference

def Fault.check (us : List TextUnit) : Fault → Bool
  | .brokenRef u off raw t k st =>
    occursAt (unitText us u) off raw && agrees (parseRef raw) k && resolve t k == st && !st.resolved
  | .bracket u => !(unitText us u).isEmpty && !balanced (unitText us u)
  | .itemGap t ai pi ii => itemGapAt t ai pi ii
  | .staleName u off a =>
    occursAt (unitText us u) off a.name && notInside (unitText us u) off a.excl && a.abolished.lt baseDate
  | .expired u off e y m d =>
    occursAt (unitText us u) off (eraDate e y m d) && (Date.mk (e.base + y) m d).lt baseDate
  | .reading _ u off quote => occursAt (unitText us u) off quote
  | .reading2 _ u off quote u2 off2 quote2 =>
    occursAt (unitText us u) off quote && occursAt (unitText us u2) off2 quote2 &&
      (u != u2 || decide (off + quote.length ≤ off2) || decide (off2 + quote2.length ≤ off))
  | .substMissing u off x targets =>
    !x.isEmpty && x.all (fun c => c != '「' && c != '」') && quoteDepth ((unitText us u).take off) 0 == 0 &&
      occursAt (unitText us u) off ('「' :: x ++ ['」', 'と', 'あ', 'る', 'の', 'は']) && !targets.isEmpty &&
      targets.all (fun t => !(unitText us t).isEmpty && !isInfix x (unitText us t))

theorem Fault.brokenRef_sound {us u off raw t k}
    (h : (Fault.brokenRef u off raw t k .missingArticle).check us = true) :
    ∀ a ∈ t, covers a.lo a.hi k.art = false := by
  simp only [Fault.check, Bool.and_eq_true, beq_iff_eq] at h
  exact missingArticle_sound h.1.2

/-! ## 規範 -/

inductive NormKind where
  | purpose | definition | scope | obligation | prohibition | permission | power | procedure
  | delegation | penalty | effective | transitional | amendment | deleted | other
  deriving DecidableEq, Repr

/-- 規範 1 件。`quote` は区分 `u` の位置 `off` からの原文の引用 -/
structure Norm where
  u : Nat
  kind : NormKind
  subject : String
  off : Nat
  quote : List Char

def Norm.check (us : List TextUnit) (n : Norm) : Bool := occursAt (unitText us n.u) n.off n.quote

/-- 区分の番号の並び (昇順、重複可) が 0 から n - 1 までをすべて含む -/
def coversAll : List Nat → Nat → Nat → Bool
  | [], i, n => i == n
  | u :: rest, i, n => if u + 1 == i then coversAll rest i n else if u == i then coversAll rest (i + 1) n else false

end JpLaw.Pilot
