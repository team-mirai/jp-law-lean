import JpLaw.Basic
import JpLaw.Data.D008
import JpLaw.Data.D020
import JpLaw.Data.D021
import JpLaw.Data.D029
import JpLaw.Data.D034
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 風致地区内における建築等の規制に係る条例の制定に関する基準を定める政令 -条2項: 「同条第二項」 → 風致地区内における建築等の規制に係る条例の制定に関する基準を定める政令 -/
theorem fail_344CO0000000317_6ada15b7 : resolve T_344CO0000000317 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 風致地区内における建築等の規制に係る条例の制定に関する基準を定める政令 -条2項: 「同条第三項」 → 風致地区内における建築等の規制に係る条例の制定に関する基準を定める政令 -/
theorem fail_344CO0000000317_41fbea68 : resolve T_344CO0000000317 ⟨[2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 防衛省職員給与施行規則 2_2条2項: 「第十条第三項」 → 防衛省の職員の給与等に関する法律施行令 -/
theorem fail_344M50000002045_52cc7cef : resolve T_327CO0000000368 ⟨[10], some 3, none⟩ = .missingPara := by decide +kernel
/-- 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律の施行に関する省令 16_19条3項: 「同条第六項第一号」 → 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律施行令 -/
theorem fail_344M50000048001_38ad8fdc : resolve T_362CO0000000335 ⟨[6,14], some 6, some [1]⟩ = .missingPara := by decide +kernel
/-- 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律の施行に関する省令 16_19条3項: 「同条第七項」 → 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律施行令 -/
theorem fail_344M50000048001_644b4348 : resolve T_362CO0000000335 ⟨[6,14], some 7, none⟩ = .missingPara := by decide +kernel
/-- 都市計画法施行規則 43_2条1項: 「同条第一号」 → 都市計画法施行規則 -/
theorem fail_344M50004000049_19c9d74f : resolve T_344M50004000049 ⟨[38,2], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 都市計画法施行規則 43_2条1項: 「同条第三号」 → 都市計画法施行規則 -/
theorem fail_344M50004000049_367fd54b : resolve T_344M50004000049 ⟨[38,2], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 都市計画法施行規則 47条1項: 「同条第三項第一号」 → 都市計画法 -/
theorem fail_344M50004000049_7bf87339 : resolve T_343AC0000000100 ⟨[63], some 3, some [1]⟩ = .missingPara := by decide +kernel
/-- 都市計画法施行規則 47条1項: 「第二号」 → 都市計画法 -/
theorem fail_344M50004000049_137e3577 : resolve T_343AC0000000100 ⟨[63], some 3, some [2]⟩ = .missingPara := by decide +kernel
/-- 都市計画法施行規則 47条1項: 「同項第三号」 → 都市計画法 -/
theorem fail_344M50004000049_e6725d59 : resolve T_343AC0000000100 ⟨[63], some 3, some [3]⟩ = .missingPara := by decide +kernel
/-- 都市計画法施行規則 47条1項: 「第五号」 → 都市計画法 -/
theorem fail_344M50004000049_eb2c1332 : resolve T_343AC0000000100 ⟨[63], some 3, some [5]⟩ = .missingPara := by decide +kernel
/-- 利率等の表示の年利建て移行に関する法律 25条1項: 「前各条」に対応する条項が無い -/
theorem noante_345AC0000000013_0827900d : (artsBefore T_345AC0000000013 [25]).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 民事訴訟手続に関する条約等の実施に伴う民事訴訟手続の特例等に関する法律 12条2項: 「第五条第四号」 → 民事訴訟法 -/
theorem fail_345AC0000000115_43039f16 : resolve T_408AC0000000109 ⟨[5], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律 7条5項: 「第三十二条の三第七項」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_345AC0000000137_22248bfe : resolve T_345AC0000000137 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律 7条5項: 「第三十二条の十一第一項」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_345AC0000000137_ee508aa3 : resolve T_345AC0000000137 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel

end JpLaw