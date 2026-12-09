import JpLaw.Basic
import JpLaw.Data.D004
import JpLaw.Data.D048
import JpLaw.Data.D050
import JpLaw.Data.D073
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 商品先物取引法施行規則 90_11条1項: 「第九条の七の五第三項」 → 中小企業等協同組合法 -/
theorem fail_417M60000600003_51ef13af : resolve T_324AC0000000181 ⟨[9,7,5], some 3, none⟩ = .missingPara := by decide +kernel
/-- 商品先物取引法施行規則 98_3条1項: 「第百九十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417M60000600003_0d1012a6 : resolve T_417AC0000000087 ⟨[199], none, none⟩ = .missingArticle := by decide +kernel
/-- 鉱工業品及びその加工技術に係る日本産業規格への適合性の認証に関する省令 7条1項: 「第五号」 → 鉱工業品及びその加工技術に係る日本産業規格への適合性の認証に関する省令 -/
theorem fail_417M60000F00006_31934052 : resolve T_417M60000F00006 ⟨[7], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 日本学術会議会則 2条1項: 「第三条第一号」 → 日本学術会議法 -/
theorem fail_417R00000003003_6a542a15 : resolve T_507AC0000000070 ⟨[3], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 日本学術会議会則 3条1項: 「第六条の二」 → 日本学術会議法 -/
theorem fail_417R00000003003_016f5a4e : resolve T_507AC0000000070 ⟨[6,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本学術会議会則 3条1項: 「第三条第二号」 → 日本学術会議法 -/
theorem fail_417R00000003003_99905b6f : resolve T_507AC0000000070 ⟨[3], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 日本学術会議会則 16条1項: 「第十五条の二」 → 日本学術会議法 -/
theorem fail_417R00000003003_d26f956e : resolve T_507AC0000000070 ⟨[15,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本学術会議会則 19条1項: 「第十四条第三項」 → 日本学術会議法 -/
theorem fail_417R00000003003_b69531c0 : resolve T_507AC0000000070 ⟨[14], some 3, none⟩ = .missingPara := by decide +kernel

end JpLaw