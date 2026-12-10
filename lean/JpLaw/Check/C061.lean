import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D023
import JpLaw.Data.D030
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 平成元年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第七十条ノ三第一項」 → 健康保険法 -/
theorem fail_401AC0000000042_92babfbf : resolve T_211AC0000000070 ⟨[70,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成元年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第二項」 → 健康保険法 -/
theorem fail_401AC0000000042_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 旅券法施行令 2条1項: 「同条第七号」 → 旅券法施行令 -/
theorem fail_401CO0000000122_71386fcb : resolve T_401CO0000000122 ⟨[2], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 平成元年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 1条7項: 「第十五条第三項」 → 沖縄の復帰に伴う農林水産省関係法令の適用の特別措置等に関する政令 -/
theorem fail_401CO0000000214_8ee84247 : resolve T_347CO0000000158 ⟨[15], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 6条5項: 「第二十三条第三項」 → 地方公務員等共済組合法施行令 -/
theorem fail_401CO0000000337_8c2403d7 : resolve T_337CO0000000352 ⟨[23], some 3, none⟩ = .missingPara := by decide +kernel
/-- 歯科衛生士法施行規則 -条3項: 「同項第六号」 → 歯科衛生士法施行規則 -/
theorem fail_401M50000100046_ba9a6f3c : resolve T_401M50000100046 ⟨[9], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 平成二年度以後における国家公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「第十一条の七の十一第一項」 → 国家公務員共済組合法施行令 -/
theorem fail_402CO0000000057_aab751db : resolve T_333CO0000000207 ⟨[11,7,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における国家公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「同条第二項」 → 国家公務員共済組合法施行令 -/
theorem fail_402CO0000000057_1233f198 : resolve T_333CO0000000207 ⟨[11,7,11], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における私立学校教職員共済組合法の年金の額の改定に関する政令 2条1項: 「第十一条の七の十一第一項」 → 国家公務員共済組合法施行令 -/
theorem fail_402CO0000000059_aab751db : resolve T_333CO0000000207 ⟨[11,7,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における私立学校教職員共済組合法の年金の額の改定に関する政令 2条1項: 「同条第二項」 → 国家公務員共済組合法施行令 -/
theorem fail_402CO0000000059_1233f198 : resolve T_333CO0000000207 ⟨[11,7,11], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「第八十四条第二項」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_8769f334 : resolve T_337AC0000000152 ⟨[84], some 2, none⟩ = .missingPara := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「第二十五条の十三第一項」 → 地方公務員等共済組合法施行令 -/
theorem fail_402CO0000000083_1ed8a2db : resolve T_337CO0000000352 ⟨[25,13], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「同条第二項」 → 地方公務員等共済組合法施行令 -/
theorem fail_402CO0000000083_53fdb944 : resolve T_337CO0000000352 ⟨[25,13], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 3条2項: 「第九十九条の二第二項」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_892a09c4 : resolve T_337AC0000000152 ⟨[99,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 3条2項: 「第九十九条の八」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_89cd33e8 : resolve T_337AC0000000152 ⟨[99,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「同項第一号」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_1db433f8 : resolve T_337AC0000000152 ⟨[151], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「同項第二号」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_b1b367f9 : resolve T_337AC0000000152 ⟨[151], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「同項第三号」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_6ceec5d2 : resolve T_337AC0000000152 ⟨[151], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「第百六十一条第二項」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_2de6c644 : resolve T_337AC0000000152 ⟨[161], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度以後における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「第百六十二条第二項」 → 地方公務員等共済組合法 -/
theorem fail_402CO0000000083_15d208f4 : resolve T_337AC0000000152 ⟨[162], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成二年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十五条第三項」 → 沖縄の復帰に伴う農林水産省関係法令の適用の特別措置等に関する政令 -/
theorem fail_402CO0000000205_8ee84247 : resolve T_347CO0000000158 ⟨[15], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 国民年金基金令 19条1項: 「前条第一項第三号」 → 国民年金基金令 -/
theorem fail_402CO0000000304_5b7f7638 : resolve T_402CO0000000304 ⟨[18], some 1, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw