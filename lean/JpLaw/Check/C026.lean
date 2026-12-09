import JpLaw.Basic
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D018
import JpLaw.Data.D022
import JpLaw.Data.D024
import JpLaw.Data.D035
import JpLaw.Data.D048
import JpLaw.Data.D058
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 中小企業労働実態調査規則 1条1項: 「第八十八号」 → 中小企業労働実態調査規則 -/
theorem fail_331M50002000015_abf4e698 : resolve T_331M50002000015 ⟨[1], some 1, some [88]⟩ = .missingItem := by decide +kernel
/-- 皇宮護衛官の服制に関する規則 -条1項: 「第八条」 → 皇宮護衛官の服制に関する規則 -/
theorem fail_331M50400000005_548521c0 : resolve T_331M50400000005 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 重要有形民俗文化財指定書規則 1条2項: 「第一号」 → 重要有形民俗文化財指定書規則 -/
theorem fail_331R00000011001_191daad3 : resolve T_331R00000011001 ⟨[1], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 4_2条9項: 「第二条第一項第四十五号」 → 勤労者財産形成促進法 -/
theorem fail_332AC0000000026_e6f5a99a : resolve T_346AC0000000092 ⟨[2], some 1, some [45]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 10_6条2項: 「第十条の二の二第二項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_854827da : resolve T_332AC0000000026 ⟨[10,2,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 10_6条3項: 「第十条の二の二第四項第五号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_e9e87b0f : resolve T_332AC0000000026 ⟨[10,2,2], some 4, some [5]⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 10_6条5項: 「第三号の二」 → 租税特別措置法 -/
theorem fail_332AC0000000026_2f3cb6d9 : resolve T_332AC0000000026 ⟨[10,6], some 1, some [3,2]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 10_6条5項: 「第十条の二の二第一項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_c8a0107d : resolve T_332AC0000000026 ⟨[10,2,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 10_6条6項: 「第十条の二の二第五項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_2fdb533d : resolve T_332AC0000000026 ⟨[10,2,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 37_5条1項: 「第一号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_990ce419 : resolve T_332AC0000000026 ⟨[37,5], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 37_12_2条2項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_332AC0000000026_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 37_14条16項: 「第四項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_ef109d82 : resolve T_332AC0000000026 ⟨[9,8], some 4, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法 37_14条17項: 「第三項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_9806099b : resolve T_332AC0000000026 ⟨[9,8], some 3, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法 37_14_2条20項: 「第四項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_388d35d3 : resolve T_332AC0000000026 ⟨[9,9], some 4, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法 41条5項: 「第二条」 → 社会保障の安定財源の確保等を図る税制の抜本的な改革を行うための消費税法の一部を改正する等の法律 -/
theorem fail_332AC0000000026_46927747 : resolve T_424AC0000000068 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 41条12項: 「第三条」 → 社会保障の安定財源の確保等を図る税制の抜本的な改革を行うための消費税法の一部を改正する等の法律 -/
theorem fail_332AC0000000026_97ef6efa : resolve T_424AC0000000068 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法 42_4条8項: 「第四十二条の五第三項第二号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_82e71603 : resolve T_332AC0000000026 ⟨[42,5], some 3, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 42_4条19項: 「第四十二条の五」 → 租税特別措置法 -/
theorem fail_332AC0000000026_d34e1f25 : resolve T_332AC0000000026 ⟨[42,5], none, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 42_13条2項: 「第四十二条の五第二項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_bff1fde4 : resolve T_332AC0000000026 ⟨[42,5], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 42_13条3項: 「第四十二条の五第五項第五号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_4e65728c : resolve T_332AC0000000026 ⟨[42,5], some 5, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 42_13条5項: 「第四号の二」 → 租税特別措置法 -/
theorem fail_332AC0000000026_345013ec : resolve T_332AC0000000026 ⟨[42,13], some 1, some [4,2]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 42_13条5項: 「第四十二条の五第一項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_2063ba5b : resolve T_332AC0000000026 ⟨[42,5], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 42_13条8項: 「第四十二条の五第六項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_de2239a5 : resolve T_332AC0000000026 ⟨[42,5], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 65条8項: 「第十項第一号」 → 密集市街地における防災街区の整備の促進に関する法律 -/
theorem fail_332AC0000000026_f4710253 : resolve T_409AC0000000049 ⟨[248], some 10, some [1]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法 66_7条9項: 「第四十二条の五第八項」 → 租税特別措置法 -/
theorem fail_332AC0000000026_ea6d2902 : resolve T_332AC0000000026 ⟨[42,5], some 8, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法 85条2項: 「第二十八条第四項」 → 関税法 -/
theorem fail_332AC0000000026_d3c61f33 : resolve T_329AC0000000061 ⟨[28], some 4, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法 88_7条10項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_92e06be4 : resolve T_332AC0000000026 ⟨[88,7], some 10, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 89_2条11項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_17c63bb3 : resolve T_332AC0000000026 ⟨[89,2], some 11, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 89_3条5項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_aeb85d9e : resolve T_332AC0000000026 ⟨[89,3], some 5, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 89_4条3項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_da2b6546 : resolve T_332AC0000000026 ⟨[89,4], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90条5項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_893c68ef : resolve T_332AC0000000026 ⟨[90], some 5, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_2条3項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_052f99b9 : resolve T_332AC0000000026 ⟨[90,2], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_3_3条3項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_ebc84cbf : resolve T_332AC0000000026 ⟨[90,3,3], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_3_4条4項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_3de1167f : resolve T_332AC0000000026 ⟨[90,3,4], some 4, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_4条3項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_de233284 : resolve T_332AC0000000026 ⟨[90,4], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_4_2条3項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_d86891a8 : resolve T_332AC0000000026 ⟨[90,4,2], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_4_3条3項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_956b7a1c : resolve T_332AC0000000026 ⟨[90,4,3], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_5条6項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_48844288 : resolve T_332AC0000000026 ⟨[90,5], some 6, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_6条5項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_51a5bb88 : resolve T_332AC0000000026 ⟨[90,6], some 5, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_6_2条6項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_33fdc581 : resolve T_332AC0000000026 ⟨[90,6,2], some 6, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法 90_6_3条5項: 「第三号」 → 租税特別措置法 -/
theorem fail_332AC0000000026_0bc4fe55 : resolve T_332AC0000000026 ⟨[90,6,3], some 5, some [3]⟩ = .missingItem := by decide +kernel
/-- 放射性同位元素等の規制に関する法律 10条2項: 「第六項」 → 放射性同位元素等の規制に関する法律 -/
theorem fail_332AC0000000167_a42e2fe4 : resolve T_332AC0000000167 ⟨[3], some 6, none⟩ = .missingPara := by decide +kernel
/-- 放射性同位元素等の規制に関する法律 28条1項: 「第七項」 → 放射性同位元素等の規制に関する法律 -/
theorem fail_332AC0000000167_dc07fb03 : resolve T_332AC0000000167 ⟨[27], some 7, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 19条1項: 「第七項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_605e4ffb : resolve T_332AC0000000026 ⟨[28,4], some 7, some [1]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 19条1項: 「第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_33340ed6 : resolve T_332AC0000000026 ⟨[28,4], some 7, some [3]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 19_3条16項: 「第二十一項」 → 所得税法施行令 -/
theorem fail_332CO0000000043_9375ddcc : resolve T_340CO0000000096 ⟨[167,7], some 21, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 19_3条16項: 「第二十三項」 → 所得税法施行令 -/
theorem fail_332CO0000000043_a6be8cf6 : resolve T_340CO0000000096 ⟨[167,7], some 23, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 20_2条3項: 「第五十条の二第三項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_ea42edfc : resolve T_332AC0000000026 ⟨[50,2], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法施行令 20_2条4項: 「第百六十五条第三項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_a3f85de5 : resolve T_332AC0000000026 ⟨[165], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 20_2条15項: 「第五十一条の九第五項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_52c051dc : resolve T_332AC0000000026 ⟨[51,9], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法施行令 22条15項: 「第二百二十六条」 → 租税特別措置法 -/
theorem fail_332CO0000000043_fd8980ab : resolve T_332AC0000000026 ⟨[226], none, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 25_8条10項: 「第七項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_70aceb91 : resolve T_332AC0000000026 ⟨[37,10], some 7, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 25_8条10項: 「同項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_ddefd43a : resolve T_332AC0000000026 ⟨[37,10], some 5, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_9_2条9項: 「第五項」 → 租税特別措置法施行令 -/
theorem fail_332CO0000000043_95960c0b : resolve T_332CO0000000043 ⟨[25,12,4], some 5, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 25_13条23項: 「第十五項第二号」 → 法人税法 -/
theorem fail_332CO0000000043_18e09ca1 : resolve T_340AC0000000034 ⟨[61,5], some 15, some [2]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「同項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_62f09523 : resolve T_332AC0000000026 ⟨[40,7], some 4, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「第四号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_736c9428 : resolve T_332AC0000000026 ⟨[40,7], some 4, some [4]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「同項第五号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_ebf49753 : resolve T_332AC0000000026 ⟨[40,7], some 4, some [5]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「同項第六号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_ffef9ee0 : resolve T_332AC0000000026 ⟨[40,7], some 4, some [6]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「同項第七号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_219212ae : resolve T_332AC0000000026 ⟨[40,7], some 4, some [7]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「同条第五項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_54791584 : resolve T_332AC0000000026 ⟨[40,7], some 5, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「第二号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_c897a8f4 : resolve T_332AC0000000026 ⟨[40,7], some 5, some [2]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 25_26条5項: 「同項第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_2ece8e75 : resolve T_332AC0000000026 ⟨[40,7], some 5, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 26_9_2条1項: 「第三号」 → 法人税法 -/
theorem fail_332CO0000000043_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 27_2条5項: 「同条第十二項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_0d541e5b : resolve T_332AC0000000026 ⟨[42,2], some 12, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 27_5条2項: 「第百三十八条第一項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_9f1c7fd2 : resolve T_332AC0000000026 ⟨[138], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 33_2条14項: 「第十二項第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_c42e2c8d : resolve T_332AC0000000026 ⟨[57,5], some 12, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 33_2条14項: 「同項第四号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_36c10792 : resolve T_332AC0000000026 ⟨[57,5], some 12, some [4]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 33_4条6項: 「第五十七条第一項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_2e62680f : resolve T_332AC0000000026 ⟨[57], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 租税特別措置法施行令 33_4条6項: 「第六十四条の五第一項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_0e0f04c0 : resolve T_332AC0000000026 ⟨[64,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 33_4条6項: 「第六十四条の七第一項第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_915ead20 : resolve T_332AC0000000026 ⟨[64,7], some 1, some [3]⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 33_4条6項: 「同条第七項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_f212306f : resolve T_332AC0000000026 ⟨[64,7], some 7, some [1]⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 38_5条8項: 「第六項第一号」 → 国土利用計画法施行令 -/
theorem fail_332CO0000000043_220927fa : resolve T_349CO0000000387 ⟨[14], some 6, some [1]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 39_10_2条4項: 「同条第十六号」 → 法人税法 -/
theorem fail_332CO0000000043_e4a5e267 : resolve T_340AC0000000034 ⟨[72], none, some [16]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_12_3条1項: 「同条第八項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_b16a67f9 : resolve T_332AC0000000026 ⟨[66,4,3], some 8, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_12_3条1項: 「同項第二号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_5b2cf8a0 : resolve T_332AC0000000026 ⟨[66,4,3], some 8, some [2]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_12_3条1項: 「同項第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_bb1d4815 : resolve T_332AC0000000026 ⟨[66,4,3], some 8, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_12_3条1項: 「第六号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_a3b2efe9 : resolve T_332AC0000000026 ⟨[66,4,3], some 8, some [6]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_13条1項: 「第十四項第二号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_03f497a5 : resolve T_332AC0000000026 ⟨[66,5], some 14, some [2]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 39_13条1項: 「第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_0eaf0119 : resolve T_332AC0000000026 ⟨[66,5], some 14, some [3]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 39_20_3条5項: 「同条第九項第一号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_52e91435 : resolve T_332AC0000000026 ⟨[66,9,2], some 9, some [1]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_20_3条5項: 「第二号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_b1888d6e : resolve T_332AC0000000026 ⟨[66,9,2], some 9, some [2]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_20_3条5項: 「同項第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_70314580 : resolve T_332AC0000000026 ⟨[66,9,2], some 9, some [3]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 39_20_4条22項: 「同条第二十八項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_bb30b87f : resolve T_332AC0000000026 ⟨[66,9,2], some 28, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 39_32_3条12項: 「第十項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_81fd4e4d : resolve T_332AC0000000026 ⟨[67,15], some 10, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 40_7_10条1項: 「第三十五項第三号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_643bebc2 : resolve T_332AC0000000026 ⟨[70,6,10], some 35, some [3]⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 40_8条57項: 「第五十一項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_2f3291ad : resolve T_332AC0000000026 ⟨[70,7], some 51, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 40_8_2条61項: 「第五十五項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_9f562206 : resolve T_332AC0000000026 ⟨[70,7,2], some 55, none⟩ = .missingPara := by decide +kernel
/-- 租税特別措置法施行令 40_16条1項: 「第百十条第一項」 → 租税特別措置法 -/
theorem fail_332CO0000000043_f0bae3bf : resolve T_332AC0000000026 ⟨[110], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 46_7条1項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_332CO0000000043_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 租税特別措置法施行令 51_4条1項: 「第六条第二項第四号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_88938093 : resolve T_332AC0000000026 ⟨[6], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 租税特別措置法施行令 51_4条1項: 「同項第五号」 → 租税特別措置法 -/
theorem fail_332CO0000000043_29ecc38b : resolve T_332AC0000000026 ⟨[6], some 2, some [5]⟩ = .missingItem := by decide +kernel

end JpLaw