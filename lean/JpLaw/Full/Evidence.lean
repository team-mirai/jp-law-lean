import JpLaw.Pilot.Kernel

/-!
# 確定した不整合の証拠 (期間 4 段 B)

全法令の検査で確定した不整合に、Lean で確かめられる証拠を付ける。
パイロットの `Fault` (参照切れ・括弧・廃止名・読解の引用など) に、全法令で要る形を足したものが `Evidence`。
`Evidence.check us e` が、条文の文言 `us` (と法令の木) に対して証拠を確かめる。

足した形と、`check` に通れば成り立つこと (健全性の定理):

* `relGap`: 「前項」「次条」「前二号」などの相対参照に、指す相手が無い (`relGap_sound`)
* `relDeleted`: 「前条」「次条」が指す隣の条が削除されている (`relDeleted_sound`)
* `noDai`: 条番号の前に「第」が無い (`noDai_sound`)
* `repeated`: 同じ語が続けて二度書かれている (`repeated_sound`)
* `cite`: 「法令名（法令番号」の法令名の部分が、その番号の法令の題名で終わっていない (`cite_sound`)
* `scopeLeak`: 範囲を限った定義 (「以下この条において「X」という。」) の語が、範囲の外の区分で使われている (`scopeLeak_sound`)

文言・木・題名と番号は生成器 (`py/lean4/gen_faults.py`) が法令 XML から作る値で、信頼の前提に入る。
読解で確定したもの (`Fault.reading`) の証拠は、指摘の場所と引用が現行の原文と一字一句一致することだけで、
誤りであることの証明ではない。
-/

namespace JpLaw.Full
open JpLaw JpLaw.Pilot

/-! ## 相対参照の相手 -/

inductive RelUnit where
  | art | para | item
  deriving DecidableEq, Repr

def RelUnit.char : RelUnit → Char
  | .art => '条' | .para => '項' | .item => '号'

/-- 相対参照の語。`need = none` は「次条」の類、`some 1` は「前条」、`some n` は「前 n 条」 -/
def relWord (need : Option Nat) (r : RelUnit) : List Char :=
  match need with
  | none => ['次', r.char]
  | some 1 => ['前', r.char]
  | some n => '前' :: kanji n ++ [r.char]

/-- 条 `art`・項 `pn`・号 `ik` から見て、相対参照の相手が無い。
`need = none` (次): 自分が最後の条・項・号。`some n` (前 n): 自分より前にある条・項・号が n に満たない。
全法令版の `noante_*` 定理と同じ主張 -/
def relGapHolds (t : Tree) (art : List Nat) (pn : Nat) (ik : List Nat) : RelUnit → Option Nat → Bool
  | .art, none => (artIndex t art).any (fun i => i + 1 == t.length)
  | .art, some n => (artsBefore t art).any (fun m => decide (m < n))
  | .para, none => (paraIndex t art pn).any (fun i => i + 1 == ((findArt t art).map (fun a => a.paras.length)).getD 0)
  | .para, some n => (parasBefore t art pn).any (fun m => decide (m < n))
  | .item, none => (itemIndex t art pn ik).any (fun i => i + 1 == itemCount t art pn)
  | .item, some n => (itemsBefore t art pn ik).any (fun m => decide (m < n))

/-- 区分 `u` が本則の条 `art`・項 `pn` (号の参照なら号 `ik`) にある (区分の ID で照合する) -/
def unitAt (us : List TextUnit) (u : Nat) (art : List Nat) (pn : Nat) (ik : Option (List Nat)) : Bool :=
  fieldAt us u 1 == ['m', 'a', 'i', 'n'] && fieldAt us u 2 == numStr art && fieldAt us u 3 == numStr [pn] &&
    ik.all (fun k => fieldAt us u 4 == numStr k)

/-- 隣の条 (`next` なら次、でなければ前) -/
def neighbor (t : Tree) (ai : Nat) (next : Bool) : Option Art :=
  if next then t[ai + 1]? else if ai == 0 then none else t[ai - 1]?

/-! ## 定義の範囲 -/

inductive ScopeLevel where
  | art | para | item
  deriving DecidableEq, Repr

/-- 範囲の句。「以下この条」「以下この項」「以下この号」 -/
def ScopeLevel.phrase : ScopeLevel → List Char
  | .art => ['以', '下', 'こ', 'の', '条']
  | .para => ['以', '下', 'こ', 'の', '項']
  | .item => ['以', '下', 'こ', 'の', '号']

/-- 区分の ID の欄のうち、範囲の単位を決めるもの (範囲・条、範囲・条・項、範囲・条・項・号) -/
def scopeFields (us : List TextUnit) (u : Nat) : ScopeLevel → List (List Char)
  | .art => (fields us u).take 3
  | .para => (fields us u).take 4
  | .item => (fields us u).take 5

/-! ## 証拠 -/

inductive Evidence where
  /-- パイロットの形 (参照切れ・括弧・廃止名・期限・読解の引用・読替え元の文言が無い) -/
  | fault (f : Fault)
  /-- 区分 `u` (木 `t` の条 `art`・項 `pn`・号 `ik` にある) の位置 `off` の相対参照の語に、指す相手が無い -/
  | relGap (u off : Nat) (t : Tree) (art : List Nat) (pn : Nat) (ik : List Nat) (r : RelUnit) (need : Option Nat)
  /-- 区分 `u` の位置 `off` の「前条…」「次条…」が指す隣の条が削除されている。区分は木 `t` の `ai` 番目の条 `art` にある -/
  | relDeleted (u off : Nat) (raw : List Char) (t : Tree) (ai : Nat) (art : List Nat) (next : Bool)
  /-- 区分 `u` の位置 `off` から、「第」の無い条番号 `raw` (「三十六条第一項」など) が始まる -/
  | noDai (u off : Nat) (raw : List Char)
  /-- 区分 `u` の位置 `off` で、語 `w` が続けて二度書かれている -/
  | repeated (u off : Nat) (w : List Char)
  /-- 区分 `u` の位置 `off` に「name（num」(num は「…号」で終わる法令番号) があり、num の法令の題名 `title` で
  name の部分が終わっていない。題名と番号の組は生成器が法令 XML から取る (信頼の前提) -/
  | cite (u off : Nat) (name num title : List Char)
  /-- 区分 `du` の位置 `doff` で「以下この条 (項・号) において「term」という」と範囲を限って定義した語 `term` が、
  範囲の外の区分 `u` の位置 `off` で使われている -/
  | scopeLeak (u off : Nat) (term : List Char) (du doff : Nat) (lv : ScopeLevel)

def ofMarker : List Char := ['に', 'お', 'い', 'て']

def Evidence.check (us : List TextUnit) : Evidence → Bool
  | .fault f => f.check us
  | .relGap u off t art pn ik r need =>
    occursAt (unitText us u) off (relWord need r) &&
      unitAt us u art pn (if r == .item then some ik else none) && relGapHolds t art pn ik r need
  | .relDeleted u off raw t ai art next =>
    occursAt (unitText us u) off raw && raw.take 2 == [if next then '次' else '前', '条'] &&
      fieldAt us u 1 == ['m', 'a', 'i', 'n'] && fieldAt us u 2 == numStr art &&
      (match t[ai]? with
       | some a => covers a.lo a.hi art && !a.del
       | none => false) &&
      (match neighbor t ai next with
       | some b => b.del
       | none => false)
  | .noDai u off raw =>
    occursAt (unitText us u) off raw && (raw.head?.map isKanjiNum).getD false &&
      (raw.dropWhile isKanjiNum).head? == some '条' &&
      (off == 0 || (match (unitText us u)[off - 1]? with
                    | some c => c != '第' && !isKanjiNum c
                    | none => false))
  | .repeated u off w => !w.isEmpty && occursAt (unitText us u) off (w ++ w)
  | .cite u off name num title =>
    (num.getLast? == some '号') && !title.isEmpty && occursAt (unitText us u) off (name ++ ['（'] ++ num) &&
      !endsWith ((unitText us u).take (off + name.length)) title
  | .scopeLeak u off term du doff lv =>
    !term.isEmpty && occursAt (unitText us u) off term &&
      decide (lv.phrase.length + ofMarker.length ≤ doff) &&
      occursAt (unitText us du) (doff - (lv.phrase.length + ofMarker.length))
        (lv.phrase ++ ofMarker ++ ['「'] ++ term ++ ['」', 'と', 'い', 'う']) &&
      fieldAt us u 0 == fieldAt us du 0 && scopeFields us u lv != scopeFields us du lv

/-! ## 健全性 -/

theorem relGap_sound {us u off t art pn ik r need}
    (h : (Evidence.relGap u off t art pn ik r need).check us = true) :
    occursAt (unitText us u) off (relWord need r) = true ∧ relGapHolds t art pn ik r need = true := by
  simp only [Evidence.check, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.2⟩

theorem relDeleted_sound {us u off raw t ai art next}
    (h : (Evidence.relDeleted u off raw t ai art next).check us = true) :
    occursAt (unitText us u) off raw = true ∧
      (∃ a, t[ai]? = some a ∧ covers a.lo a.hi art = true ∧ a.del = false) ∧
      (∃ b, neighbor t ai next = some b ∧ b.del = true) := by
  simp only [Evidence.check, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨h1, _⟩, _⟩, _⟩, h2⟩, h3⟩ := h
  refine ⟨h1, ?_, ?_⟩
  · split at h2
    · rename_i a ha
      simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at h2
      exact ⟨a, ha, h2.1, h2.2⟩
    · simp at h2
  · split at h3
    · rename_i b hb
      exact ⟨b, hb, h3⟩
    · simp at h3

theorem noDai_sound {us u off raw}
    (h : (Evidence.noDai u off raw).check us = true) :
    occursAt (unitText us u) off raw = true ∧ (raw.dropWhile isKanjiNum).head? = some '条' ∧
      (off = 0 ∨ ∃ c, (unitText us u)[off - 1]? = some c ∧ c ≠ '第' ∧ isKanjiNum c = false) := by
  simp only [Evidence.check, Bool.and_eq_true, beq_iff_eq, Bool.or_eq_true] at h
  obtain ⟨⟨⟨h1, _⟩, h2⟩, h3⟩ := h
  refine ⟨h1, h2, ?_⟩
  rcases h3 with h3 | h3
  · exact Or.inl h3
  · right
    split at h3
    · rename_i c hc
      simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, Bool.not_eq_eq_eq_not, Bool.not_true] at h3
      exact ⟨c, hc, h3.1, h3.2⟩
    · simp at h3

theorem repeated_sound {us u off w}
    (h : (Evidence.repeated u off w).check us = true) :
    w ≠ [] ∧ occursAt (unitText us u) off (w ++ w) = true := by
  simp only [Evidence.check, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    List.isEmpty_eq_false_iff] at h
  exact h

theorem cite_sound {us u off name num title}
    (h : (Evidence.cite u off name num title).check us = true) :
    occursAt (unitText us u) off (name ++ ['（'] ++ num) = true ∧
      endsWith ((unitText us u).take (off + name.length)) title = false := by
  simp only [Evidence.check, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at h
  exact ⟨h.1.2, h.2⟩

theorem scopeLeak_sound {us u off term du doff lv}
    (h : (Evidence.scopeLeak u off term du doff lv).check us = true) :
    occursAt (unitText us u) off term = true ∧
      occursAt (unitText us du) (doff - (lv.phrase.length + ofMarker.length))
        (lv.phrase ++ ofMarker ++ ['「'] ++ term ++ ['」', 'と', 'い', 'う']) = true ∧
      fieldAt us u 0 = fieldAt us du 0 ∧ scopeFields us u lv ≠ scopeFields us du lv := by
  simp only [Evidence.check, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨_, h1⟩, _⟩, h2⟩, h3⟩, h4⟩ := h
  exact ⟨h1, h2, h3, h4⟩

end JpLaw.Full
