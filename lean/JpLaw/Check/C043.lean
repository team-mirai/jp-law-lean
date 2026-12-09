import JpLaw.Basic
import JpLaw.Data.D021
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 利率等の表示の年利建て移行に関する政令 21条2項: 「第二条」 → 利率等の表示の年利建て移行に関する政令 -/
theorem fail_345CO0000000048_06dd61ea : resolve T_345CO0000000048 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 利率等の表示の年利建て移行に関する政令 21条2項: 「第十四条」 → 利率等の表示の年利建て移行に関する政令 -/
theorem fail_345CO0000000048_bda68c1f : resolve T_345CO0000000048 ⟨[14], none, none⟩ = .missingArticle := by decide +kernel
/-- 利率等の表示の年利建て移行に関する政令 21条2項: 「第十一条」 → 利率等の表示の年利建て移行に関する政令 -/
theorem fail_345CO0000000048_b8e4bd4a : resolve T_345CO0000000048 ⟨[11], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十五年国富調査のための地方公共団体資産調査規則 1条1項: 「第八十九号」 → 昭和四十五年国富調査のための地方公共団体資産調査規則 -/
theorem fail_345M50000002029_b380a2bc : resolve T_345M50000002029 ⟨[1], some 1, some [89]⟩ = .missingItem := by decide +kernel
/-- 昭和四十五年国富調査のための家計資産調査規則 1条1項: 「第八十六号」 → 昭和四十五年国富調査のための家計資産調査規則 -/
theorem fail_345M50000002043_7d50a838 : resolve T_345M50000002043 ⟨[1], some 1, some [86]⟩ = .missingItem := by decide +kernel
/-- 著作権法施行規則 22_19条1項: 「同条第三項」 → 著作権法施行規則 -/
theorem fail_345M50000080026_1c52a044 : resolve T_345M50000080026 ⟨[23], some 3, none⟩ = .missingPara := by decide +kernel
/-- 著作権法施行規則 22_19条1項: 「同条第一項第二号」 → 著作権法施行規則 -/
theorem fail_345M50000080026_61524d76 : resolve T_345M50000080026 ⟨[23], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 林業種苗法施行規則 15条2項: 「第三号」 → 林業種苗法施行規則 -/
theorem fail_345M50010000040_af26fba7 : resolve T_345M50010000040 ⟨[14], some 2, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw