import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D018
import JpLaw.Data.D048
import JpLaw.Data.D049
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 郵政民営化法施行令 19条8項: 「第十七項」 → 法人税法 -/
theorem fail_417CO0000000342_40d18bc2 : resolve T_340AC0000000034 ⟨[2], some 17, none⟩ = .missingPara := by decide +kernel
/-- 郵政民営化法施行令 19条9項: 「第五項第二号」 → 郵政民営化法 -/
theorem fail_417CO0000000342_b6b39963 : resolve T_417AC0000000097 ⟨[179], some 5, some [2]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法施行令 19条10項: 「同条第十七号の二」 → 法人税法 -/
theorem fail_417CO0000000342_5756e7e4 : resolve T_340AC0000000034 ⟨[2], none, some [17,2]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法施行令 19条10項: 「同条第十八号の三」 → 法人税法 -/
theorem fail_417CO0000000342_a7865abd : resolve T_340AC0000000034 ⟨[2], none, some [18,3]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法施行令 19条10項: 「同条第十七号」 → 法人税法 -/
theorem fail_417CO0000000342_6f72fdc7 : resolve T_340AC0000000034 ⟨[2], none, some [17]⟩ = .deletedItem := by decide +kernel
/-- 郵政民営化法施行令 19条10項: 「同条第十八号の二」 → 法人税法 -/
theorem fail_417CO0000000342_1811fc6c : resolve T_340AC0000000034 ⟨[2], none, some [18,2]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法施行令 19条11項: 「第八十一条の三第一項」 → 法人税法 -/
theorem fail_417CO0000000342_809e30d2 : resolve T_340AC0000000034 ⟨[81,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法施行令 19条18項: 「第十四項第二号」 → 郵政民営化法 -/
theorem fail_417CO0000000342_1329cade : resolve T_417AC0000000097 ⟨[179], some 14, some [2]⟩ = .missingItem := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 1条1項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 12条1項: 「第六十六条第二項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_e38fc7c9 : resolve T_417AC0000000087 ⟨[66], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 12条1項: 「第八十三条第一項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_d1a9d0e1 : resolve T_417AC0000000087 ⟨[83], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 13条2項: 「第六十六条第一項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_7c99766d : resolve T_417AC0000000087 ⟨[66], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 13条3項: 「第百十三条第六項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_0c5c6b8e : resolve T_417AC0000000087 ⟨[113], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 17条1項: 「第百八十条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_f914ca3f : resolve T_417AC0000000087 ⟨[180], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 18条1項: 「第百八十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_7cc85bc5 : resolve T_417AC0000000087 ⟨[189], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 19条1項: 「第百九十一条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_7f5808b6 : resolve T_417AC0000000087 ⟨[191], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 20条1項: 「第二百十五条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_f7c20d3c : resolve T_417AC0000000087 ⟨[215], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 21条1項: 「第二百二十条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_d464ad26 : resolve T_417AC0000000087 ⟨[220], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律の施行に伴う経過措置を定める政令 21条3項: 「第二百二十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417CO0000000367_273c8f97 : resolve T_417AC0000000087 ⟨[229], none, none⟩ = .missingArticle := by decide +kernel
/-- 実務補習規則 -条2項: 「第十三条」 → 実務補習規則 -/
theorem fail_417M60000002106_379e2838 : resolve T_417M60000002106 ⟨[13], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行規則 14_8条1項: 「第十二条の二の七十第一項」 → 地方自治法施行規則 -/
theorem fail_417M60000008043_0bef8691 : resolve T_322M40000008029 ⟨[12,2,70], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成十七年度における地方財政法第三十三条の五の四の額の算定に関する省令 -条1項: 「第三十三条の五の四」 → 地方財政法 -/
theorem fail_417M60000008049_5d6a6a0b : resolve T_323AC0000000109 ⟨[33,5,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 不動産登記規則 158_40条4項: 「同項第四号」 → 不動産登記規則 -/
theorem fail_417M60000010018_77edf473 : resolve T_417M60000010018 ⟨[158,40], some 1, some [4]⟩ = .missingItem := by decide +kernel

end JpLaw