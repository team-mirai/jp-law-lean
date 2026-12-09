import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D067
import JpLaw.Data.D068
import JpLaw.Data.D070
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 労働者協同組合法施行令 3条2項: 「第三百八十六条第二項」 → 労働者協同組合法施行令 -/
theorem fail_504CO0000000209_80732b62 : resolve T_504CO0000000209 ⟨[386], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 労働者協同組合法施行令 3条2項: 「第一号」 → 労働者協同組合法施行令 -/
theorem fail_504CO0000000209_cf9de1e8 : resolve T_504CO0000000209 ⟨[386], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 労働者協同組合法施行令 3条2項: 「第二号」 → 労働者協同組合法施行令 -/
theorem fail_504CO0000000209_7924582b : resolve T_504CO0000000209 ⟨[386], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 労働者協同組合法施行令 6条1項: 「第八百五十条第四項」 → 労働者協同組合法 -/
theorem fail_504CO0000000209_ee7641ca : resolve T_502AC1000000078 ⟨[850], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 労働者協同組合法施行令 8条1項: 「第三百八十一条第三項」 → 労働者協同組合法 -/
theorem fail_504CO0000000209_7986b43f : resolve T_502AC1000000078 ⟨[381], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 労働者協同組合法施行令 9条1項: 「第三百五十三条」 → 労働者協同組合法 -/
theorem fail_504CO0000000209_b4cdcdf1 : resolve T_502AC1000000078 ⟨[353], none, none⟩ = .missingArticle := by decide +kernel
/-- 令和九年に開催される国際園芸博覧会の準備及び運営のために必要な特別措置に関する法律施行令 5条4項: 「第百十三条第二項」 → 令和九年に開催される国際園芸博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_504CO0000000226_fe24144f : resolve T_504CO0000000226 ⟨[113], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 令和九年に開催される国際園芸博覧会の準備及び運営のために必要な特別措置に関する法律施行令 5条4項: 「第三項」 → 令和九年に開催される国際園芸博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_504CO0000000226_16374386 : resolve T_504CO0000000226 ⟨[113], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 令和九年に開催される国際園芸博覧会の準備及び運営のために必要な特別措置に関する法律施行令 5条4項: 「第五項」 → 令和九年に開催される国際園芸博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_504CO0000000226_371111f7 : resolve T_504CO0000000226 ⟨[113], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 手形法第八十三条及び小切手法第六十九条の規定による手形交換所を指定する省令 -条1項: 「第八十三条」 → 手形法 -/
theorem fail_504M60000010039_d2ca602d : resolve T_307AC0000000020 ⟨[83], none, none⟩ = .missingArticle := by decide +kernel
/-- 手形法第八十三条及び小切手法第六十九条の規定による手形交換所を指定する省令 -条1項: 「第六十九条」 → 小切手法 -/
theorem fail_504M60000010039_ffa0b2c6 : resolve T_308AC0000000057 ⟨[69], none, none⟩ = .missingArticle := by decide +kernel
/-- 教育公務員特例法施行規則 2条1項: 「第二十二条の五第二項第二号」 → 教育公務員特例法施行規則 -/
theorem fail_504M60000080021_772bd321 : resolve T_504M60000080021 ⟨[22,5], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 1条1項: 「第百二十八条」 → 医療法 -/
theorem fail_504M60000100006_91e20989 : resolve T_323AC0000000205 ⟨[128], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 1条1項: 「第百四十一条第二項」 → 労働基準法 -/
theorem fail_504M60000100006_2c0ef111 : resolve T_322AC0000000049 ⟨[141], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 1条1項: 「第六十九条の四」 → 労働基準法施行規則 -/
theorem fail_504M60000100006_9012fc9c : resolve T_322M40000100023 ⟨[69,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 1条1項: 「第六十九条の二」 → 労働基準法施行規則 -/
theorem fail_504M60000100006_ff638023 : resolve T_322M40000100023 ⟨[69,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 1条1項: 「第百十三条第一項」 → 医療法 -/
theorem fail_504M60000100006_537bd08c : resolve T_323AC0000000205 ⟨[113], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 1条1項: 「第百十八条第一項」 → 医療法 -/
theorem fail_504M60000100006_a4656a79 : resolve T_323AC0000000205 ⟨[118], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 2条1項: 「第百四十一条第三項」 → 労働基準法 -/
theorem fail_504M60000100006_ef6625ad : resolve T_322AC0000000049 ⟨[141], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 2条1項: 「第六十九条の五」 → 労働基準法施行規則 -/
theorem fail_504M60000100006_c6cee218 : resolve T_322M40000100023 ⟨[69,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 3条1項: 「第六十九条の三第二項」 → 労働基準法施行規則 -/
theorem fail_504M60000100006_b1538425 : resolve T_322M40000100023 ⟨[69,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 3条1項: 「第六十九条の三第一項」 → 労働基準法施行規則 -/
theorem fail_504M60000100006_09b12968 : resolve T_322M40000100023 ⟨[69,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 3条1項: 「第六十九条の三第二項第二号」 → 労働基準法施行規則 -/
theorem fail_504M60000100006_d263bdf6 : resolve T_322M40000100023 ⟨[69,3], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 3条1項: 「第百八条第六項」 → 医療法 -/
theorem fail_504M60000100006_5dd56d16 : resolve T_323AC0000000205 ⟨[108], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 3条1項: 「第百二十三条第一項」 → 医療法 -/
theorem fail_504M60000100006_1f0756d0 : resolve T_323AC0000000205 ⟨[123], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法第百二十八条の規定により読み替えて適用する労働基準法第百四十一条第二項の厚生労働省令で定める時間等を定める省令 3条1項: 「第二項」 → 医療法 -/
theorem fail_504M60000100006_fc1a787e : resolve T_323AC0000000205 ⟨[123], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 年金制度の機能強化のための国民年金法等の一部を改正する法律の施行に伴う経過措置に関する省令 2条1項: 「第五条」 → 年金制度の機能強化のための国民年金法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_504M60000100033_2fbedf5b : resolve T_503CO0000000229 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw