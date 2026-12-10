import JpLaw.Basic
import JpLaw.Data.D005
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D017
import JpLaw.Data.D018
import JpLaw.Data.D019
import JpLaw.Data.D034
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 大規模小売店舗立地法施行規則 4条1項: 「第五項」 → 住民基本台帳法 -/
theorem fail_411M50000400062_6edf5d75 : resolve T_342AC0000000081 ⟨[30,7], some 5, none⟩ = .missingPara := by decide +kernel
/-- 大規模小売店舗立地法施行規則 4条1項: 「第六項」 → 住民基本台帳法 -/
theorem fail_411M50000400062_ca9bb6ce : resolve T_342AC0000000081 ⟨[30,7], some 6, none⟩ = .missingPara := by decide +kernel
/-- 中小企業等経営強化法施行規則 4条1項: 「第二条第十六項」 → 法人税法 -/
theorem fail_411M50000400074_d69fcf8b : resolve T_340AC0000000034 ⟨[2], some 16, none⟩ = .missingPara := by decide +kernel
/-- 中小企業基本法等の一部を改正する法律附則第十条第一項の退職金共済事業を行う団体等を定める省令 4条2項: 「第十三条第三項」 → 中小企業退職金共済法 -/
theorem fail_411M50002000047_cfb67165 : resolve T_334AC0000000160 ⟨[13], some 3, none⟩ = .missingPara := by decide +kernel
/-- 中小企業基本法等の一部を改正する法律附則第十条第一項の退職金共済事業を行う団体等を定める省令 4条2項: 「第二十一条の五第二項」 → 中小企業退職金共済法 -/
theorem fail_411M50002000047_f3c74967 : resolve T_334AC0000000160 ⟨[21,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業基本法等の一部を改正する法律附則第十条第一項の退職金共済事業を行う団体等を定める省令 4条2項: 「同条第三項第二号」 → 中小企業退職金共済法 -/
theorem fail_411M50002000047_3aac5842 : resolve T_334AC0000000160 ⟨[21,5], some 3, some [2]⟩ = .missingArticle := by decide +kernel
/-- 中小企業基本法等の一部を改正する法律附則第十条第一項の退職金共済事業を行う団体等を定める省令 4条2項: 「第七条第一項第三号」 → 中小企業退職金共済法施行令 -/
theorem fail_411M50002000047_1ea0ce91 : resolve T_339CO0000000188 ⟨[7], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 中小企業基本法等の一部を改正する法律附則第十条第一項の退職金共済事業を行う団体等を定める省令 4条2項: 「同条第六項」 → 中小企業退職金共済法施行令 -/
theorem fail_411M50002000047_3532fa84 : resolve T_339CO0000000188 ⟨[7], some 6, none⟩ = .missingPara := by decide +kernel
/-- 中小企業基本法等の一部を改正する法律附則第十条第一項の退職金共済事業を行う団体等を定める省令 7条1項: 「第三十二条の二」 → 中小企業退職金共済法施行規則 -/
theorem fail_411M50002000047_1e804a41 : resolve T_334M50002000023 ⟨[32,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 建築基準法に基づく指定建築基準適合判定資格者検定機関等に関する省令 29_2条3項: 「第五号」 → 建築基準法 -/
theorem fail_411M50004000013_b54fc3cd : resolve T_325AC0000000201 ⟨[77,29,2], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 建築基準法に基づく指定建築基準適合判定資格者検定機関等に関する省令 31_11_2条3項: 「第五号」 → 建築基準法 -/
theorem fail_411M50004000013_01e9216a : resolve T_325AC0000000201 ⟨[77,35,15], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 消費者契約法 43条1項: 「第五号」 → 民事訴訟法 -/
theorem fail_412AC0000000061_4df83a0f : resolve T_408AC0000000109 ⟨[5], none, some [5]⟩ = .missingItem := by decide +kernel

end JpLaw