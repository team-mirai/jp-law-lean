import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D006
import JpLaw.Data.D010
import JpLaw.Data.D011
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D022
import JpLaw.Data.D035
import JpLaw.Data.D037
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 排他的経済水域における海洋汚染等及び海上災害の防止に関する法律に基づく国土交通省令の適用関係の整理に関する省令 2条1項: 「第一条の八第一項第四号」 → 海洋汚染等及び海上災害の防止に関する法律施行令 -/
theorem fail_408M50000800041_8e75bc58 : resolve T_346CO0000000201 ⟨[1,8], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 排他的経済水域における海洋汚染等及び海上災害の防止に関する法律に基づく国土交通省令の適用関係の整理に関する省令 2条4項: 「第十二条第三項」 → 海洋汚染等及び海上災害の防止に関する法律施行規則 -/
theorem fail_408M50000800041_a572de40 : resolve T_346M50000800038 ⟨[12], some 3, none⟩ = .missingPara := by decide +kernel
/-- 自動車ターミナル法の一部を改正する法律の施行に伴う経過措置を定める省令 1条1項: 「第一条第二項第二号」 → 自動車ターミナル法施行規則 -/
theorem fail_408M50000800060_1d3530a7 : resolve T_334M50000800047 ⟨[1], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 日本私立学校振興・共済事業団法 38_2条1項: 「第四項」 → 独立行政法人通則法 -/
theorem fail_409AC0000000048_a01b2607 : resolve T_411AC0000000103 ⟨[8], some 4, none⟩ = .missingPara := by decide +kernel
/-- 日本国有鉄道清算事業団の債務の負担の軽減を図るために平成九年度において緊急に講ずべき特別措置に関する法律 3条1項: 「第六条」 → 日本国有鉄道清算事業団の債務の負担の軽減を図るために平成九年度において緊急に講ずべき特別措置に関する法律 -/
theorem fail_409AC0000000073_25b0978f : resolve T_409AC0000000073 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国有鉄道清算事業団の債務の負担の軽減を図るために平成九年度において緊急に講ずべき特別措置に関する法律 3条1項: 「第八条」 → 日本国有鉄道清算事業団の債務の負担の軽減を図るために平成九年度において緊急に講ずべき特別措置に関する法律 -/
theorem fail_409AC0000000073_e34f3e9d : resolve T_409AC0000000073 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法 10条1項: 「第五条第一項第二号」 → 国民年金法 -/
theorem fail_409AC0000000109_5670916f : resolve T_334AC0000000141 ⟨[5], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法 10条1項: 「第四号」 → 国民年金法 -/
theorem fail_409AC0000000109_ec5136d5 : resolve T_334AC0000000141 ⟨[5], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法 10条3項: 「第八十一条第六項」 → 厚生年金保険法 -/
theorem fail_409AC0000000109_e736346a : resolve T_329AC0000000115 ⟨[81], some 6, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行法 4条1項: 「第四十四条第一項第一号」 → 健康保険法 -/
theorem fail_409AC0000000124_57b92e16 : resolve T_211AC0000000070 ⟨[44], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行法 4条1項: 「第七条第十項」 → 介護保険法 -/
theorem fail_409AC0000000124_1228df8f : resolve T_409AC0000000123 ⟨[7], some 10, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行法 5条1項: 「第二十四条」 → 介護保険法施行法 -/
theorem fail_409AC0000000124_bcd3a338 : resolve T_409AC0000000124 ⟨[24], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行法 7条1項: 「第二十条」 → 介護保険法施行法 -/
theorem fail_409AC0000000124_a5d0e87c : resolve T_409AC0000000124 ⟨[20], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行法 7条1項: 「第七条第二十一項」 → 介護保険法 -/
theorem fail_409AC0000000124_3710665b : resolve T_409AC0000000123 ⟨[7], some 21, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行法 8条1項: 「第七条第二十二項」 → 介護保険法 -/
theorem fail_409AC0000000124_b5a8b095 : resolve T_409AC0000000123 ⟨[7], some 22, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行法 10条1項: 「第七条第二十三項」 → 介護保険法 -/
theorem fail_409AC0000000124_bb5dd002 : resolve T_409AC0000000123 ⟨[7], some 23, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行法 14条1項: 「第四十八条第二項第二号」 → 介護保険法 -/
theorem fail_409AC0000000124_b2db4d4e : resolve T_409AC0000000123 ⟨[48], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行法 -条1項: 「第三十条」 → 介護保険法施行法 -/
theorem fail_409AC0000000124_4de0984f : resolve T_409AC0000000124 ⟨[30], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第十六条の二第十二項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_7c0fc4aa : resolve T_409CO0000000008 ⟨[16,2], some 12, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第三十二条」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_899efd3e : resolve T_409CO0000000008 ⟨[32], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第四十条」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_5e1f4928 : resolve T_409CO0000000008 ⟨[40], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第四十一条」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_69f0b31b : resolve T_409CO0000000008 ⟨[41], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第四号」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_851b0d31 : resolve T_409CO0000000008 ⟨[41], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第四十二条」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_0a478843 : resolve T_409CO0000000008 ⟨[42], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第四十三条第一項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_1dbe6dea : resolve T_409CO0000000008 ⟨[43], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第四十四条第一項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_abbd1179 : resolve T_409CO0000000008 ⟨[44], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第五十七条の六」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_c67ced7a : resolve T_409CO0000000008 ⟨[57,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第五十七条の七第一項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_b2384bd6 : resolve T_409CO0000000008 ⟨[57,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第五十九条第一項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_f4780b6c : resolve T_409CO0000000008 ⟨[59], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第六十五条」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_c97b8834 : resolve T_409CO0000000008 ⟨[65], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第一号」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_8a1fbb4d : resolve T_409CO0000000008 ⟨[65], none, some [1]⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第六号」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_3a45f889 : resolve T_409CO0000000008 ⟨[65], none, some [6]⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第十三条の四」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_ae66810b : resolve T_409CO0000000008 ⟨[13,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第十六条の二第十三項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_d5dc1868 : resolve T_409CO0000000008 ⟨[16,2], some 13, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第十六項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_9fd304bd : resolve T_409CO0000000008 ⟨[16,2], some 16, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第二十六条第二項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_e08c9036 : resolve T_409CO0000000008 ⟨[26], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第五十二条の十四第一項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_28d0eed5 : resolve T_409CO0000000008 ⟨[52,14], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第五十二条の四十五の二」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_8f1fce89 : resolve T_409CO0000000008 ⟨[52,45,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 13条2項: 「第五十三条第一項第八号」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_022f49d2 : resolve T_409CO0000000008 ⟨[53], some 1, some [8]⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第九十二条の五の五」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_5c0e7f11 : resolve T_409CO0000000008 ⟨[92,5,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第九十七条の二」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_e36849d7 : resolve T_409CO0000000008 ⟨[97,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第九十八条第二項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_b44da1e1 : resolve T_409CO0000000008 ⟨[98], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第五項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_5d3ccd0d : resolve T_409CO0000000008 ⟨[98], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第十二項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_75e3a624 : resolve T_409CO0000000008 ⟨[98], some 12, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第十三項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_a8fcef92 : resolve T_409CO0000000008 ⟨[98], some 13, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 16条1項: 「第十四項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律施行令 -/
theorem fail_409CO0000000008_1262026d : resolve T_409CO0000000008 ⟨[98], some 14, none⟩ = .missingArticle := by decide +kernel
/-- 高圧ガス保安法施行令 2条2項: 「第五十八条第一項」 → 高圧ガス保安法 -/
theorem fail_409CO0000000020_67a929d0 : resolve T_326AC0000000204 ⟨[58], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条5項: 「第十一条の七の八」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_27864b65 : resolve T_409CO0000000085 ⟨[11,7,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条5項: 「第十一条の九」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_a9c8a7a4 : resolve T_409CO0000000085 ⟨[11,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条6項: 「第二十条」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_55d5f5b3 : resolve T_409CO0000000085 ⟨[20], none, none⟩ = .deletedArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条8項: 「第二項」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_e0e30f66 : resolve T_409CO0000000085 ⟨[15], some 2, none⟩ = .missingPara := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条8項: 「第四十九条」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_0c6e0229 : resolve T_409CO0000000085 ⟨[49], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条9項: 「第八十二条第一項」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_869c0fa4 : resolve T_409CO0000000085 ⟨[82], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条9項: 「第二項」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_f4b9a963 : resolve T_409CO0000000085 ⟨[82], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 23条9項: 「第八十九条第一項」 → 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_409CO0000000085_de86c523 : resolve T_409CO0000000085 ⟨[89], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 34条1項: 「第八条の十四第一項」 → 厚生年金保険法施行令 -/
theorem fail_409CO0000000085_827b03ea : resolve T_329CO0000000110 ⟨[8,14], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 34条1項: 「第二項」 → 厚生年金保険法施行令 -/
theorem fail_409CO0000000085_6819b94a : resolve T_329CO0000000110 ⟨[8,14], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 34条2項: 「第八条の十三」 → 厚生年金保険法施行令 -/
theorem fail_409CO0000000085_9694c78a : resolve T_329CO0000000110 ⟨[8,13], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 34条2項: 「第八条の十二第一項」 → 厚生年金保険法施行令 -/
theorem fail_409CO0000000085_f3c44697 : resolve T_329CO0000000110 ⟨[8,12], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 37条3項: 「第七十四条の二」 → 国家公務員共済組合法 -/
theorem fail_409CO0000000085_c4ccbca7 : resolve T_333AC0000000128 ⟨[74,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成九年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_409CO0000000187_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成九年度における旧私立学校教職員共済組合法の規定による年金等の額の改定に関する政令 3条3項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_409CO0000000188_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw