import JpLaw.Pilot.Kernel

/-!
# 全法令の実在の証明 (カーネル検査版) の共通部分

`JpLaw.Full.R*` の定理は、どれも `xs.all Ref.checkTarget = true` の形で、`decide +kernel` で示す。
ここでは、その形の定理から、参照ごとの意味 (`Present`: 番号どおりの条・項・号が削除されずに木の中にある) を取り出す。
-/

namespace JpLaw.Full
open JpLaw JpLaw.Pilot

/-- 参照 1 件の健全性: 位置の照合に通れば、参照先は削除されずに木の中にある -/
theorem Ref.checkTarget_sound {r : Ref} (h : r.checkTarget = true) : Present r.t r.k :=
  holdsAt_sound h

/-- 定理の形 (`xs.all Ref.checkTarget = true`) の健全性: 束の中のどの参照も、参照先が実在する -/
theorem refs_sound {xs : List Ref} (h : xs.all Ref.checkTarget = true) : ∀ r ∈ xs, Present r.t r.k := by
  intro r hr
  exact holdsAt_sound (List.all_eq_true.mp h r hr)

end JpLaw.Full
