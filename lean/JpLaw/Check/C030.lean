import JpLaw.Basic
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D061
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 接収貴金属等の処理に関する法律施行令 6条1項: 「第四十七条第三項」 → 行政不服審査法 -/
theorem fail_334CO0000000188_7f9b8d58 : resolve T_426AC0000000068 ⟨[47], some 3, none⟩ = .missingPara := by decide +kernel
/-- 接収貴金属等の処理に関する法律施行令 9条1項: 「同条第三項」 → 行政不服審査法 -/
theorem fail_334CO0000000188_0fd4f82b : resolve T_426AC0000000068 ⟨[42], some 3, none⟩ = .missingPara := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 2条2項: 「第三十一条第一項第一号」 → 連合国財産の返還等に伴う損失の処理等に関する法律 -/
theorem fail_334CO0000000266_c73789f2 : resolve T_334AC0000000165 ⟨[31], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 2条2項: 「第六十四条第一項第一号」 → 連合国財産の返還等に伴う損失の処理等に関する法律 -/
theorem fail_334CO0000000266_7ca10d3c : resolve T_334AC0000000165 ⟨[64], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 2条2項: 「第三十三条第一項」 → 連合国財産の返還等に伴う損失の処理等に関する法律 -/
theorem fail_334CO0000000266_5dae5c8e : resolve T_334AC0000000165 ⟨[33], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 2条2項: 「第三項」 → 連合国財産の返還等に伴う損失の処理等に関する法律 -/
theorem fail_334CO0000000266_83707d3c : resolve T_334AC0000000165 ⟨[33], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 2条2項: 「第六十五条の二第一項」 → 連合国財産の返還等に伴う損失の処理等に関する法律 -/
theorem fail_334CO0000000266_aa5ee02b : resolve T_334AC0000000165 ⟨[65,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 2条2項: 「第三項」 → 連合国財産の返還等に伴う損失の処理等に関する法律 -/
theorem fail_334CO0000000266_8abd9beb : resolve T_334AC0000000165 ⟨[65,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行令 3条2項: 「同項第四号」 → 連合国財産の返還等に伴う損失の処理等に関する法律施行令 -/
theorem fail_334CO0000000266_6d06ea0b : resolve T_334CO0000000266 ⟨[3], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 危険物の規制に関する規則 1_2条2項: 「同項第一号」 → 危険物の規制に関する規則 -/
theorem fail_334M50000002055_be473445 : resolve T_334M50000002055 ⟨[62,3], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 危険物の規制に関する規則 1_2条2項: 「第七号」 → 危険物の規制に関する規則 -/
theorem fail_334M50000002055_1c54c461 : resolve T_334M50000002055 ⟨[62,3], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 危険物の規制に関する規則 1_2条2項: 「第十一号」 → 危険物の規制に関する規則 -/
theorem fail_334M50000002055_26f9ec3f : resolve T_334M50000002055 ⟨[62,3], some 1, some [11]⟩ = .missingItem := by decide +kernel
/-- 危険物の規制に関する規則 1_2条2項: 「第九号」 → 危険物の規制に関する規則 -/
theorem fail_334M50000002055_9de410f4 : resolve T_334M50000002055 ⟨[62,3], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13条1項: 「第一号」 → 供託規則 -/
theorem fail_334M50000010002_025a6499 : resolve T_334M50000010002 ⟨[13], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13条1項: 「第十一号」 → 供託規則 -/
theorem fail_334M50000010002_cd68187d : resolve T_334M50000010002 ⟨[13], some 1, some [11]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13条3項: 「第五号」 → 供託規則 -/
theorem fail_334M50000010002_bb542148 : resolve T_334M50000010002 ⟨[13], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13条3項: 「第九号」 → 供託規則 -/
theorem fail_334M50000010002_af7fb94e : resolve T_334M50000010002 ⟨[13], some 3, some [9]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13条3項: 「第十一号」 → 供託規則 -/
theorem fail_334M50000010002_9997d473 : resolve T_334M50000010002 ⟨[13], some 3, some [11]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13条3項: 「第十二号」 → 供託規則 -/
theorem fail_334M50000010002_a5b2fe19 : resolve T_334M50000010002 ⟨[13], some 3, some [12]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13_2条1項: 「第五号」 → 供託規則 -/
theorem fail_334M50000010002_5f329711 : resolve T_334M50000010002 ⟨[13,2], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 供託規則 13_2条1項: 「第十八号の五」 → 供託規則 -/
theorem fail_334M50000010002_7cd624e2 : resolve T_334M50000010002 ⟨[13,2], some 1, some [18,5]⟩ = .missingItem := by decide +kernel
/-- 供託規則 16条4項: 「第十九号」 → 供託規則 -/
theorem fail_334M50000010002_08674bc8 : resolve T_334M50000010002 ⟨[16], some 4, some [19]⟩ = .missingItem := by decide +kernel
/-- 供託規則 16条4項: 「第二十一号」 → 供託規則 -/
theorem fail_334M50000010002_fab2234b : resolve T_334M50000010002 ⟨[16], some 4, some [21]⟩ = .missingItem := by decide +kernel
/-- 供託規則 16_2条1項: 「第五号」 → 供託規則 -/
theorem fail_334M50000010002_711a0d7f : resolve T_334M50000010002 ⟨[16,2], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 供託規則 16_2条1項: 「第十八号」 → 供託規則 -/
theorem fail_334M50000010002_263a24fb : resolve T_334M50000010002 ⟨[16,2], some 1, some [18]⟩ = .missingItem := by decide +kernel
/-- 供託規則 16_2条4項: 「第十九号」 → 供託規則 -/
theorem fail_334M50000010002_7fda3399 : resolve T_334M50000010002 ⟨[16,2], some 4, some [19]⟩ = .missingItem := by decide +kernel
/-- 供託規則 16_2条4項: 「第二十一号」 → 供託規則 -/
theorem fail_334M50000010002_2e7768ba : resolve T_334M50000010002 ⟨[16,2], some 4, some [21]⟩ = .missingItem := by decide +kernel
/-- 供託規則 21条1項: 「第二十二号」 → 供託規則 -/
theorem fail_334M50000010002_462b0b44 : resolve T_334M50000010002 ⟨[21], some 1, some [22]⟩ = .missingItem := by decide +kernel
/-- 供託規則 22条1項: 「第二十五号」 → 供託規則 -/
theorem fail_334M50000010002_936a9933 : resolve T_334M50000010002 ⟨[22], some 1, some [25]⟩ = .missingItem := by decide +kernel
/-- 供託規則 22条1項: 「第二十六号の二」 → 供託規則 -/
theorem fail_334M50000010002_ed594061 : resolve T_334M50000010002 ⟨[22], some 1, some [26,2]⟩ = .missingItem := by decide +kernel
/-- 供託規則 30条1項: 「第二十七号」 → 供託規則 -/
theorem fail_334M50000010002_796161b2 : resolve T_334M50000010002 ⟨[30], some 1, some [27]⟩ = .missingItem := by decide +kernel
/-- 供託規則 30条1項: 「第二十八号の二」 → 供託規則 -/
theorem fail_334M50000010002_aae5cfa6 : resolve T_334M50000010002 ⟨[30], some 1, some [28,2]⟩ = .missingItem := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行規則 8条1項: 「第三十一条第四項」 → 租税特別措置法 -/
theorem fail_334M50000040059_551e37d4 : resolve T_332AC0000000026 ⟨[31], some 4, none⟩ = .missingPara := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行規則 13条1項: 「第三号」 → 連合国財産の返還等に伴う損失の処理等に関する法律施行規則 -/
theorem fail_334M50000040059_39752aaf : resolve T_334M50000040059 ⟨[13], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 連合国財産の返還等に伴う損失の処理等に関する法律施行規則 13条1項: 「第六号」 → 連合国財産の返還等に伴う損失の処理等に関する法律施行規則 -/
theorem fail_334M50000040059_9b2ad8a1 : resolve T_334M50000040059 ⟨[13], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 船員の最低賃金に関する省令 9条1項: 「第三十七条第五項」 → 最低賃金法 -/
theorem fail_334M50000800035_cd1d99f0 : resolve T_334AC0000000137 ⟨[37], some 5, none⟩ = .missingPara := by decide +kernel
/-- 中小企業退職金共済法施行規則 2条1項: 「第三十二条の二」 → 中小企業退職金共済法施行規則 -/
theorem fail_334M50002000023_1e804a41 : resolve T_334M50002000023 ⟨[32,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業退職金共済法施行規則 2条2項: 「第三十二条の四」 → 中小企業退職金共済法施行規則 -/
theorem fail_334M50002000023_8ed89874 : resolve T_334M50002000023 ⟨[32,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 関税暫定措置法 12_3条1項: 「同条第三項」 → 関税法 -/
theorem fail_335AC0000000036_af6b78c9 : resolve T_329AC0000000061 ⟨[6,2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 電気工事士法 -条2項: 「第八条」 → 電気工事士法 -/
theorem fail_335AC0000000139_7f28f3e2 : resolve T_335AC0000000139 ⟨[8], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw