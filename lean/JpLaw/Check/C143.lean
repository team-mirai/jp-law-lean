import JpLaw.Basic
import JpLaw.Data.D071
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 空家等対策の推進に関する特別措置法第七条第六項に規定する敷地特例適用要件に関する基準を定める省令 1条1項: 「同条第三項」 → 空家等対策の推進に関する特別措置法第七条第六項に規定する敷地特例適用要件に関する基準を定める省令 -/
theorem fail_505M60000800094_fe7915b5 : resolve T_505M60000800094 ⟨[4], some 3, none⟩ = .missingPara := by decide +kernel
/-- 事業性融資の推進等に関する法律 89条2項: 「第四項」 → 事業性融資の推進等に関する法律 -/
theorem fail_506AC0000000052_e2415d30 : resolve T_506AC0000000052 ⟨[86], some 4, none⟩ = .missingPara := by decide +kernel
/-- 旧優生保護法に基づく優生手術等を受けた者等に対する補償金等の支給等に関する法律 1条1項: 「第一三四一号」 → 旧優生保護法に基づく優生手術等を受けた者等に対する補償金等の支給等に関する法律 -/
theorem fail_506AC1000000070_aa22664a : resolve T_506AC1000000070 ⟨[1], some 1, some [1341]⟩ = .missingItem := by decide +kernel
/-- 全世代対応型の持続可能な社会保障制度を構築するための健康保険法等の一部を改正する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 11条2項: 「第三条」 → 全世代対応型の持続可能な社会保障制度を構築するための健康保険法等の一部を改正する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 -/
theorem fail_506CO0000000008_4575f532 : resolve T_506CO0000000008 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 全世代対応型の持続可能な社会保障制度を構築するための健康保険法等の一部を改正する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 11条4項: 「第一条」 → 全世代対応型の持続可能な社会保障制度を構築するための健康保険法等の一部を改正する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 -/
theorem fail_506CO0000000008_755259cb : resolve T_506CO0000000008 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw