import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D004
import JpLaw.Data.D039
import JpLaw.Data.D063
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 産業標準化法第七十二条第一項の主務大臣等を定める政令 1条1項: 「第十条第四項第一号」 → 産業標準化法 -/
theorem fail_412CO0000000296_6ed7e838 : resolve T_324AC0000000185 ⟨[10], some 4, some [1]⟩ = .missingPara := by decide +kernel
/-- 平成十九年十月以後における旧私立学校教職員共済組合法の規定による年金等の額の改定に関する政令 3条3項: 「第一条」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律及び私立学校教職員共済法等の一部を改正する法律の施行に伴う文部科学省関係政令等の整備及び私立学校教職員共済法による長期給付等に関する経過措置に関する政令 -/
theorem fail_412CO0000000341_20e9956e : resolve T_427CO0000000348 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 健康保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 2条1項: 「附則第十三条第一項」 → 健康保険法 -/
theorem fail_412CO0000000509_0d40e7f8 : resolve S_211AC0000000070 ⟨[13], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 健康保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 2条1項: 「第七十条ノ三第二項」 → 健康保険法 -/
theorem fail_412CO0000000509_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 健康保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 2条2項: 「附則第十四条第一項」 → 健康保険法 -/
theorem fail_412CO0000000509_54b78369 : resolve S_211AC0000000070 ⟨[14], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 健康保険法等の一部を改正する法律の施行に伴う経過措置に関する政令 2条2項: 「第九十六条」 → 健康保険法施行令 -/
theorem fail_412CO0000000509_ff254808 : resolve T_215IO0000000243 ⟨[96], none, none⟩ = .missingArticle := by decide +kernel
/-- 資産の流動化に関する法律施行規則 29条6項: 「第三項」 → 資産の流動化に関する法律施行規則 -/
theorem fail_412M50000002128_a87633e8 : resolve T_412M50000002128 ⟨[18], some 3, none⟩ = .missingPara := by decide +kernel
/-- 資産の流動化に関する法律施行規則 29条9項: 「第三項」 → 資産の流動化に関する法律施行規則 -/
theorem fail_412M50000002128_e4d26374 : resolve T_412M50000002128 ⟨[19], some 3, none⟩ = .missingPara := by decide +kernel
/-- 資産の流動化に関する法律施行規則 112条4項: 「第二項」 → 資産の流動化に関する法律施行規則 -/
theorem fail_412M50000002128_748314d8 : resolve T_412M50000002128 ⟨[107], some 2, none⟩ = .missingPara := by decide +kernel
/-- 資産の流動化に関する法律施行規則 112条5項: 「第二項」 → 資産の流動化に関する法律施行規則 -/
theorem fail_412M50000002128_034cef77 : resolve T_412M50000002128 ⟨[109], some 2, none⟩ = .missingPara := by decide +kernel
/-- 投資信託財産の計算に関する規則 58条1項: 「同条第七項」 → 投資信託財産の計算に関する規則 -/
theorem fail_412M50000002133_7af3e826 : resolve T_412M50000002133 ⟨[58,2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 投資信託財産の計算に関する規則 58条1項: 「同条第十一項」 → 投資信託財産の計算に関する規則 -/
theorem fail_412M50000002133_29391d62 : resolve T_412M50000002133 ⟨[58,2], some 11, none⟩ = .missingPara := by decide +kernel

end JpLaw