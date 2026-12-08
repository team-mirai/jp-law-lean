import JpLaw.Basic
import JpLaw.Data.D012
open JpLaw
-- fix 8: a missing source article makes the new next-article claim false; the old form was true
example : ((artIndex T_331M50000800076 [9999]).any (fun i => i + 1 == T_331M50000800076.length)) = false := by decide +kernel
def oneArt : Tree := [⟨[1],[1],false,[⟨1,1,false,[]⟩]⟩]
example : ((artIndex oneArt [9999]).getD 0 + 1 = oneArt.length) := by decide +kernel
example : ((artIndex oneArt [9999]).any (fun i => i + 1 == oneArt.length)) = false := by decide +kernel
-- fix 6: a range node 1:2 before article 3 covers two article numbers
def rng : Tree := [⟨[1],[2],true,[⟨1,1,true,[]⟩]⟩, ⟨[3],[3],false,[⟨1,1,false,[⟨[1],[2],true⟩, ⟨[3],[3],false⟩]⟩]⟩]
example : artsBefore rng [3] = some 2 := by decide +kernel
example : itemsBefore rng [3] 1 [3] = some 2 := by decide +kernel
-- fix 7: omitted paragraph, item 2 exists only as a deleted item in paragraph 2
def omitT : Tree := [⟨[1],[1],false,[⟨1,1,false,[⟨[1],[1],false⟩]⟩, ⟨2,2,false,[⟨[1],[1],false⟩, ⟨[2],[2],true⟩]⟩]⟩]
example : resolve omitT ⟨[1], none, some [2]⟩ = .deletedItem := by decide +kernel
example : resolve omitT ⟨[1], none, some [1]⟩ = .ok := by decide +kernel
