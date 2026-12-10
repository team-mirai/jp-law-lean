import JpLaw.Basic
import JpLaw.Data.D027
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- エネルギーの使用の合理化及び非化石エネルギーへの転換等に関する法律施行規則 -条3項: 「第五条第一号」 → エネルギーの使用の合理化及び非化石エネルギーへの転換等に関する法律施行規則 -/
theorem fail_354M50000400074_543327e6 : resolve T_354M50000400074 ⟨[5], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 外国為替令 21条1項: 「第五十五条の五」 → 外国為替令 -/
theorem fail_355CO0000000260_8e6ceb09 : resolve T_355CO0000000260 ⟨[55,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 外国為替令 21条1項: 「第五十五条の六」 → 外国為替令 -/
theorem fail_355CO0000000260_7488647f : resolve T_355CO0000000260 ⟨[55,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 外国為替令 26条1項: 「第五十五条の二」 → 外国為替令 -/
theorem fail_355CO0000000260_b4c7db23 : resolve T_355CO0000000260 ⟨[55,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 対内直接投資等に関する政令 9条1項: 「第五十五条の五」 → 対内直接投資等に関する政令 -/
theorem fail_355CO0000000261_ff3cb663 : resolve T_355CO0000000261 ⟨[55,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 対内直接投資等に関する政令 9条1項: 「第五十五条の六」 → 対内直接投資等に関する政令 -/
theorem fail_355CO0000000261_e4cdfaf6 : resolve T_355CO0000000261 ⟨[55,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 対内直接投資等に関する政令 9条1項: 「第五十五条の八」 → 対内直接投資等に関する政令 -/
theorem fail_355CO0000000261_4a613b20 : resolve T_355CO0000000261 ⟨[55,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 外国為替に関する省令 8条1項: 「第四号」 → 外国為替に関する省令 -/
theorem fail_355M50000040044_96b7697d : resolve T_355M50000040044 ⟨[8], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 経済産業省特定業種石油等消費統計調査規則 4条1項: 「第九号」 → 経済産業省特定業種石油等消費統計調査規則 -/
theorem fail_355M50000400030_d913df44 : resolve T_355M50000400030 ⟨[4], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 経済産業省特定業種石油等消費統計調査規則 -条2項: 「第五条第二項」 → 経済産業省特定業種石油等消費統計調査規則 -/
theorem fail_355M50000400030_d24735a8 : resolve T_355M50000400030 ⟨[5], some 2, none⟩ = .missingPara := by decide +kernel
/-- 船舶防火構造規則 27_4条2項: 「第八条第二項第一号」 → 船舶防火構造規則 -/
theorem fail_355M50000800011_492a2678 : resolve T_355M50000800011 ⟨[8], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 船舶防火構造規則 27_4条2項: 「第三号」 → 船舶防火構造規則 -/
theorem fail_355M50000800011_ac4ebf1e : resolve T_355M50000800011 ⟨[8], some 2, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw