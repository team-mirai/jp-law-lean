import JpLaw.Basic
import JpLaw.Data.D040
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 運転免許取得者等教育の認定に関する規則 4条1項: 「第百八条の三十二の二第一項第三号」 → 運転免許取得者等教育の認定に関する規則 -/
theorem fail_412M50400000004_e2159b68 : resolve T_412M50400000004 ⟨[108,32,2], some 1, some [3]⟩ = .missingArticle := by decide +kernel
/-- 人事院規則一四―二一（株式所有により営利企業の経営に参加し得る地位にある職員の報告等） 8条1項: 「第三項」 → 人事院規則一四―二一（株式所有により営利企業の経営に参加し得る地位にある職員の報告等） -/
theorem fail_412RJNJ14021000_2b79c317 : resolve T_412RJNJ14021000 ⟨[7], some 3, none⟩ = .missingPara := by decide +kernel
/-- 社債、株式等の振替に関する法律 109条2項: 「同条第四項」 → 社債、株式等の振替に関する法律 -/
theorem fail_413AC0000000075_ee3f5483 : resolve T_413AC0000000075 ⟨[110], some 4, none⟩ = .missingPara := by decide +kernel
/-- 確定拠出年金法 3条1項: 「第一号」 → 確定拠出年金法 -/
theorem fail_413AC0000000088_e9134b82 : resolve T_413AC0000000088 ⟨[3], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 確定拠出年金法 4条3項: 「第一号」 → 確定拠出年金法 -/
theorem fail_413AC0000000088_67510cc4 : resolve T_413AC0000000088 ⟨[4], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 確定拠出年金法 4条4項: 「第一号」 → 確定拠出年金法 -/
theorem fail_413AC0000000088_77ff745b : resolve T_413AC0000000088 ⟨[4], some 4, some [1]⟩ = .missingItem := by decide +kernel
/-- 確定拠出年金法 5条2項: 「第一号」 → 確定拠出年金法 -/
theorem fail_413AC0000000088_a4f4dfa8 : resolve T_413AC0000000088 ⟨[5], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 確定拠出年金法 9条1項: 「第一号」 → 確定拠出年金法 -/
theorem fail_413AC0000000088_5a872033 : resolve T_413AC0000000088 ⟨[9], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 確定拠出年金法 46条1項: 「第一号」 → 確定拠出年金法 -/
theorem fail_413AC0000000088_18236cda : resolve T_413AC0000000088 ⟨[46], some 1, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw