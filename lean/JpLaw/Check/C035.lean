import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D006
import JpLaw.Data.D009
import JpLaw.Data.D013
import JpLaw.Data.D017
import JpLaw.Data.D020
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 財務諸表等の用語、様式及び作成方法に関する規則 2条1項: 「第六十八条の二」 → 財務諸表等の用語、様式及び作成方法に関する規則 -/
theorem fail_338M50000040059_4926c050 : resolve T_338M50000040059 ⟨[68,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 財務諸表等の用語、様式及び作成方法に関する規則 239条1項: 「第一項第三号」 → 財務諸表等の用語、様式及び作成方法に関する規則 -/
theorem fail_338M50000040059_cf2206f6 : resolve T_338M50000040059 ⟨[239], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 老人福祉法施行規則 5_2条4項: 「第三十一条の四第二項」 → 老人福祉法 -/
theorem fail_338M50000100028_292c9ff9 : resolve T_338AC0000000133 ⟨[31,4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 中小企業支援事業の実施に関する基準を定める省令 -条3項: 「第四条第一項第一号」 → 中小企業支援事業の実施に関する基準を定める省令 -/
theorem fail_338M50000400123_626d152e : resolve T_338M50000400123 ⟨[4], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 中小企業支援事業の実施に関する基準を定める省令 -条3項: 「第五号」 → 中小企業支援事業の実施に関する基準を定める省令 -/
theorem fail_338M50000400123_eaae7d84 : resolve T_338M50000400123 ⟨[4], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 船舶安全法施行規則 46_4条2項: 「第四項」 → 船舶安全法施行規則 -/
theorem fail_338M50000800041_336a3761 : resolve T_338M50000800041 ⟨[46,4], some 4, none⟩ = .missingPara := by decide +kernel
/-- 船舶安全法施行規則 47_23条1項: 「第四項」 → 船舶安全法施行規則 -/
theorem fail_338M50000800041_d083e58e : resolve T_338M50000800041 ⟨[47,3], some 4, none⟩ = .missingPara := by decide +kernel
/-- 船舶安全法施行規則 47_24条1項: 「第二十九条第三項」 → 船舶安全法 -/
theorem fail_338M50000800041_e6881fe4 : resolve T_308AC0000000011 ⟨[29], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 船舶安全法施行規則 60_5条1項: 「第三十二条ノ二」 → 船舶安全法 -/
theorem fail_338M50000800041_52883afe : resolve T_308AC0000000011 ⟨[32,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 母子及び父子並びに寡婦福祉法 31_6条7項: 「第五項」 → 母子及び父子並びに寡婦福祉法 -/
theorem fail_339AC0000000129_ea889073 : resolve T_339AC0000000129 ⟨[14], some 5, none⟩ = .missingPara := by decide +kernel
/-- 母子及び父子並びに寡婦福祉法 1条1項: 「第七条第四項」 → 母子及び父子並びに寡婦福祉法 -/
theorem fail_339AC0000000129_cc843323 : resolve T_339AC0000000129 ⟨[7], some 4, none⟩ = .missingPara := by decide +kernel
/-- 母子及び父子並びに寡婦福祉法 7条1項: 「第十九条の二第三項」 → 母子及び父子並びに寡婦福祉法 -/
theorem fail_339AC0000000129_9a967fa0 : resolve T_339AC0000000129 ⟨[19,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 母子及び父子並びに寡婦福祉法 7条1項: 「同条第五項」 → 母子及び父子並びに寡婦福祉法 -/
theorem fail_339AC0000000129_94f118fa : resolve T_339AC0000000129 ⟨[19,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 河川法施行法 11条1項: 「第六条」 → 河川法施行法 -/
theorem fail_339AC0000000168_ea9a4628 : resolve T_339AC0000000168 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 河川法施行法 11条1項: 「第七条」 → 河川法施行法 -/
theorem fail_339AC0000000168_2520c608 : resolve T_339AC0000000168 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- 河川法施行法 -条1項: 「第二十五条」 → 河川法施行法 -/
theorem fail_339AC0000000168_43d0ffad : resolve T_339AC0000000168 ⟨[25], none, none⟩ = .missingArticle := by decide +kernel
/-- 母子及び父子並びに寡婦福祉法施行令 34条3項: 「第二十四条」 → 租税特別措置法 -/
theorem fail_339CO0000000224_06019a9b : resolve T_332AC0000000026 ⟨[24], none, none⟩ = .deletedArticle := by decide +kernel
/-- 宅地建物取引業法施行令 3条1項: 「第三十八条第三項」 → 都市計画法施行法 -/
theorem fail_339CO0000000383_13355ecf : resolve T_343AC0000000101 ⟨[38], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 宅地建物取引業法施行令 8条1項: 「第五十四条の十七第一項第五号」 → 信用金庫法 -/
theorem fail_339CO0000000383_fb1fff1d : resolve T_326AC1000000238 ⟨[54,17], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 宅地建物取引業法施行令 8条1項: 「第三十四条第五項」 → 労働金庫法 -/
theorem fail_339CO0000000383_03f961f2 : resolve T_328AC0100000227 ⟨[34], some 5, none⟩ = .missingPara := by decide +kernel

end JpLaw