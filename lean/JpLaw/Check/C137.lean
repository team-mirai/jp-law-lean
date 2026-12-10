import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D068
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 畜舎等の建築等及び利用の特例に関する法律 2条3項: 「第六条第一項第四号」 → 建築基準法 -/
theorem fail_503AC0000000034_ca49ebb7 : resolve T_325AC0000000201 ⟨[6], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 特定石綿被害建設業務労働者等に対する給付金等の支給に関する法律 1条1項: 「第一四五一号」 → 特定石綿被害建設業務労働者等に対する給付金等の支給に関する法律 -/
theorem fail_503AC1000000074_ddd3d4aa : resolve T_503AC1000000074 ⟨[1], some 1, some [1451]⟩ = .missingItem := by decide +kernel
/-- 年金制度の機能強化のための国民年金法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 61条1項: 「第五条」 → 年金制度の機能強化のための国民年金法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_503CO0000000229_2fbedf5b : resolve T_503CO0000000229 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 良質かつ適切な医療を効率的に提供する体制の確保を推進するための医療法等の一部を改正する法律の施行に伴う経過措置を定める政令 1条1項: 「第百七条第一項」 → 医療法 -/
theorem fail_503CO0000000301_ac630a44 : resolve T_323AC0000000205 ⟨[107], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 良質かつ適切な医療を効率的に提供する体制の確保を推進するための医療法等の一部を改正する法律の施行に伴う経過措置を定める政令 2条1項: 「第十七条の二第二項」 → 医師法 -/
theorem fail_503CO0000000301_95de99a0 : resolve T_323AC0000000201 ⟨[17,2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 良質かつ適切な医療を効率的に提供する体制の確保を推進するための医療法等の一部を改正する法律の施行に伴う経過措置を定める政令 3条1項: 「同条第二項」 → 歯科医師法 -/
theorem fail_503CO0000000301_b3f82f61 : resolve T_323AC0000000202 ⟨[17,2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 良質かつ適切な医療を効率的に提供する体制の確保を推進するための医療法等の一部を改正する法律の施行に伴う経過措置を定める政令 5条1項: 「第百二十一条第三項」 → 医療法 -/
theorem fail_503CO0000000301_27e083ab : resolve T_323AC0000000205 ⟨[121], some 3, none⟩ = .missingArticle := by decide +kernel

end JpLaw