import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D020
import JpLaw.Data.D025
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 小型船舶安全規則 58条4項: 「前項第九号」 → 小型船舶安全規則 -/
theorem fail_349M50000800036_7dd2df8e : resolve T_349M50000800036 ⟨[58], some 3, some [9]⟩ = .missingItem := by decide +kernel
/-- 小型船舶安全規則 58条4項: 「第十一号」 → 小型船舶安全規則 -/
theorem fail_349M50000800036_4c07c620 : resolve T_349M50000800036 ⟨[58], some 3, some [11]⟩ = .missingItem := by decide +kernel
/-- 労働者災害補償保険特別支給金支給規則 13条2項: 「第六十条第三項」 → 労働者災害補償保険法 -/
theorem fail_349M50002000030_9debd031 : resolve T_322AC0000000050 ⟨[60], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 労働者災害補償保険特別支給金支給規則 13条2項: 「第六十条の四第四項」 → 労働者災害補償保険法 -/
theorem fail_349M50002000030_9d39339d : resolve T_322AC0000000050 ⟨[60,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 労働者災害補償保険特別支給金支給規則 13条2項: 「第六十三条第三項」 → 労働者災害補償保険法 -/
theorem fail_349M50002000030_84120f88 : resolve T_322AC0000000050 ⟨[63], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 大都市地域における住宅及び住宅地の供給の促進に関する特別措置法 5条1項: 「第六十八条の二第一項」 → 都市計画法 -/
theorem fail_350AC0000000067_7f1bb9e9 : resolve T_343AC0000000100 ⟨[68,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 船舶油濁等損害賠償保障法 30_3条1項: 「第二十三条」 → 船舶油濁等損害賠償保障法 -/
theorem fail_350AC0000000095_b0c09d6c : resolve T_350AC0000000095 ⟨[23], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特別児童扶養手当等の支給に関する法律施行令 1条2項: 「第十号」 → 特別児童扶養手当等の支給に関する法律施行令 -/
theorem fail_350CO0000000207_6dbc8154 : resolve T_350CO0000000207 ⟨[1], some 2, some [10]⟩ = .missingItem := by decide +kernel
/-- 政治資金規正法施行令 21条1項: 「第二十一条の三第一項第二号」 → 政治資金規正法 -/
theorem fail_350CO0000000277_875d529a : resolve T_323AC1000000194 ⟨[21,3], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 政治資金規正法施行令 21条1項: 「第二十一条の三第一項第三号」 → 政治資金規正法 -/
theorem fail_350CO0000000277_ef343c0e : resolve T_323AC1000000194 ⟨[21,3], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 政治資金規正法施行令 21条1項: 「第二十一条の三第一項第四号」 → 政治資金規正法 -/
theorem fail_350CO0000000277_fd3702f5 : resolve T_323AC1000000194 ⟨[21,3], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 船内における食料の支給を行う者に関する省令 21条1項: 「第二項」 → 船内における食料の支給を行う者に関する省令 -/
theorem fail_350M50000800007_52164f9d : resolve T_350M50000800007 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 雇用保険法施行規則 4条1項: 「第五項」 → 地方自治法 -/
theorem fail_350M50002000003_624c8773 : resolve T_322AC0000000067 ⟨[284], some 5, none⟩ = .missingPara := by decide +kernel
/-- 雇用保険法施行規則 4条1項: 「第六項」 → 地方自治法 -/
theorem fail_350M50002000003_91b9df57 : resolve T_322AC0000000067 ⟨[284], some 6, none⟩ = .missingPara := by decide +kernel
/-- 雇用保険法施行規則 6条3項: 「第三号の二」 → 健康保険法施行規則 -/
theorem fail_350M50002000003_9c98fde9 : resolve T_215M10000008036 ⟨[24], some 1, some [3,2]⟩ = .missingItem := by decide +kernel
/-- 雇用保険法施行規則 101_28条1項: 「第七号」 → 雇用保険法施行規則 -/
theorem fail_350M50002000003_7412a645 : resolve T_350M50002000003 ⟨[101,28], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 雇用保険法施行規則 101_35条1項: 「第七号」 → 雇用保険法施行規則 -/
theorem fail_350M50002000003_1f01976e : resolve T_350M50002000003 ⟨[101,35], some 1, some [7]⟩ = .missingItem := by decide +kernel

end JpLaw