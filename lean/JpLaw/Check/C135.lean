import JpLaw.Basic
import JpLaw.Data.D013
import JpLaw.Data.D018
import JpLaw.Data.D067
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 5条1項: 「同条第四項」 → 所得税法 -/
theorem fail_502AC0000000025_bd270c64 : resolve T_340AC0000000033 ⟨[78], some 4, none⟩ = .missingPara := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 8条1項: 「第二条第十九号の二」 → 法人税法 -/
theorem fail_502AC0000000025_bc104823 : resolve T_340AC0000000034 ⟨[2], none, some [19,2]⟩ = .missingItem := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 8条1項: 「第六十八条の九十七」 → 租税特別措置法 -/
theorem fail_502AC0000000025_9ccf1e9d : resolve T_332AC0000000026 ⟨[68,97], none, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 9条1項: 「第四条の六第一項」 → 法人税法 -/
theorem fail_502AC0000000025_c69ff733 : resolve T_340AC0000000034 ⟨[4,6], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 9条2項: 「第四条の六第二項」 → 法人税法 -/
theorem fail_502AC0000000025_7fd0eeda : resolve T_340AC0000000034 ⟨[4,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 9条2項: 「第四条の七」 → 法人税法 -/
theorem fail_502AC0000000025_611dccea : resolve T_340AC0000000034 ⟨[4,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 9条2項: 「第四条の八」 → 法人税法 -/
theorem fail_502AC0000000025_13bec062 : resolve T_340AC0000000034 ⟨[4,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定高度情報通信技術活用システムの開発供給及び導入の促進に関する法律 24条1項: 「第五十八条」 → 特定高度情報通信技術活用システムの開発供給及び導入の促進に関する法律 -/
theorem fail_502AC0000000037_d4960b15 : resolve T_502AC0000000037 ⟨[58], none, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行令 6条1項: 「第十四条の十第一項」 → 法人税法施行令 -/
theorem fail_502CO0000000160_00a5bd0f : resolve T_340CO0000000097 ⟨[14,10], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行令 6条1項: 「第五項」 → 法人税法施行令 -/
theorem fail_502CO0000000160_9772f8ca : resolve T_340CO0000000097 ⟨[14,10], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行令 6条1項: 「第七項」 → 法人税法施行令 -/
theorem fail_502CO0000000160_2473acbe : resolve T_340CO0000000097 ⟨[14,10], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行令 6条1項: 「第十一項」 → 法人税法施行令 -/
theorem fail_502CO0000000160_642290ea : resolve T_340CO0000000097 ⟨[14,10], some 11, none⟩ = .missingArticle := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行令 6条2項: 「第四条の七」 → 法人税法 -/
theorem fail_502CO0000000160_611dccea : resolve T_340AC0000000034 ⟨[4,7], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw