import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D007
import JpLaw.Data.D016
import JpLaw.Data.D017
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 地方公務員等共済組合法施行規程 94_3条1項: 「第四項」 → 地方公務員等共済組合法 -/
theorem fail_337M5000008A001_94e7b72f : resolve T_337AC0000000152 ⟨[55,2], some 4, none⟩ = .missingPara := by decide +kernel
/-- 宅地造成及び特定盛土等規制法施行規則 13条1項: 「第九十条」 → 宅地造成及び特定盛土等規制法施行規則 -/
theorem fail_337M50004000003_6d53d885 : resolve T_337M50004000003 ⟨[90], none, none⟩ = .missingArticle := by decide +kernel
/-- 森林法施行令の一部を改正する政令附則第五項の規定により都道府県知事が期日を定める場合の基準を定める省令 -条2項: 「第四条の三第三項」 → 森林法施行令 -/
theorem fail_337M50010000042_973d5592 : resolve T_326CO0000000276 ⟨[4,3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 共同溝の整備等に関する特別措置法 5条1項: 「第十五条」 → 共同溝の整備等に関する特別措置法 -/
theorem fail_338AC0000000081_460b3998 : resolve T_338AC0000000081 ⟨[15], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商業登記法の施行に伴う関係法令の整理等に関する法律 43条1項: 「第五十七条第二項」 → 商業登記法 -/
theorem fail_338AC0000000126_62eede6e : resolve T_338AC0000000125 ⟨[57], some 2, none⟩ = .missingPara := by decide +kernel
/-- 商業登記法の施行に伴う関係法令の整理等に関する法律 43条1項: 「第六十九条第三項」 → 商業登記法 -/
theorem fail_338AC0000000126_d62cd91a : resolve T_338AC0000000125 ⟨[69], some 3, none⟩ = .missingPara := by decide +kernel
/-- 刑事事件における第三者所有物の没収手続に関する応急措置法 11条3項: 「第三百六十八条」 → 刑事訴訟法 -/
theorem fail_338AC0000000138_c9339db0 : resolve T_323AC0000000131 ⟨[368], none, none⟩ = .deletedArticle := by decide +kernel
/-- 刑事事件における第三者所有物の没収手続に関する応急措置法 11条3項: 「第三百七十一条」 → 刑事訴訟法 -/
theorem fail_338AC0000000138_e623b678 : resolve T_323AC0000000131 ⟨[371], none, none⟩ = .deletedArticle := by decide +kernel
/-- 刑事事件における第三者所有物の没収手続に関する応急措置法 11条3項: 「第三百六十九条」 → 刑事訴訟法 -/
theorem fail_338AC0000000138_76c41545 : resolve T_323AC0000000131 ⟨[369], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw