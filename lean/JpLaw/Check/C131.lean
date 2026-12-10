import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D042
import JpLaw.Data.D065
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 農業保険法施行規則 40条1項: 「第九十八条第一項第二号」 → 農業保険法 -/
theorem fail_429M60000200063_37bca250 : resolve T_322AC0000000185 ⟨[98], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行規則 41条1項: 「第九十八条第一項第四号」 → 農業保険法 -/
theorem fail_429M60000200063_e9062bd0 : resolve T_322AC0000000185 ⟨[98], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行規則 41条1項: 「第二十八号」 → 農業保険法施行規則 -/
theorem fail_429M60000200063_8cf993a7 : resolve T_429M60000200063 ⟨[41], some 1, some [28]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行規則 43条1項: 「第九十八条第一項第五号」 → 農業保険法 -/
theorem fail_429M60000200063_535adea5 : resolve T_322AC0000000185 ⟨[98], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行規則 44条1項: 「第九十八条第一項第六号」 → 農業保険法 -/
theorem fail_429M60000200063_f197430e : resolve T_322AC0000000185 ⟨[98], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行規則 46条1項: 「第九十八条第一項第七号」 → 農業保険法 -/
theorem fail_429M60000200063_68d53ced : resolve T_322AC0000000185 ⟨[98], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行規則 72条1項: 「第九十八条第一項第一号」 → 農業保険法 -/
theorem fail_429M60000200063_ca66da92 : resolve T_322AC0000000185 ⟨[98], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 4条2項: 「第十五号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_198399af : resolve T_429M60000400016 ⟨[4], some 2, some [15]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 4条2項: 「第十九号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_e8540e2f : resolve T_429M60000400016 ⟨[4], some 2, some [19]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 4条3項: 「第一号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_011b19c2 : resolve T_429M60000400016 ⟨[4], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 4条3項: 「第十四号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_5e0f8b1d : resolve T_429M60000400016 ⟨[4], some 3, some [14]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 4条3項: 「第十五号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_2793b528 : resolve T_429M60000400016 ⟨[4], some 3, some [15]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 4条3項: 「第十九号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_88969e1c : resolve T_429M60000400016 ⟨[4], some 3, some [19]⟩ = .missingItem := by decide +kernel
/-- ガス関係報告規則 5条2項: 「第一号」 → ガス関係報告規則 -/
theorem fail_429M60000400016_541b2e5b : resolve T_429M60000400016 ⟨[5], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 株式会社日本貿易保険の会計に関する省令 2条9項: 「第二項第一号」 → 貿易保険法施行規則 -/
theorem fail_429M60000400027_fae2ec8c : resolve T_413M60000400105 ⟨[12], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 株式会社日本貿易保険の会計に関する省令 2条9項: 「第二号」 → 貿易保険法施行規則 -/
theorem fail_429M60000400027_0cc6803b : resolve T_413M60000400105 ⟨[12], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 農業競争力強化支援法施行規則 20条1項: 「第二十二条第一項第三号」 → 農業競争力強化支援法施行規則 -/
theorem fail_429M60000600001_7d0e9919 : resolve T_429M60000600001 ⟨[22], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 国土交通省関係住宅宿泊事業法施行規則 16条1項: 「次項」に対応する条項が無い -/
theorem noante_429M60000800065_2e9b6b8a : (paraIndex T_429M60000800065 [16] 1).any (fun i => i + 1 == ((findArt T_429M60000800065 [16]).map (fun a => a.paras.length)).getD 0) = true := by decide +kernel
/-- 船舶の再資源化解体の適正な実施に関する法律 10条4項: 「第三十二条の三第七項」 → 船舶の再資源化解体の適正な実施に関する法律 -/
theorem fail_430AC0000000061_531d66a9 : resolve T_430AC0000000061 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 船舶の再資源化解体の適正な実施に関する法律 10条4項: 「第三十二条の十一第一項」 → 船舶の再資源化解体の適正な実施に関する法律 -/
theorem fail_430AC0000000061_6398f8af : resolve T_430AC0000000061 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel

end JpLaw