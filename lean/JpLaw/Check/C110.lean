import JpLaw.Basic
import JpLaw.Data.D014
import JpLaw.Data.D018
import JpLaw.Data.D048
import JpLaw.Data.D052
import JpLaw.Data.D055
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 犯罪による収益の移転防止に関する法律施行規則 1条1項: 「第二項第四十六号」 → 犯罪による収益の移転防止に関する法律施行規則 -/
theorem fail_420M60000F5A001_df046c21 : resolve T_420M60000F5A001 ⟨[1], some 2, some [46]⟩ = .missingPara := by decide +kernel
/-- 犯罪による収益の移転防止に関する法律施行規則 35条1項: 「第二項第一号」 → 犯罪による収益の移転防止に関する法律施行規則 -/
theorem fail_420M60000F5A001_782fd8a8 : resolve T_420M60000F5A001 ⟨[35], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 犯罪による収益の移転防止に関する法律施行規則 35条1項: 「第三十八号」 → 犯罪による収益の移転防止に関する法律施行規則 -/
theorem fail_420M60000F5A001_c0655d5e : resolve T_420M60000F5A001 ⟨[35], some 2, some [38]⟩ = .missingPara := by decide +kernel
/-- 平成二十年度における地方道路整備臨時交付金の総額の限度額の特例に関する法律 -条1項: 「同条第三項」 → 道路整備事業に係る国の財政上の特別措置に関する法律 -/
theorem fail_421AC0000000002_f345e8bd : resolve T_333AC0000000034 ⟨[5], some 3, none⟩ = .missingPara := by decide +kernel
/-- 株式会社地域経済活性化支援機構法 10条1項: 「同条第二項第二号」 → 会社法 -/
theorem fail_421AC0000000063_278ae2ff : resolve T_417AC0000000086 ⟨[38], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 厚生年金保険の保険給付及び国民年金の給付の支払の遅延に係る加算金の支給に関する法律 3条1項: 「第十四条」 → 厚生年金保険の保険給付及び国民年金の給付に係る時効の特例等に関する法律 -/
theorem fail_421AC1000000037_250d8de9 : resolve T_419AC1000000111 ⟨[14], none, none⟩ = .missingArticle := by decide +kernel
/-- 水俣病被害者の救済及び水俣病問題の解決に関する特別措置法 30条1項: 「第六十一条の十三」 → 法人税法 -/
theorem fail_421AC1000000081_90809746 : resolve T_340AC0000000034 ⟨[61,13], none, none⟩ = .missingArticle := by decide +kernel
/-- 水俣病被害者の救済及び水俣病問題の解決に関する特別措置法 30条2項: 「第二条第十九号の二」 → 法人税法 -/
theorem fail_421AC1000000081_bc104823 : resolve T_340AC0000000034 ⟨[2], none, some [19,2]⟩ = .missingItem := by decide +kernel
/-- 水俣病被害者の救済及び水俣病問題の解決に関する特別措置法 30条2項: 「第八十一条の十八第一項」 → 法人税法 -/
theorem fail_421AC1000000081_8c0b6176 : resolve T_340AC0000000034 ⟨[81,18], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 水俣病被害者の救済及び水俣病問題の解決に関する特別措置法 30条2項: 「第二条第十八号の四」 → 法人税法 -/
theorem fail_421AC1000000081_5d6c40cb : resolve T_340AC0000000034 ⟨[2], none, some [18,4]⟩ = .missingItem := by decide +kernel
/-- エネルギーの使用の合理化に関する法律の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 7条1項: 「第一条」 → エネルギーの使用の合理化に関する法律の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_421CO0000000040_a25d2664 : resolve T_421CO0000000040 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw