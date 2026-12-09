import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D006
import JpLaw.Data.D007
import JpLaw.Data.D023
import JpLaw.Data.D030
import JpLaw.Data.D039
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 専用鉄道の施設の技術上の基準を定める省令 -条2項: 「第三条」 → 専用鉄道の施設の技術上の基準を定める省令 -/
theorem fail_362M50000800017_7e98b3be : resolve T_362M50000800017 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法の施行に伴う経過措置等に関する省令 8条1項: 「第三条第二項第一号」 → 道路運送法 -/
theorem fail_362M50000800028_b4926568 : resolve T_326AC0000000183 ⟨[3], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 日本国有鉄道改革法等施行法の施行に伴う経過措置等に関する省令 8条1項: 「第三条第二項第二号」 → 道路運送法 -/
theorem fail_362M50000800028_086b2bec : resolve T_326AC0000000183 ⟨[3], some 2, some [2]⟩ = .missingPara := by decide +kernel
/-- 日本国有鉄道改革法等施行法の施行に伴う経過措置等に関する省令 9条1項: 「第三十条第一項」 → 道路運送法施行規則 -/
theorem fail_362M50000800028_85a06371 : resolve T_326M50000800075 ⟨[30], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法の施行に伴う経過措置等に関する省令 12条1項: 「第二条第一項第七号」 → 海上運送法施行規則 -/
theorem fail_362M50000800028_a40ab40a : resolve T_324M50000800049 ⟨[2], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 昭和六十三年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第七十条ノ三第一項」 → 健康保険法 -/
theorem fail_363AC0000000052_92babfbf : resolve T_211AC0000000070 ⟨[70,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和六十三年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第二項」 → 健康保険法 -/
theorem fail_363AC0000000052_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第二号」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_3d83412e : resolve T_363AC0000000053 ⟨[34], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第三十五条」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_514fa9e8 : resolve T_363AC0000000053 ⟨[35], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第二号」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_d641f147 : resolve T_363AC0000000053 ⟨[35], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第四号」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_e32e5ecc : resolve T_363AC0000000053 ⟨[35], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第六号」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_df7018a6 : resolve T_363AC0000000053 ⟨[35], none, some [6]⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第三十六条」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_24a5049a : resolve T_363AC0000000053 ⟨[36], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第三十七条」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_21929f94 : resolve T_363AC0000000053 ⟨[37], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定物質等の規制等によるオゾン層の保護に関する法律 1条1項: 「第二号」 → 特定物質等の規制等によるオゾン層の保護に関する法律 -/
theorem fail_363AC0000000053_b45fb0d8 : resolve T_363AC0000000053 ⟨[37], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 肉用子牛生産安定等特別措置法 1条1項: 「同条第二項」 → 肉用子牛生産安定等特別措置法 -/
theorem fail_363AC0000000098_de41161f : resolve T_363AC0000000098 ⟨[15], some 2, none⟩ = .missingPara := by decide +kernel
/-- 消費税法 46_2条3項: 「第百二十四条」 → 消費税法 -/
theorem fail_363AC0000000108_9c40badc : resolve T_363AC0000000108 ⟨[124], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和六十三年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 1条7項: 「第十五条第三項」 → 沖縄の復帰に伴う農林水産省関係法令の適用の特別措置等に関する政令 -/
theorem fail_363CO0000000187_8ee84247 : resolve T_347CO0000000158 ⟨[15], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 消費税法施行令 28条14項: 「第七条の二第一項」 → 消費税法 -/
theorem fail_363CO0000000360_554162a4 : resolve T_363AC0000000108 ⟨[7,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 消費税法施行令 28条14項: 「第二項」 → 消費税法 -/
theorem fail_363CO0000000360_d8d0b2e5 : resolve T_363AC0000000108 ⟨[7,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 消費税法施行令 8条1項: 「第二十一条第二項」 → 消費税法施行令 -/
theorem fail_363CO0000000360_c39d045f : resolve T_363CO0000000360 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 消費税法施行令 15条2項: 「第五号」 → 消費税法施行令 -/
theorem fail_363CO0000000360_5208b654 : resolve T_363CO0000000360 ⟨[55], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 消費税法施行令 15条3項: 「第五十五条第二項」 → 消費税法施行令 -/
theorem fail_363CO0000000360_dd785fd9 : resolve T_363CO0000000360 ⟨[55], some 2, none⟩ = .missingPara := by decide +kernel
/-- 消費税法施行令 15条3項: 「第四項」 → 消費税法施行令 -/
theorem fail_363CO0000000360_e67157cd : resolve T_363CO0000000360 ⟨[55], some 4, none⟩ = .missingPara := by decide +kernel
/-- 消費税法施行令 17条1項: 「同項第一号」 → 消費税法施行令 -/
theorem fail_363CO0000000360_cb5bfca3 : resolve T_363CO0000000360 ⟨[58], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 消費税法施行令 18条2項: 「同項第一号」 → 消費税法施行令 -/
theorem fail_363CO0000000360_92eebdeb : resolve T_363CO0000000360 ⟨[60], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 消費税法施行令 18条2項: 「同項第二号」 → 消費税法施行令 -/
theorem fail_363CO0000000360_f67140ec : resolve T_363CO0000000360 ⟨[60], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 消費税法施行令 18条3項: 「第四項」 → 消費税法施行令 -/
theorem fail_363CO0000000360_e800f053 : resolve T_363CO0000000360 ⟨[60], some 4, none⟩ = .missingPara := by decide +kernel
/-- 消費税法施行令 18条3項: 「第六十一条第二項」 → 消費税法施行令 -/
theorem fail_363CO0000000360_edd7f466 : resolve T_363CO0000000360 ⟨[61], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地方財政法第三十二条に規定する事業を定める省令 -条1項: 「第三十二条」 → 地方財政法 -/
theorem fail_363M50000008004_abed06c8 : resolve T_323AC0000000109 ⟨[32], none, none⟩ = .missingArticle := by decide +kernel
/-- 臨床工学技士法施行規則 14条1項: 「第百八十三条」 → 農林水産省組織令 -/
theorem fail_363M50000100019_132245b3 : resolve T_412CO0000000253 ⟨[183], none, none⟩ = .missingArticle := by decide +kernel
/-- 臨床工学技士法施行規則 14条1項: 「第十一条の二」 → 海上保安庁法 -/
theorem fail_363M50000100019_0697fb2e : resolve T_323AC0000000028 ⟨[11,2], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw