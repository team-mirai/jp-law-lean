import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D018
import JpLaw.Data.D028
import JpLaw.Data.D034
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- エネルギー管理士の試験及び免状の交付に関する規則 23条1項: 「次項」に対応する条項が無い -/
theorem noante_359M50000400015_f8e290e9 : (paraIndex T_359M50000400015 [23] 1).any (fun i => i + 1 == ((findArt T_359M50000400015 [23]).map (fun a => a.paras.length)).getD 0) = true := by decide +kernel
/-- 半導体集積回路の回路配置に関する法律 47条1項: 「第五条第四号」 → 民事訴訟法 -/
theorem fail_360AC0000000043_43039f16 : resolve T_408AC0000000109 ⟨[5], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 昭和六十年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第七十条ノ三第一項」 → 健康保険法 -/
theorem fail_360AC0000000084_92babfbf : resolve T_211AC0000000070 ⟨[70,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和六十年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第二項」 → 健康保険法 -/
theorem fail_360AC0000000084_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律 44条2項: 「第百四十一条第三項」 → 労働基準法 -/
theorem fail_360AC0000000088_ef6625ad : resolve T_322AC0000000049 ⟨[141], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 日本たばこ産業株式会社法施行令 2条2項: 「第百三条第二項」 → 法人税法施行令 -/
theorem fail_360CO0000000022_361b5383 : resolve T_340CO0000000097 ⟨[103], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 日本たばこ産業株式会社法施行令 2条5項: 「第七号」 → 法人税法施行令 -/
theorem fail_360CO0000000022_799e94a5 : resolve T_340CO0000000097 ⟨[54], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 日本たばこ産業株式会社法施行令 2条7項: 「第六十三条第一項第一号」 → 租税特別措置法 -/
theorem fail_360CO0000000022_7ef4e2b2 : resolve T_332AC0000000026 ⟨[63], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 日本電信電話株式会社等に関する法律施行令 2条2項: 「第百三条第二項」 → 法人税法施行令 -/
theorem fail_360CO0000000030_361b5383 : resolve T_340CO0000000097 ⟨[103], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 日本電信電話株式会社等に関する法律施行令 2条7項: 「第六十三条第一項第一号」 → 租税特別措置法 -/
theorem fail_360CO0000000030_7ef4e2b2 : resolve T_332AC0000000026 ⟨[63], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 国家公務員及び公共企業体職員に係る共済組合制度の統合等を図るための国家公務員共済組合法等の一部を改正する法律附則第三十五条の規定等に基づき行う負担金の額の調整等に関する政令 1条1項: 「第一号」 → 国家公務員共済組合法 -/
theorem fail_360CO0000000068_523db8c2 : resolve T_333AC0000000128 ⟨[99], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 半導体集積回路の回路配置に関する法律に基づく登録機関に関する省令 -条1項: 「第十六条」 → 半導体集積回路の回路配置に関する法律に基づく登録機関に関する省令 -/
theorem fail_360M50000400070_e8bed2d1 : resolve T_360M50000400070 ⟨[16], none, none⟩ = .missingArticle := by decide +kernel
/-- 電気通信事業法施行規則 40_8_3条1項: 「第二項」 → 電気通信事業法施行規則 -/
theorem fail_360M50001000025_493323c9 : resolve T_360M50001000025 ⟨[40,8,3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 電気通信事業法施行規則 -条3項: 「第三条第四項」 → 電気通信事業法施行規則 -/
theorem fail_360M50001000025_56e15d8d : resolve T_360M50001000025 ⟨[3], some 4, none⟩ = .missingPara := by decide +kernel
/-- 電気通信事業法施行規則 -条3項: 「第十号」 → 電気通信事業法施行規則 -/
theorem fail_360M50001000025_936f1c6f : resolve T_360M50001000025 ⟨[3], some 4, some [10]⟩ = .missingPara := by decide +kernel
/-- 電気通信事業法施行規則 -条3項: 「第十五号」 → 電気通信事業法施行規則 -/
theorem fail_360M50001000025_526ba6c7 : resolve T_360M50001000025 ⟨[3], some 4, some [15]⟩ = .missingPara := by decide +kernel
/-- 電気通信主任技術者規則 33条2項: 「第五十三条第三項」 → 電気通信主任技術者規則 -/
theorem fail_360M50001000027_504f2875 : resolve T_360M50001000027 ⟨[53], some 3, none⟩ = .missingPara := by decide +kernel
/-- 工事担任者規則 -条2項: 「第百八条の二」 → 工事担任者規則 -/
theorem fail_360M50001000028_d8b74dd6 : resolve T_360M50001000028 ⟨[108,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 風俗営業等の規制及び業務の適正化等に関する法律施行規則 -条5項: 「第四十条第一号」 → 風俗営業等の規制及び業務の適正化等に関する法律施行規則 -/
theorem fail_360M50400000001_7e0d2dcd : resolve T_360M50400000001 ⟨[40], none, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw