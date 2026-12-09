import JpLaw.Basic
import JpLaw.Data.D021
import JpLaw.Data.D040
import JpLaw.Data.D043
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 廃棄物の処理及び清掃に関する法律施行令の一部を改正する政令附則第二条第三項の規定による届出に関する省令 -条1項: 「第十四条第三項第二号」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_413M60001000004_35ddc508 : resolve T_345AC0000000137 ⟨[14], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 9条3項: 「同項第一号」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_413M60001000023_a9d0fc59 : resolve T_345AC0000000137 ⟨[12,5], some 4, some [1]⟩ = .missingItem := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 9条3項: 「第二号」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_413M60001000023_31b9bbf3 : resolve T_345AC0000000137 ⟨[12,5], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 34条1項: 「同条第二項第二号」 → ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法 -/
theorem fail_413M60001000023_471e8c0b : resolve T_413AC0000000065 ⟨[10], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 38条1項: 「第九号」 → ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 -/
theorem fail_413M60001000023_2bdd6cd2 : resolve T_413M60001000023 ⟨[38], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 2条1項: 「同条第二項」 → ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 -/
theorem fail_413M60001000023_339469b5 : resolve T_413M60001000023 ⟨[5], some 2, none⟩ = .missingPara := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 2条1項: 「第三号」 → ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 -/
theorem fail_413M60001000023_2dcaf23d : resolve T_413M60001000023 ⟨[5], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 2条1項: 「第三項」 → ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 -/
theorem fail_413M60001000023_32f7bcdc : resolve T_413M60001000023 ⟨[5], some 3, none⟩ = .missingPara := by decide +kernel
/-- ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 2条1項: 「第五項」 → ポリ塩化ビフェニル廃棄物の適正な処理の推進に関する特別措置法施行規則 -/
theorem fail_413M60001000023_6976411b : resolve T_413M60001000023 ⟨[5], some 5, none⟩ = .missingPara := by decide +kernel
/-- 使用済自動車の再資源化等に関する法律 62条1項: 「第三十二条の三第七項」 → 使用済自動車の再資源化等に関する法律 -/
theorem fail_414AC0000000087_fadb8865 : resolve T_414AC0000000087 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 使用済自動車の再資源化等に関する法律 62条1項: 「第三十二条の十一第一項」 → 使用済自動車の再資源化等に関する法律 -/
theorem fail_414AC0000000087_b0bdc76d : resolve T_414AC0000000087 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構法 12_2条1項: 「第二条第七項」 → 独立行政法人エネルギー・金属鉱物資源機構法 -/
theorem fail_414AC0000000094_57379132 : resolve T_414AC0000000094 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構法 4条6項: 「第二十条の十一第一項」 → 独立行政法人エネルギー・金属鉱物資源機構法 -/
theorem fail_414AC0000000094_8e81cfae : resolve T_414AC0000000094 ⟨[20,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構法 4条6項: 「第二十条の十三第一項」 → 独立行政法人エネルギー・金属鉱物資源機構法 -/
theorem fail_414AC0000000094_58b25116 : resolve T_414AC0000000094 ⟨[20,13], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構法 4条6項: 「第二十条の十四第一項」 → 独立行政法人エネルギー・金属鉱物資源機構法 -/
theorem fail_414AC0000000094_c6721246 : resolve T_414AC0000000094 ⟨[20,14], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 民間事業者による信書の送達に関する法律 1条1項: 「第一号」 → 民間事業者による信書の送達に関する法律 -/
theorem fail_414AC0000000099_feaba61c : resolve T_414AC0000000099 ⟨[37], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人農畜産業振興機構法 17条1項: 「第二条第七項」 → 独立行政法人農畜産業振興機構法 -/
theorem fail_414AC0000000126_96339d59 : resolve T_414AC0000000126 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人農畜産業振興機構法 17条1項: 「第二十三条」 → 独立行政法人農畜産業振興機構法 -/
theorem fail_414AC0000000126_859c5dd3 : resolve T_414AC0000000126 ⟨[23], none, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人農畜産業振興機構法 17条1項: 「第二十五条第一項」 → 独立行政法人農畜産業振興機構法 -/
theorem fail_414AC0000000126_339f4e58 : resolve T_414AC0000000126 ⟨[25], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人農畜産業振興機構法 17条1項: 「第二項」 → 独立行政法人農畜産業振興機構法 -/
theorem fail_414AC0000000126_8853c181 : resolve T_414AC0000000126 ⟨[25], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人国際協力機構法 37条1項: 「第二条第七項」 → 独立行政法人国際協力機構法 -/
theorem fail_414AC0000000136_8f930169 : resolve T_414AC0000000136 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人国際交流基金法 13条1項: 「第二条第七項」 → 独立行政法人国際交流基金法 -/
theorem fail_414AC0000000137_d7f73fa8 : resolve T_414AC0000000137 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 法科大学院の教育と司法試験等との連携等に関する法律 1条1項: 「第五条第二項」 → 法科大学院の教育と司法試験等との連携等に関する法律 -/
theorem fail_414AC0000000139_c8881bbe : resolve T_414AC0000000139 ⟨[5], some 2, none⟩ = .missingPara := by decide +kernel
/-- 法科大学院の教育と司法試験等との連携等に関する法律 1条1項: 「第四項」 → 法科大学院の教育と司法試験等との連携等に関する法律 -/
theorem fail_414AC0000000139_9553cccc : resolve T_414AC0000000139 ⟨[5], some 4, none⟩ = .missingPara := by decide +kernel
/-- 法科大学院の教育と司法試験等との連携等に関する法律 1条1項: 「第五項」 → 法科大学院の教育と司法試験等との連携等に関する法律 -/
theorem fail_414AC0000000139_83fd6c83 : resolve T_414AC0000000139 ⟨[5], some 5, none⟩ = .missingPara := by decide +kernel
/-- 国立研究開発法人新エネルギー・産業技術総合開発機構法 18条1項: 「第二条第七項」 → 国立研究開発法人新エネルギー・産業技術総合開発機構法 -/
theorem fail_414AC0000000145_a9727c05 : resolve T_414AC0000000145 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人中小企業基盤整備機構法 16条1項: 「第二条第七項」 → 独立行政法人中小企業基盤整備機構法 -/
theorem fail_414AC0000000147_4f9d3a55 : resolve T_414AC0000000147 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel

end JpLaw