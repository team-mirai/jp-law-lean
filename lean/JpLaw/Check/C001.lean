import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D002
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 国有林野台帳規程 21条2項: 「第二十七条」 → 国有林野台帳規程 -/
theorem fail_139M10000200027_955874d0 : resolve T_139M10000200027 ⟨[27], none, none⟩ = .missingArticle := by decide +kernel
/-- 刑法施行法 7条2項: 「第五十六条第三項」 → 刑法 -/
theorem fail_141AC0000000029_9f305435 : resolve T_140AC0000000045 ⟨[56], some 3, none⟩ = .missingPara := by decide +kernel
/-- 勲章褫奪令施行細則 1条4項: 「第二条第一項第三号」 → 勲章褫奪令施行細則 -/
theorem fail_141M10000001002_18afa58f : resolve T_141M10000001002 ⟨[2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 運河法施行規則 24条1項: 「第十五条」 → 運河法施行規則 -/
theorem fail_202M10000008017_138dfe81 : resolve T_202M10000008017 ⟨[15], none, none⟩ = .deletedArticle := by decide +kernel
/-- 大正五年大蔵省令第三十一号（財務省主管歳入証券納付ニ関スル件） 1_2条1項: 「第七十五条ノ三」 → 郵便法 -/
theorem fail_205M10000040031_b635292d : resolve T_322AC0000000165 ⟨[75,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 大正五年大蔵省令第三十二号（証券ヲ以テスル歳入納付ニ関スル法律施行細則） 2条4項: 「第三条第七項」 → 大正五年大蔵省令第三十二号（証券ヲ以テスル歳入納付ニ関スル法律施行細則） -/
theorem fail_205M10000040032_53c7096d : resolve T_205M10000040032 ⟨[3], some 7, none⟩ = .missingPara := by decide +kernel
/-- 大正五年大蔵省令第三十二号（証券ヲ以テスル歳入納付ニ関スル法律施行細則） 2条5項: 「第三条第三項」 → 大正五年大蔵省令第三十二号（証券ヲ以テスル歳入納付ニ関スル法律施行細則） -/
theorem fail_205M10000040032_c56af2b8 : resolve T_205M10000040032 ⟨[3], some 3, none⟩ = .missingPara := by decide +kernel

end JpLaw