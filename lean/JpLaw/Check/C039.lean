import JpLaw.Basic
import JpLaw.Data.D004
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D019
import JpLaw.Data.D024
import JpLaw.Data.D035
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 一般高圧ガス保安規則 101条1項: 「第二条第三項第四号」 → 高圧ガス保安法施行令 -/
theorem fail_341M50000400053_8701a1d0 : resolve T_409CO0000000020 ⟨[2], some 3, some [4]⟩ = .missingItem := by decide +kernel
/-- 労働施策の総合的な推進並びに労働者の雇用の安定及び職業生活の充実等に関する法律施行規則 6_2条1項: 「第二十三条第三項」 → 雇用保険法 -/
theorem fail_341M50002000023_52b11cf6 : resolve T_349AC0000000116 ⟨[23], some 3, none⟩ = .missingPara := by decide +kernel
/-- 入会林野等に係る権利関係の近代化の助長に関する法律施行規則 17条1項: 「第二十条」 → 入会林野等に係る権利関係の近代化の助長に関する法律施行規則 -/
theorem fail_341M50010000043_1b7dfa10 : resolve T_341M50010000043 ⟨[20], none, none⟩ = .missingArticle := by decide +kernel
/-- 漁業協同組合合併促進法 3条1項: 「第六条第二項」 → 漁業法 -/
theorem fail_342AC0000000078_0a839aab : resolve T_324AC0000000267 ⟨[6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 漁業協同組合合併促進法 3条1項: 「同条第五項第一号」 → 漁業法 -/
theorem fail_342AC0000000078_af5cda05 : resolve T_324AC0000000267 ⟨[6], some 5, some [1]⟩ = .missingPara := by decide +kernel
/-- 漁業協同組合合併促進法 6条1項: 「第八条第七項」 → 漁業法 -/
theorem fail_342AC0000000078_8bd35ec6 : resolve T_324AC0000000267 ⟨[8], some 7, none⟩ = .missingPara := by decide +kernel
/-- 近畿圏の保全区域の整備に関する法律 9条4項: 「第六項」 → 近畿圏の保全区域の整備に関する法律 -/
theorem fail_342AC0000000103_c926636f : resolve T_342AC0000000103 ⟨[8], some 6, none⟩ = .missingPara := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 3条1項: 「第百十六条第五項」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_2f577d1a : resolve T_333AC0000000128 ⟨[116], some 5, none⟩ = .missingPara := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4条1項: 「第二条第一項第十九号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_15997ff4 : resolve T_333AC0000000129 ⟨[2], some 1, some [19]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4条1項: 「同項第十七号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_a90d4f0b : resolve T_333AC0000000129 ⟨[2], some 1, some [17]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4条1項: 「第十八号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_75478ac9 : resolve T_333AC0000000129 ⟨[2], some 1, some [18]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4条5項: 「第五十一条の三第一項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_49735872 : resolve T_333AC0000000129 ⟨[51,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4条5項: 「同項第十七号の二」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_19de0bec : resolve T_333AC0000000129 ⟨[2], some 1, some [17,2]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4_9条2項: 「第八十八条の五」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_6c00ee39 : resolve T_333AC0000000128 ⟨[88,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4_10条6項: 「第三項」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_cbee2fd4 : resolve T_333AC0000000128 ⟨[88,5], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 4_10条6項: 「第四項」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_e883444c : resolve T_333AC0000000128 ⟨[88,5], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 5_5条6項: 「第五十一条の五第一項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_9d4d380c : resolve T_333AC0000000129 ⟨[51,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 7条6項: 「第五十一条の四第三号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_8c59a4ac : resolve T_333AC0000000129 ⟨[51,4], none, some [3]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 10条4項: 「第九十二条の二」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_eb91954c : resolve T_333AC0000000128 ⟨[92,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 10_2条7項: 「第五項」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_6f7942db : resolve T_333AC0000000128 ⟨[88,5], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 10_7条3項: 「第四十八条の四」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_1aca0dc9 : resolve T_333AC0000000129 ⟨[48,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 10_7条5項: 「第五十一条の四第二号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_72b2c45f : resolve T_333AC0000000129 ⟨[51,4], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 10_8条1項: 「第五十一条の十一第一号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_0341a872 : resolve T_333AC0000000129 ⟨[51,11], none, some [1]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 10_8条1項: 「同条第二号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_dc16ff7e : resolve T_333AC0000000129 ⟨[51,11], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 11条3項: 「第七十九条の二第五項」 → 国家公務員共済組合法 -/
theorem fail_342AC0000000104_0aaf14ce : resolve T_333AC0000000128 ⟨[79,2], some 5, none⟩ = .missingPara := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 11条4項: 「第五十一条の五」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_8feb73a4 : resolve T_333AC0000000129 ⟨[51,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 11条5項: 「第五十一条の五第二項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_47522b37 : resolve T_333AC0000000129 ⟨[51,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 15_8条1項: 「第五十一条の十一第五号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_97802ca8 : resolve T_333AC0000000129 ⟨[51,11], none, some [5]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における国家公務員等共済組合等からの年金の額の改定に関する法律 17条1項: 「第十一条第一項第四号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_342AC0000000104_13400bf7 : resolve T_333AC0000000129 ⟨[11], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 1条3項: 「第十一条第一項第一号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_f7edbd9c : resolve T_337AC0000000153 ⟨[11], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 1条3項: 「第四号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_b630ce1d : resolve T_337AC0000000153 ⟨[11], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 1条6項: 「第百三十二条」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_73680a95 : resolve T_337AC0000000153 ⟨[132], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 1条6項: 「第百八条」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_1af50cca : resolve T_337AC0000000153 ⟨[108], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 2_3条8項: 「第百三十二条の三第一項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_46cea3c3 : resolve T_337AC0000000153 ⟨[132,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 2_7条2項: 「第九十三条の五」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_5113398f : resolve T_337AC0000000152 ⟨[93,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 6_2条1項: 「第五十七条第三項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_de80c266 : resolve T_337AC0000000153 ⟨[57], some 3, none⟩ = .missingPara := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 6_2条6項: 「第三項」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_04196fe4 : resolve T_337AC0000000152 ⟨[93,5], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 6_2条10項: 「第九十七条の二」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_924a9665 : resolve T_337AC0000000152 ⟨[97,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 6_8条5項: 「第百四十四条の四第一項」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_f4e09c61 : resolve T_337AC0000000152 ⟨[144,4], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 7条3項: 「第八十二条第五項」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_f293f170 : resolve T_337AC0000000152 ⟨[82], some 5, none⟩ = .missingPara := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 7条5項: 「第二項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_75c2993e : resolve T_337AC0000000153 ⟨[132,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第十一条第一項第五号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_93bd7e59 : resolve T_337AC0000000153 ⟨[11], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第六十八条第一項第二号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_0c725e85 : resolve T_337AC0000000153 ⟨[68], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第九十条第一項第二号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_6050f659 : resolve T_337AC0000000153 ⟨[90], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第百十一条第一項第二号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_46222436 : resolve T_337AC0000000153 ⟨[111], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第百三十二条の十五第一項第四号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_342AC0000000105_895630bc : resolve T_337AC0000000153 ⟨[132,15], some 1, some [4]⟩ = .missingArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第六項」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_f645d4d2 : resolve T_337AC0000000152 ⟨[142], some 6, none⟩ = .missingPara := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第百四十四条の十第三項第一号」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_41675614 : resolve T_337AC0000000152 ⟨[144,10], some 3, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 昭和四十二年度以後における地方公務員等共済組合法の年金の額の改定等に関する法律 12条1項: 「第四項第一号」 → 地方公務員等共済組合法 -/
theorem fail_342AC0000000105_8f023fb5 : resolve T_337AC0000000152 ⟨[144,10], some 4, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 液化石油ガスの保安の確保及び取引の適正化に関する法律 4条1項: 「第三十七条第二項」 → 液化石油ガスの保安の確保及び取引の適正化に関する法律 -/
theorem fail_342AC0000000149_26d2fae1 : resolve T_342AC0000000149 ⟨[37], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw