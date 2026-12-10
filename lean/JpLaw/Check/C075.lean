import JpLaw.Basic
import JpLaw.Data.D037
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 不正アクセス行為の禁止等に関する法律 -条1項: 「第八条第二号」 → 不正アクセス行為の禁止等に関する法律 -/
theorem fail_411AC0000000128_ab328b26 : resolve T_411AC0000000128 ⟨[8], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 国立研究開発法人情報通信研究機構法 19条1項: 「第二条第七項」 → 国立研究開発法人情報通信研究機構法 -/
theorem fail_411AC0000000162_318e6a6a : resolve T_411AC0000000162 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人工業所有権情報・研修館法 12条1項: 「第二条第七項」 → 独立行政法人工業所有権情報・研修館法 -/
theorem fail_411AC0000000201_b7d68dcf : resolve T_411AC0000000201 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 民間資金等の活用による公共施設等の整備等の促進に関する法律 40条1項: 「同条第二項第二号」 → 会社法 -/
theorem fail_411AC1000000117_278ae2ff : resolve T_417AC0000000086 ⟨[38], some 2, some [2]⟩ = .missingItem := by decide +kernel

end JpLaw