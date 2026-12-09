import JpLaw.Basic
import JpLaw.Data.D008
import JpLaw.Data.D018
import JpLaw.Data.D033
import JpLaw.Data.D067
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行規則 4条4項: 「第九項」 → 所得税法 -/
theorem fail_502M60000040044_e4a59eb0 : resolve T_340AC0000000033 ⟨[2], some 9, none⟩ = .missingPara := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行規則 4条4項: 「第十四項」 → 所得税法 -/
theorem fail_502M60000040044_75bdfdeb : resolve T_340AC0000000033 ⟨[2], some 14, none⟩ = .missingPara := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行規則 4条11項: 「第十三項」 → 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 -/
theorem fail_502M60000040044_7c45169c : resolve T_502AC0000000025 ⟨[6], some 13, none⟩ = .missingPara := by decide +kernel
/-- 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律施行規則 4条11項: 「第十五項」 → 新型コロナウイルス感染症等の影響に対応するための国税関係法律の臨時特例に関する法律 -/
theorem fail_502M60000040044_c8daf31d : resolve T_502AC0000000025 ⟨[6], some 15, none⟩ = .missingPara := by decide +kernel
/-- 公立の義務教育諸学校等の教育職員の給与等に関する特別措置法施行規則 1条2項: 「第四項」 → 一般職の職員の勤務時間、休暇等に関する法律 -/
theorem fail_502M60000080026_95ff9181 : resolve T_406AC0000000033 ⟨[6], some 4, none⟩ = .missingPara := by decide +kernel
/-- 特定車両停留施設の構造及び設備の基準を定める省令 12条1項: 「第四十七条の八第一項第一号」 → 道路法 -/
theorem fail_502M60000800091_8e0ed3e4 : resolve T_327AC1000000180 ⟨[47,8], some 1, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw