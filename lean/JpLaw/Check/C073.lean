import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D035
import JpLaw.Data.D036
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 環境影響評価法施行規則 10条2項: 「第十七条第四項」 → 環境影響評価法 -/
theorem fail_410M50000002037_c746e65c : resolve T_409AC0000000081 ⟨[17], some 4, none⟩ = .missingPara := by decide +kernel
/-- 環境影響評価法施行規則 16条4項: 「第二項」 → 環境影響評価法施行規則 -/
theorem fail_410M50000002037_335f31d7 : resolve T_410M50000002037 ⟨[1,6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 環境影響評価法施行規則 17条4項: 「第四号」 → 環境影響評価法施行規則 -/
theorem fail_410M50000002037_c0107297 : resolve T_410M50000002037 ⟨[1,6], some 2, some [4]⟩ = .missingPara := by decide +kernel
/-- 環境影響評価法施行規則 20条1項: 「同項第一号」 → 環境影響評価法施行規則 -/
theorem fail_410M50000002037_b35d715e : resolve T_410M50000002037 ⟨[19], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方財政法第三十三条の五第二項第一号イ及びロ並びに第二号の額の算定に関する省令 1条1項: 「第三十三条の五第二項第一号」 → 地方財政法 -/
theorem fail_410M50000008028_70a167d4 : resolve T_323AC0000000109 ⟨[33,5], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地方財政法第三十三条の五第二項第一号イ及びロ並びに第二号の額の算定に関する省令 3条1項: 「第三十三条の五第二項第二号」 → 地方財政法 -/
theorem fail_410M50000008028_192a24bc : resolve T_323AC0000000109 ⟨[33,5], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 5条2項: 「第一項第五号」 → 外国為替の取引等の報告に関する省令 -/
theorem fail_410M50000040029_ff3bd7c7 : resolve T_410M50000040029 ⟨[5], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 14条3項: 「附則第五条第二号」 → 外国為替の取引等の報告に関する省令 -/
theorem fail_410M50000040029_ec6f7125 : resolve S_410M50000040029 ⟨[5], none, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 14条3項: 「附則第六条」 → 外国為替の取引等の報告に関する省令 -/
theorem fail_410M50000040029_91e81adc : resolve S_410M50000040029 ⟨[6], none, none⟩ = .deletedArticle := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 21条1項: 「同項第三号」 → 金融商品取引法 -/
theorem fail_410M50000040029_392e0c17 : resolve T_323AC0000000025 ⟨[2], some 30, some [3]⟩ = .missingItem := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 22条5項: 「第二項」 → 外国為替の取引等の報告に関する省令 -/
theorem fail_410M50000040029_13c6e673 : resolve T_410M50000040029 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 1条1項: 「第六条第一項」 → 外国為替の取引等の報告に関する省令 -/
theorem fail_410M50000040029_6f028ff5 : resolve T_410M50000040029 ⟨[6], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 外国為替の取引等の報告に関する省令 1条1項: 「第二項」 → 外国為替の取引等の報告に関する省令 -/
theorem fail_410M50000040029_b3cb7d68 : resolve T_410M50000040029 ⟨[6], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 感染症の予防及び感染症の患者に対する医療に関する法律施行規則 31_32条4項: 「同項第一号」 → 感染症の予防及び感染症の患者に対する医療に関する法律施行規則 -/
theorem fail_410M50000100099_1c20221e : resolve T_410M50000100099 ⟨[31,35], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 種苗法施行規則 11_2条3項: 「第十五条の二第四項」 → 種苗法 -/
theorem fail_410M50000200083_398fa14a : resolve T_410AC0000000083 ⟨[15,2], some 4, none⟩ = .missingPara := by decide +kernel
/-- 種苗法施行規則 18_3条1項: 「第三十五条の三第三項」 → 種苗法 -/
theorem fail_410M50000200083_0e5b3c3d : resolve T_410AC0000000083 ⟨[35,3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 種苗法施行規則 18_3条4項: 「第三十五条の三第二項」 → 種苗法 -/
theorem fail_410M50000200083_26eb2581 : resolve T_410AC0000000083 ⟨[35,3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 貿易関係貿易外取引等に関する省令 1条3項: 「第三条」 → 貿易関係貿易外取引等に関する省令 -/
theorem fail_410M50000400008_76460d37 : resolve T_410M50000400008 ⟨[3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 貿易関係貿易外取引等に関する省令 2条4項: 「第四項」 → 貿易関係貿易外取引等に関する省令 -/
theorem fail_410M50000400008_ca2e35a4 : resolve T_410M50000400008 ⟨[1], some 4, none⟩ = .missingPara := by decide +kernel

end JpLaw