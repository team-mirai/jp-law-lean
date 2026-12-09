import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D009
import JpLaw.Data.D015
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 在外公館等借入金返済実施規程 7条1項: 「第二項」 → 在外公館等借入金返済実施規程 -/
theorem fail_327M50000040034_6a81d283 : resolve T_327M50000040034 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 母体保護法施行規則 15条5項: 「第三十九条第二項」 → 母体保護法 -/
theorem fail_327M50000100032_ef95473a : resolve T_323AC0100000156 ⟨[39], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 航空法施行規則 26_11条2項: 「第八号」 → 航空法施行規則 -/
theorem fail_327M50000800056_74a36781 : resolve T_327M50000800056 ⟨[26,11], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 航空法施行規則 26_13条17項: 「第六号」 → 航空法施行規則 -/
theorem fail_327M50000800056_ae582d3c : resolve T_327M50000800056 ⟨[26,13], some 16, some [6]⟩ = .missingItem := by decide +kernel
/-- 航空法施行規則 26_13条19項: 「第十項」 → 航空法施行規則 -/
theorem fail_327M50000800056_198d387d : resolve T_327M50000800056 ⟨[26], some 10, none⟩ = .missingPara := by decide +kernel
/-- 航空法施行規則 236_3条2項: 「第百五条第二項」 → 道路交通法 -/
theorem fail_327M50000800056_5c62623e : resolve T_335AC0000000105 ⟨[105], some 2, none⟩ = .missingPara := by decide +kernel
/-- 航空法施行規則 236_13条2項: 「前条第三項第二号」 → 航空法施行規則 -/
theorem fail_327M50000800056_9638715e : resolve T_327M50000800056 ⟨[236,12], some 3, some [2]⟩ = .missingItem := by decide +kernel

end JpLaw