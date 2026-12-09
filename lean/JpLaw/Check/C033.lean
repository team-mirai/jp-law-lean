import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D003
import JpLaw.Data.D012
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D028
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 家庭用品品質表示法 2条2項: 「同条第一項第一号」 → 家庭用品品質表示法 -/
theorem fail_337AC0000000104_52e16d8a : resolve T_337AC0000000104 ⟨[4], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 行政事件訴訟法 7条3項: 「第十四条第四項」 → 行政事件訴訟法 -/
theorem fail_337AC0000000139_4e8a68d2 : resolve T_337AC0000000139 ⟨[14], some 4, none⟩ = .missingPara := by decide +kernel
/-- 自動車の保管場所の確保等に関する法律 -条1項: 「第六条第三項」 → 自動車の保管場所の確保等に関する法律 -/
theorem fail_337AC0000000145_5818284c : resolve T_337AC0000000145 ⟨[6], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方公務員等共済組合法 61条1項: 「第四十二条の二第一項」 → 健康保険法 -/
theorem fail_337AC0000000152_c25325ac : resolve T_211AC0000000070 ⟨[42,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法 61条1項: 「第八条第十四項」 → 健康保険法 -/
theorem fail_337AC0000000152_f854ac33 : resolve T_211AC0000000070 ⟨[8], some 14, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法 61条1項: 「第八条第二十六項」 → 健康保険法 -/
theorem fail_337AC0000000152_f35f342c : resolve T_211AC0000000070 ⟨[8], some 26, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法 61条1項: 「第八条の二第一項」 → 健康保険法 -/
theorem fail_337AC0000000152_afeb607d : resolve T_211AC0000000070 ⟨[8,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法 70_2条2項: 「第七号」 → 地方公務員等共済組合法 -/
theorem fail_337AC0000000152_586abfdf : resolve T_337AC0000000152 ⟨[70,2], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法の長期給付等に関する施行法 2条1項: 「第八十四条」 → 恩給法 -/
theorem fail_337AC0000000153_7131cd5c : resolve T_212AC0000000048 ⟨[84], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法の長期給付等に関する施行法 93条2項: 「第百四十三条の三第一項第四号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_337AC0000000153_bdb9862c : resolve T_337AC0000000153 ⟨[143,3], some 1, some [4]⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法の長期給付等に関する施行法 93条2項: 「第百十三条第二項第二号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_337AC0000000153_58c49841 : resolve T_337AC0000000153 ⟨[113], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法の長期給付等に関する施行法 -条2項: 「第四項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_337AC0000000153_57a8e5b3 : resolve T_337AC0000000153 ⟨[63], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法の長期給付等に関する施行法 -条2項: 「第百二十四条第五項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_337AC0000000153_3fd162fa : resolve T_337AC0000000153 ⟨[124], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 農業協同組合法施行令 46条1項: 「第五十二条の五十一第一項」 → 農業協同組合法施行令 -/
theorem fail_337CO0000000271_ae7064bb : resolve T_337CO0000000271 ⟨[52,51], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 踏切道改良促進法施行令 -条2項: 「第一条第一号」 → 踏切道改良促進法施行令 -/
theorem fail_337CO0000000302_e65ca071 : resolve T_337CO0000000302 ⟨[1], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法施行令 44_4条1項: 「第二条の五第一項第三号」 → 国家公務員共済組合法 -/
theorem fail_337CO0000000352_aa186dd9 : resolve T_333AC0000000128 ⟨[2,5], some 1, some [3]⟩ = .missingArticle := by decide +kernel
/-- 普通交付税に関する省令 49条2項: 「第三十三条の五の二第一項」 → 地方財政法 -/
theorem fail_337M50000008017_3a0997b0 : resolve T_323AC0000000109 ⟨[33,5,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法施行規則 2_7_2条4項: 「同項第十号」 → 地方公務員等共済組合法施行規則 -/
theorem fail_337M50000008020_0e72946d : resolve T_337M50000008020 ⟨[2,7,2], some 2, some [10]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法施行規則 5_7条1項: 「第十八項」 → 奄美群島の復帰に伴う琉球政府等の職員の恩給等の特別措置に関する政令 -/
theorem fail_337M50000008020_94099072 : resolve T_330CO0000000298 ⟨[1], some 18, none⟩ = .missingPara := by decide +kernel
/-- 契約事務取扱規則 27条1項: 「附則第五条第二項」 → 電気通信事業法 -/
theorem fail_337M50000040052_d4e110ae : resolve S_359AC0000000086 ⟨[5], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw