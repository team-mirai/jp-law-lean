import JpLaw.Basic
import JpLaw.Data.D061
import JpLaw.Data.D066
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 産業競争力強化法施行規則 23条1項: 「第三十三条の七第四号」 → 産業競争力強化法施行令 -/
theorem fail_430M60001FCA001_c28ec5b0 : resolve T_426CO0000000013 ⟨[33,7], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 産業競争力強化法施行規則 23条1項: 「同条第五号」 → 産業競争力強化法施行令 -/
theorem fail_430M60001FCA001_df506f8d : resolve T_426CO0000000013 ⟨[33,7], none, some [5]⟩ = .missingArticle := by decide +kernel
/-- 産業競争力強化法施行規則 23条1項: 「第三十三条の八」 → 産業競争力強化法施行令 -/
theorem fail_430M60001FCA001_74a46ba0 : resolve T_426CO0000000013 ⟨[33,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 産業競争力強化法施行規則 3条1項: 「第三十七条の十一」 → 産業競争力強化法施行規則 -/
theorem fail_430M60001FCA001_b48c6fba : resolve T_430M60001FCA001 ⟨[37,11], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 7条2項: 「第百八十五条」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_e9447629 : resolve T_431CO0000000072 ⟨[185], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 7条2項: 「第百八十七条」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_fa8c05d8 : resolve T_431CO0000000072 ⟨[187], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 7条2項: 「第三項」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_7063c57a : resolve T_431CO0000000072 ⟨[9], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 30条1項: 「第三項」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_b3c1d56a : resolve T_431CO0000000072 ⟨[42], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 30条1項: 「第四十五条第三項」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_b32a44f4 : resolve T_431CO0000000072 ⟨[45], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 30条1項: 「第四十六条第三項」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_bd24e6df : resolve T_431CO0000000072 ⟨[46], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 30条1項: 「第四十七条第三項」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_0c68bda8 : resolve T_431CO0000000072 ⟨[47], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定複合観光施設区域整備法施行令 30条1項: 「第四十八条第六項」 → 特定複合観光施設区域整備法施行令 -/
theorem fail_431CO0000000072_add55897 : resolve T_431CO0000000072 ⟨[48], some 6, none⟩ = .missingPara := by decide +kernel
/-- 厚生年金保険制度及び農林漁業団体職員共済組合制度の統合を図るための農林漁業団体職員共済組合法等を廃止する等の法律の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 18条1項: 「第一条」 → 厚生年金保険制度及び農林漁業団体職員共済組合制度の統合を図るための農林漁業団体職員共済組合法等を廃止する等の法律の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_431CO0000000146_437ccc25 : resolve T_431CO0000000146 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw