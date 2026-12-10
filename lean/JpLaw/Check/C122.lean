import JpLaw.Basic
import JpLaw.Data.D048
import JpLaw.Data.D060
import JpLaw.Data.D061
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 核燃料取扱主任者試験の実施細目等に関する規則 7条1項: 「第一条第四項第二号」 → 核燃料取扱主任者試験の実施細目等に関する規則 -/
theorem fail_425M60080000020_9bbee703 : resolve T_425M60080000020 ⟨[1], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方法人税法 19_3条3項: 「第百二十四条」 → 地方法人税法 -/
theorem fail_426AC0000000011_7e6cc28c : resolve T_426AC0000000011 ⟨[124], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方法人税法 -条3項: 「第九項」 → 地方法人税法 -/
theorem fail_426AC0000000011_58e228e4 : resolve T_426AC0000000011 ⟨[16], some 9, none⟩ = .missingPara := by decide +kernel
/-- 株式会社海外交通・都市開発事業支援機構法 11条1項: 「同条第二項第二号」 → 会社法 -/
theorem fail_426AC0000000024_278ae2ff : resolve T_417AC0000000086 ⟨[38], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 3条1項: 「第千二百六十七号」 → 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 -/
theorem fail_426AC0000000124_8a4b6aba : resolve T_426AC0000000124 ⟨[3], some 1, some [1267]⟩ = .missingItem := by decide +kernel
/-- 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 3条2項: 「第千七百十八号」 → 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 -/
theorem fail_426AC0000000124_0ba1dc0c : resolve T_426AC0000000124 ⟨[3], some 2, some [1718]⟩ = .missingItem := by decide +kernel
/-- 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 4条1項: 「第千二百六十七号」 → 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 -/
theorem fail_426AC0000000124_b2d95390 : resolve T_426AC0000000124 ⟨[4], some 1, some [1267]⟩ = .missingItem := by decide +kernel
/-- 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 9条1項: 「第千七百十八号」 → 国際連合安全保障理事会決議第千二百六十七号等を踏まえ我が国が実施する財産の凍結等に関する特別措置法 -/
theorem fail_426AC0000000124_a64c5618 : resolve T_426AC0000000124 ⟨[9], some 1, some [1718]⟩ = .missingItem := by decide +kernel
/-- 産業競争力強化法施行令 23条1項: 「第三百二十五条の三第一項第一号」 → 産業競争力強化法 -/
theorem fail_426CO0000000013_bb7c1c84 : resolve T_425AC0000000098 ⟨[325,3], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 産業競争力強化法施行令 23条1項: 「第三百二十五条の四第二項」 → 産業競争力強化法 -/
theorem fail_426CO0000000013_deaa32ae : resolve T_425AC0000000098 ⟨[325,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 産業競争力強化法施行令 23条1項: 「第三百二十五条の七」 → 産業競争力強化法 -/
theorem fail_426CO0000000013_c6879e73 : resolve T_425AC0000000098 ⟨[325,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人原子力安全基盤機構の解散に関する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 19条1項: 「第十三条」 → 独立行政法人原子力安全基盤機構の解散に関する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 -/
theorem fail_426CO0000000039_5f755140 : resolve T_426CO0000000039 ⟨[13], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw