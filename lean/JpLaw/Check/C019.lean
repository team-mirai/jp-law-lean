import JpLaw.Basic
import JpLaw.Data.D009
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 有線電気通信法及び公衆電気通信法施行法 24条1項: 「第十六条」 → 有線電気通信法及び公衆電気通信法施行法 -/
theorem fail_328AC0000000098_9dd4ccde : resolve T_328AC0000000098 ⟨[16], none, none⟩ = .deletedArticle := by decide +kernel
/-- 有線電気通信法及び公衆電気通信法施行法 34条1項: 「第二十六条」 → 有線電気通信法及び公衆電気通信法施行法 -/
theorem fail_328AC0000000098_eaa8823d : resolve T_328AC0000000098 ⟨[26], none, none⟩ = .missingArticle := by decide +kernel
/-- 有線電気通信法及び公衆電気通信法施行法 34条1項: 「第二十八条」 → 有線電気通信法及び公衆電気通信法施行法 -/
theorem fail_328AC0000000098_2f6ac603 : resolve T_328AC0000000098 ⟨[28], none, none⟩ = .missingArticle := by decide +kernel
/-- 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -条1項: 「第十一条」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -/
theorem fail_328AC0000000156_fb9b2155 : resolve T_328AC0000000156 ⟨[11], none, none⟩ = .deletedArticle := by decide +kernel
/-- 日本国における国際連合の軍隊に対する刑事裁判権の行使に関する議定書の実施に伴う刑事特別法 3条1項: 「第三項」 → 日本国における国際連合の軍隊に対する刑事裁判権の行使に関する議定書の実施に伴う刑事特別法 -/
theorem fail_328AC0000000265_4b60478e : resolve T_328AC0000000265 ⟨[3], some 3, none⟩ = .missingPara := by decide +kernel

end JpLaw