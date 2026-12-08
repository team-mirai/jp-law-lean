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

/-- 参照の検査: 文字列が原文にあり、文字列から読める番号が `k` と食い違わず、参照先が現存する -/
def Ref.check (us : List TextUnit) (r : Ref) : Bool :=
  occursAt (unitText us r.u) r.off r.raw && agrees (parseRef r.raw) r.k && holdsAt r.t r.pos r.k

/-- 文字列との照合を省いた参照 (前項・同条など、文字列から番号が読めないもの) -/
def Ref.checkTarget (r : Ref) : Bool := holdsAt r.t r.pos r.k

theorem Ref.check_sound {us : List TextUnit} {r : Ref} (h : r.check us = true) : Present r.t r.k := by
  simp only [Ref.check, Bool.and_eq_true] at h
  exact holdsAt_sound h.2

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

def Fault.category : Fault → Category
  | .brokenRef .. => .reference
  | .bracket .. => .wording
  | .itemGap .. => .wording
  | .staleName .. => .outdated
  | .expired .. => .outdated
  | .reading c .. => c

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
