import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D036
import JpLaw.Data.D043
import JpLaw.Data.D045
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 国立大学法人法施行令 1条1項: 「第四十五号」 → 国立大学法人法施行令 -/
theorem fail_415CO0000000478_d69a5a9a : resolve T_415CO0000000478 ⟨[22], some 1, some [45]⟩ = .missingItem := by decide +kernel
/-- 個人情報の保護に関する法律施行令 19条1項: 「第三十五条の三第三項」 → 種苗法 -/
theorem fail_415CO0000000507_0e5b3c3d : resolve T_410AC0000000083 ⟨[35,3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 法科大学院への裁判官及び検察官その他の一般職の国家公務員の派遣に関する法律施行令 10条2項: 「第八十二条第五項」 → 法科大学院への裁判官及び検察官その他の一般職の国家公務員の派遣に関する法律施行令 -/
theorem fail_415CO0000000546_fc6d75b0 : resolve T_415CO0000000546 ⟨[82], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 石油公団法及び金属鉱業事業団法の廃止等に関する法律の一部の施行に伴う関係政令の整備等及び経過措置に関する政令 28条1項: 「第一条」 → 石油公団法及び金属鉱業事業団法の廃止等に関する法律の一部の施行に伴う関係政令の整備等及び経過措置に関する政令 -/
theorem fail_415CO0000000553_be29014d : resolve T_415CO0000000553 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 国際郵便規則 1条1項: 「第三十条の二」 → 国際郵便規則 -/
theorem fail_415M60000008006_14f9f1f3 : resolve T_415M60000008006 ⟨[30,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 国際郵便規則 1条1項: 「第六項」 → 国際郵便規則 -/
theorem fail_415M60000008006_d52a6634 : resolve T_415M60000008006 ⟨[32], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 国際郵便規則 1条1項: 「第七項」 → 国際郵便規則 -/
theorem fail_415M60000008006_f4c4bfe2 : resolve T_415M60000008006 ⟨[32], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 国際郵便規則 1条1項: 「第八項」 → 国際郵便規則 -/
theorem fail_415M60000008006_5f9e5250 : resolve T_415M60000008006 ⟨[32], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 民間事業者による信書の送達に関する法律施行規則 48条1項: 「同条第二項」 → 民間事業者による信書の送達に関する法律 -/
theorem fail_415M60000008027_fefcf988 : resolve T_414AC0000000099 ⟨[34], some 2, none⟩ = .missingPara := by decide +kernel
/-- 平成十五年度における地方財政法第三十三条の五の四の額の算定に関する省令 -条1項: 「第三十三条の五の四」 → 地方財政法 -/
theorem fail_415M60000008067_5d6a6a0b : resolve T_323AC0000000109 ⟨[33,5,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本電信電話株式会社の西日本電信電話株式会社に対する金銭の交付に関する省令 4条1項: 「附則第十五項」 → 東日本電信電話株式会社の西日本電信電話株式会社に対する金銭の交付に関する省令 -/
theorem fail_415M60000008119_db54c387 : resolve S_415M60000008119 ⟨[0], some 15, none⟩ = .missingPara := by decide +kernel
/-- 東日本電信電話株式会社の西日本電信電話株式会社に対する金銭の交付に関する省令 -条2項: 「第四条第二項」 → 東日本電信電話株式会社の西日本電信電話株式会社に対する金銭の交付に関する省令 -/
theorem fail_415M60000008119_cb0829ab : resolve T_415M60000008119 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 東日本電信電話株式会社の西日本電信電話株式会社に対する金銭の交付に関する省令 -条2項: 「第二項」 → 東日本電信電話株式会社の西日本電信電話株式会社に対する金銭の交付に関する省令 -/
theorem fail_415M60000008119_055d65dc : resolve T_415M60000008119 ⟨[6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 電子署名等に係る地方公共団体情報システム機構の認証業務に関する法律施行規則 26条1項: 「第三十二条の三第七項」 → 電子署名等に係る地方公共団体情報システム機構の認証業務に関する法律 -/
theorem fail_415M60000008120_bd710f59 : resolve T_414AC0000000153 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 電子署名等に係る地方公共団体情報システム機構の認証業務に関する法律施行規則 26条1項: 「第三十二条の十一第一項」 → 電子署名等に係る地方公共団体情報システム機構の認証業務に関する法律 -/
theorem fail_415M60000008120_b7791b1d : resolve T_414AC0000000153 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel

end JpLaw