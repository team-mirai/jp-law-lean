import JpLaw.Basic
import JpLaw.Data.D074
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 二酸化炭素の貯留事業に関する法律施行規則 13条3項: 「第一号」 → 二酸化炭素の貯留事業に関する法律施行規則 -/
theorem fail_508M60000400050_f782b6a6 : resolve T_508M60000400050 ⟨[13], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 二酸化炭素の貯留事業に関する法律施行規則 13条3項: 「第三号」 → 二酸化炭素の貯留事業に関する法律施行規則 -/
theorem fail_508M60000400050_08e75bb3 : resolve T_508M60000400050 ⟨[13], some 3, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw