import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D008
import JpLaw.Data.D014
import JpLaw.Data.D016
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 下水道法 16条1項: 「第三十一条の五」 → 下水道法 -/
theorem fail_333AC0000000079_00cdca0b : resolve T_333AC0000000079 ⟨[31,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 下水道法 16条1項: 「第二十条の三」 → 道路法 -/
theorem fail_333AC0000000079_49eb1a9d : resolve T_327AC1000000180 ⟨[20,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法 40条12項: 「第七号」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000128_18150ae9 : resolve T_333AC0000000128 ⟨[40], some 12, some [7]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法 59条1項: 「第四十二条の二第一項」 → 健康保険法 -/
theorem fail_333AC0000000128_c25325ac : resolve T_211AC0000000070 ⟨[42,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法 59条1項: 「第八条第十四項」 → 健康保険法 -/
theorem fail_333AC0000000128_f854ac33 : resolve T_211AC0000000070 ⟨[8], some 14, none⟩ = .missingPara := by decide +kernel
/-- 国家公務員共済組合法 59条1項: 「第八条第二十六項」 → 健康保険法 -/
theorem fail_333AC0000000128_f35f342c : resolve T_211AC0000000070 ⟨[8], some 26, none⟩ = .missingPara := by decide +kernel
/-- 国家公務員共済組合法 59条1項: 「第八条の二第一項」 → 健康保険法 -/
theorem fail_333AC0000000128_afeb607d : resolve T_211AC0000000070 ⟨[8,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 2条1項: 「第八十四条」 → 恩給法 -/
theorem fail_333AC0000000129_7131cd5c : resolve T_212AC0000000048 ⟨[84], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 3_2条3項: 「第七十三条第四項」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000129_91a0b1fb : resolve T_333AC0000000128 ⟨[73], some 4, none⟩ = .missingPara := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 3_2条4項: 「第七十四条の二」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000129_c4ccbca7 : resolve T_333AC0000000128 ⟨[74,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 3_2条4項: 「第七十四条の三第二項」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000129_af1ca23c : resolve T_333AC0000000128 ⟨[74,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 3_2条4項: 「第七十四条の四」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000129_8f5120e0 : resolve T_333AC0000000128 ⟨[74,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 13_2条1項: 「第七十八条の二第四項」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000129_1be04b8c : resolve T_333AC0000000128 ⟨[78,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 13_4条1項: 「第八十九条第三項」 → 国家公務員共済組合法 -/
theorem fail_333AC0000000129_6ecc4a47 : resolve T_333AC0000000128 ⟨[89], some 3, none⟩ = .missingPara := by decide +kernel
/-- 国家公務員共済組合法の長期給付に関する施行法 -条2項: 「第四十九条第五項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_333AC0000000129_559eae97 : resolve T_333AC0000000129 ⟨[49], some 5, none⟩ = .missingPara := by decide +kernel
/-- 国民健康保険法施行法 7条1項: 「第十二条」 → 国民健康保険法 -/
theorem fail_333AC0000000193_aefcac5c : resolve T_333AC0000000192 ⟨[12], none, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法施行法 14条2項: 「第三十六条第五項」 → 国民健康保険法 -/
theorem fail_333AC0000000193_285e7708 : resolve T_333AC0000000192 ⟨[36], some 5, none⟩ = .missingPara := by decide +kernel
/-- 国民健康保険法施行法 15条1項: 「第四十三条第三項第一号」 → 健康保険法 -/
theorem fail_333AC0000000193_f756023f : resolve T_211AC0000000070 ⟨[43], some 3, some [1]⟩ = .missingPara := by decide +kernel
/-- 国民健康保険法施行法 15条1項: 「第三十七条第一項」 → 国民健康保険法 -/
theorem fail_333AC0000000193_756c96ce : resolve T_333AC0000000192 ⟨[37], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法施行法 15条2項: 「第三十九条第一項」 → 国民健康保険法 -/
theorem fail_333AC0000000193_80aa0cae : resolve T_333AC0000000192 ⟨[39], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法施行法 19条1項: 「第三十七条第三項」 → 国民健康保険法 -/
theorem fail_333AC0000000193_22cd5037 : resolve T_333AC0000000192 ⟨[37], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法施行法 20条1項: 「第四十八条」 → 国民健康保険法 -/
theorem fail_333AC0000000193_222be10c : resolve T_333AC0000000192 ⟨[48], none, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法施行法 46条2項: 「第百九条第四項」 → 国民健康保険法 -/
theorem fail_333AC0000000193_8e318b0b : resolve T_333AC0000000192 ⟨[109], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法施行法 -条1項: 「第五十二条」 → 国民健康保険法施行法 -/
theorem fail_333AC0000000193_faa12566 : resolve T_333AC0000000193 ⟨[52], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法施行令 18条4項: 「第五条第一項第二号」 → 国家公務員共済組合法 -/
theorem fail_333CO0000000207_47809c8e : resolve T_333AC0000000128 ⟨[5], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法施行令 47条1項: 「第二条の五第一項第二号」 → 地方公務員等共済組合法 -/
theorem fail_333CO0000000207_3a1a9a28 : resolve T_337AC0000000152 ⟨[2,5], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 国民健康保険法施行令 28_5条1項: 「第九十二条第三項」 → 国民健康保険法 -/
theorem fail_333CO0000000362_90436641 : resolve T_333AC0000000192 ⟨[92], some 3, none⟩ = .missingPara := by decide +kernel

end JpLaw