import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D024
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 雇用保険法 37_5条4項: 「第一項第三号の二」 → 雇用保険法 -/
theorem fail_349AC0000000116_bbf66686 : resolve T_349AC0000000116 ⟨[37,5], some 1, some [3,2]⟩ = .missingItem := by decide +kernel
/-- 船舶安全法第三十二条の漁船の範囲を定める政令 -条1項: 「第三十二条」 → 船舶安全法 -/
theorem fail_349CO0000000258_42b3cea4 : resolve T_308AC0000000011 ⟨[32], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十四年度以後における私立学校教職員共済組合からの年金の額の改定に関する法律施行令 1条1項: 「第十一条の八の二第二項」 → 国家公務員共済組合法施行令 -/
theorem fail_349CO0000000308_9ebb395a : resolve T_333CO0000000207 ⟨[11,8,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十四年度以後における私立学校教職員共済組合からの年金の額の改定に関する法律施行令 1条1項: 「第九十七条の二第一項」 → 地方公務員等共済組合法 -/
theorem fail_349CO0000000308_4ddd30ac : resolve T_337AC0000000152 ⟨[97,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土利用計画法施行令 17_2条1項: 「同条第五項」 → 国土利用計画法 -/
theorem fail_349CO0000000387_8973b863 : resolve T_349AC1000000092 ⟨[27,5], some 5, none⟩ = .missingPara := by decide +kernel
/-- 国土利用計画法施行令 17_2条1項: 「同条第七項」 → 国土利用計画法 -/
theorem fail_349CO0000000387_c7156f16 : resolve T_349AC1000000092 ⟨[27,5], some 7, none⟩ = .missingPara := by decide +kernel
/-- 国土利用計画法施行令 17_2条1項: 「同条第九項」 → 国土利用計画法 -/
theorem fail_349CO0000000387_1774dd79 : resolve T_349AC1000000092 ⟨[27,5], some 9, none⟩ = .missingPara := by decide +kernel
/-- 国土利用計画法施行令 17_2条1項: 「同条第十一項」 → 国土利用計画法 -/
theorem fail_349CO0000000387_1241e9d0 : resolve T_349AC1000000092 ⟨[27,5], some 11, none⟩ = .missingPara := by decide +kernel
/-- 国土利用計画法施行令 17_2条1項: 「同条第十二項」 → 国土利用計画法 -/
theorem fail_349CO0000000387_97278e3d : resolve T_349AC1000000092 ⟨[27,5], some 12, none⟩ = .missingPara := by decide +kernel
/-- 人口が急増している地域の指定に関する細目を定める省令 2条1項: 「前項」に対応する条項が無い -/
theorem noante_349M50000008014_1d560575 : (parasBefore T_349M50000008014 [2] 1).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 公害健康被害の補償等に関する法律施行規程 5条1項: 「次条第二項」 → 公害健康被害の補償等に関する法律施行規程 -/
theorem fail_349M50000402004_3b876841 : resolve T_349M50000402004 ⟨[6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 新規化学物質の製造又は輸入に係る届出等に関する省令 -条2項: 「同条第二項」 → 新規化学物質の製造又は輸入に係る届出等に関する省令 -/
theorem fail_349M50000500001_1032ed4c : resolve T_349M50000500001 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw