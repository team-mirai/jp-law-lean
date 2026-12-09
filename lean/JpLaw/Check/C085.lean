import JpLaw.Basic
import JpLaw.Data.D017
import JpLaw.Data.D038
import JpLaw.Data.D042
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 独立行政法人製品評価技術基盤機構の業務運営並びに財務及び会計に関する省令 2条1項: 「同条第二項」 → 独立行政法人製品評価技術基盤機構の業務運営並びに財務及び会計に関する省令 -/
theorem fail_413M60000400109_4c6f6485 : resolve T_413M60000400109 ⟨[9], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地方整備局組織規則 6条1項: 「第十八号」 → 地方整備局組織規則 -/
theorem fail_413M60000800021_5d5c8b90 : resolve T_413M60000800021 ⟨[4,6], some 2, some [18]⟩ = .missingItem := by decide +kernel
/-- 地方整備局組織規則 93条1項: 「同条第十三号」 → 河川法 -/
theorem fail_413M60000800021_a1118d43 : resolve T_339AC0000000167 ⟨[23,2], none, some [13]⟩ = .missingItem := by decide +kernel
/-- 踏切道改良促進法施行規則 19条1項: 「第八条第三号」 → 踏切道改良促進法施行規則 -/
theorem fail_413M60000800086_025badda : resolve T_413M60000800086 ⟨[8], none, some [3]⟩ = .missingItem := by decide +kernel
/-- マンションの管理の適正化の推進に関する法律施行規則 53条4項: 「第七号」 → マンションの管理の適正化の推進に関する法律 -/
theorem fail_413M60000800110_cdbea856 : resolve T_412AC1000000149 ⟨[45], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- マンションの管理の適正化の推進に関する法律施行規則 53条4項: 「第十一号」 → マンションの管理の適正化の推進に関する法律 -/
theorem fail_413M60000800110_22443e30 : resolve T_412AC1000000149 ⟨[45], some 1, some [11]⟩ = .missingItem := by decide +kernel

end JpLaw