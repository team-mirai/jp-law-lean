import JpLaw.Basic
import JpLaw.Data.D008
import JpLaw.Data.D014
import JpLaw.Data.D018
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 所得税法施行令 61条2項: 「同条第十八号」 → 法人税法 -/
theorem fail_340CO0000000096_e1432318 : resolve T_340AC0000000034 ⟨[72], none, some [18]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行令 61条6項: 「第二項第三号」 → 法人税法 -/
theorem fail_340CO0000000096_f29a58da : resolve T_340AC0000000034 ⟨[72], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行令 61条6項: 「同項第二号」 → 法人税法 -/
theorem fail_340CO0000000096_0874c98b : resolve T_340AC0000000034 ⟨[72], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行令 84条3項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_340CO0000000096_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 所得税法施行令 281条1項: 「第二百三十条第一項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_340CO0000000096_fd0ea8f5 : resolve T_417AC0000000087 ⟨[230], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 所得税法施行令 326条2項: 「第三号」 → 所得税法 -/
theorem fail_340CO0000000096_dc823b7e : resolve T_340AC0000000033 ⟨[77], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 法人税法施行令 4_2条2項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_340CO0000000097_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 法人税法施行令 178条1項: 「第二百三十条第一項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_340CO0000000097_fd0ea8f5 : resolve T_417AC0000000087 ⟨[230], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律施行令 2条2項: 「第十一条第一項第四号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340CO0000000317_13400bf7 : resolve T_333AC0000000129 ⟨[11], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行規則 4条1項: 「同条第六号」 → 防衛省の職員の給与等に関する法律 -/
theorem fail_340M50000040011_98475a64 : resolve T_327AC0000000266 ⟨[27], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行規則 7条4項: 「第二項第一号」 → 所得税法施行令 -/
theorem fail_340M50000040011_c14b2256 : resolve T_340CO0000000096 ⟨[41,2], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行規則 18_4条9項: 「同項第七号」 → 所得税法施行規則 -/
theorem fail_340M50000040011_5c15eb09 : resolve T_340M50000040011 ⟨[18,4], some 10, some [7]⟩ = .missingItem := by decide +kernel
/-- 所得税法施行規則 97_2条1項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_340M50000040011_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 法人税法施行規則 38_36条1項: 「同条第七項」 → 法人税法施行令 -/
theorem fail_340M50000040012_a562c468 : resolve T_340CO0000000097 ⟨[155,38], some 7, none⟩ = .missingPara := by decide +kernel
/-- 法人税法施行規則 38_36条1項: 「同条第五項第二号」 → 法人税法施行令 -/
theorem fail_340M50000040012_ce1771f5 : resolve T_340CO0000000097 ⟨[155,38], some 5, some [2]⟩ = .missingPara := by decide +kernel
/-- 法人税法施行規則 38_36条1項: 「同項第三号」 → 法人税法施行令 -/
theorem fail_340M50000040012_6e16515b : resolve T_340CO0000000097 ⟨[155,38], some 5, some [3]⟩ = .missingPara := by decide +kernel
/-- 法人税法施行規則 60_13条1項: 「同条第一項第一号」 → 法人税法施行令 -/
theorem fail_340M50000040012_64c178f2 : resolve T_340CO0000000097 ⟨[195], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 法人税法施行規則 60_13条1項: 「同項第二号」 → 法人税法施行令 -/
theorem fail_340M50000040012_b7212e52 : resolve T_340CO0000000097 ⟨[195], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 法人税法施行規則 60_13条1項: 「同項第三号」 → 法人税法施行令 -/
theorem fail_340M50000040012_94ba7cce : resolve T_340CO0000000097 ⟨[195], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 船舶救命設備規則 27_4_2条1項: 「第二号の二十」 → 船舶救命設備規則 -/
theorem fail_340M50000800036_dc364c89 : resolve T_340M50000800036 ⟨[27,4,2], some 1, some [2,20]⟩ = .missingItem := by decide +kernel
/-- 船舶救命設備規則 46_2条3項: 「前項第八号」 → 船舶救命設備規則 -/
theorem fail_340M50000800036_21582fd7 : resolve T_340M50000800036 ⟨[46,2], some 2, some [8]⟩ = .missingItem := by decide +kernel
/-- 船舶消防設備規則 64条7項: 「第五十七条の二第二項」 → 船舶消防設備規則 -/
theorem fail_340M50000800037_cc60c042 : resolve T_340M50000800037 ⟨[57,2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 船舶消防設備規則 64条7項: 「第三項」 → 船舶消防設備規則 -/
theorem fail_340M50000800037_8e968520 : resolve T_340M50000800037 ⟨[57,2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 船舶消防設備規則 64条7項: 「第五項」 → 船舶消防設備規則 -/
theorem fail_340M50000800037_94f64335 : resolve T_340M50000800037 ⟨[47,2], some 5, none⟩ = .missingPara := by decide +kernel

end JpLaw