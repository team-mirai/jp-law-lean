import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D009
import JpLaw.Data.D011
import JpLaw.Data.D043
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 国税収納金整理資金事務取扱規則 -条3項: 「第百四十二条の三」 → 国税収納金整理資金事務取扱規則 -/
theorem fail_329M50000040039_e0169beb : resolve T_329M50000040039 ⟨[142,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 国税収納金整理資金事務取扱規則 -条4項: 「第九十五条第三項」 → 国税収納金整理資金事務取扱規則 -/
theorem fail_329M50000040039_e3e0e2eb : resolve T_329M50000040039 ⟨[95], some 3, none⟩ = .missingPara := by decide +kernel
/-- 国税収納金整理資金事務取扱規則 -条4項: 「第百十二条の二第二項」 → 国税収納金整理資金事務取扱規則 -/
theorem fail_329M50000040039_e15ab4dd : resolve T_329M50000040039 ⟨[112,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 国税収納金整理資金事務取扱規則 -条4項: 「第百十四条第三項」 → 国税収納金整理資金事務取扱規則 -/
theorem fail_329M50000040039_2c1155e5 : resolve T_329M50000040039 ⟨[114], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 国税収納金整理資金事務取扱規則 -条4項: 「第百十八条の二」 → 国税収納金整理資金事務取扱規則 -/
theorem fail_329M50000040039_581b4648 : resolve T_329M50000040039 ⟨[118,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 国税収納金整理資金事務取扱規則 -条4項: 「第百二十一条第二項」 → 国税収納金整理資金事務取扱規則 -/
theorem fail_329M50000040039_9615fec1 : resolve T_329M50000040039 ⟨[121], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 2条1項: 「第九十条」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -/
theorem fail_329M50000042001_aea9f202 : resolve T_328AC0000000156 ⟨[90], none, none⟩ = .missingArticle := by decide +kernel
/-- 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 5条1項: 「第一号」 → 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 -/
theorem fail_329M50000042001_ad87fe11 : resolve T_329M50000042001 ⟨[5], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 12条3項: 「第四項」 → 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 -/
theorem fail_329M50000042001_bac747f9 : resolve T_329M50000042001 ⟨[12], some 4, none⟩ = .missingPara := by decide +kernel
/-- 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 16条2項: 「第十一条の二第一項」 → 元南西諸島官公署職員に係る国家公務員共済組合法の規定による年金等の請求手続等の特例に関する命令 -/
theorem fail_329M50000042001_7293b716 : resolve T_329M50000042001 ⟨[11,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 教育職員免許法施行規則 21条1項: 「次条第五項」 → 教育職員免許法施行規則 -/
theorem fail_329M50000080026_ce3d1e32 : resolve T_329M50000080026 ⟨[21,2], some 5, none⟩ = .missingPara := by decide +kernel
/-- 教育職員免許法施行法施行規則 2条2項: 「第九号」 → 教育職員免許法施行法施行規則 -/
theorem fail_329M50000080027_a08e3822 : resolve T_329M50000080027 ⟨[2], some 2, some [9]⟩ = .missingItem := by decide +kernel
/-- 教育職員免許法施行法施行規則 2条2項: 「第十号」 → 教育職員免許法施行法施行規則 -/
theorem fail_329M50000080027_8208a596 : resolve T_329M50000080027 ⟨[2], some 2, some [10]⟩ = .missingItem := by decide +kernel
/-- 教育職員免許法施行法施行規則 2条2項: 「第十六号」 → 教育職員免許法施行法施行規則 -/
theorem fail_329M50000080027_62760424 : resolve T_329M50000080027 ⟨[2], some 2, some [16]⟩ = .missingItem := by decide +kernel
/-- 教育職員免許法施行法施行規則 2条2項: 「第十八号」 → 教育職員免許法施行法施行規則 -/
theorem fail_329M50000080027_4c7329c0 : resolve T_329M50000080027 ⟨[2], some 2, some [18]⟩ = .missingItem := by decide +kernel
/-- 教育職員免許法施行法施行規則 2条2項: 「第十九号」 → 教育職員免許法施行法施行規則 -/
theorem fail_329M50000080027_3f5a62bd : resolve T_329M50000080027 ⟨[2], some 2, some [19]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 30_2条1項: 「第三項第四号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_5c75dc97 : resolve T_329M50000100037 ⟨[30,2], some 3, some [4]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 38条3項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_593b0312 : resolve T_329M50000100037 ⟨[38], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 40_2条6項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_804fb5c4 : resolve T_329M50000100037 ⟨[40,2], some 6, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 41条4項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_2f4f520a : resolve T_329M50000100037 ⟨[41], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 54条3項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_624f145a : resolve T_329M50000100037 ⟨[54], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 56_2条6項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_71e12422 : resolve T_329M50000100037 ⟨[56,2], some 6, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 57条4項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_7273c050 : resolve T_329M50000100037 ⟨[57], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 70条4項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_188d97d5 : resolve T_329M50000100037 ⟨[70], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 71条3項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_59464436 : resolve T_329M50000100037 ⟨[71], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 73_2条6項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_87858106 : resolve T_329M50000100037 ⟨[73,2], some 6, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 74条4項: 「第二号」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_192bac23 : resolve T_329M50000100037 ⟨[74], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険法施行規則 111条1項: 「第八十七条第三項」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_da73c253 : resolve T_329M50000100037 ⟨[87], some 3, none⟩ = .missingPara := by decide +kernel
/-- 厚生年金保険法施行規則 111条1項: 「第六項」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_82e80eab : resolve T_329M50000100037 ⟨[87], some 6, none⟩ = .missingPara := by decide +kernel
/-- 厚生年金保険法施行規則 111条1項: 「第八項」 → 厚生年金保険法施行規則 -/
theorem fail_329M50000100037_ba60baff : resolve T_329M50000100037 ⟨[87], some 8, none⟩ = .missingPara := by decide +kernel
/-- 厚生年金保険法施行規則 111条1項: 「第二十八条第三項」 → 厚生年金保険制度及び農林漁業団体職員共済組合制度の統合を図るための農林漁業団体職員共済組合法等を廃止する等の法律の施行に伴う存続組合が支給する特例一時金等に関する政令 -/
theorem fail_329M50000100037_b31ce12e : resolve T_414CO0000000045 ⟨[28], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 競馬法施行規則 21条5項: 「第一条第二項」 → 競馬法 -/
theorem fail_329M50010000055_960413fa : resolve T_323AC0000000158 ⟨[1], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw