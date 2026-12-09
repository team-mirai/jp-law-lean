import JpLaw.Basic
import JpLaw.Data.D009
import JpLaw.Data.D012
import JpLaw.Data.D013
import JpLaw.Data.D028
import JpLaw.Data.D043
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 昭和二十三年六月三十日以前に給付事由の生じた国家公務員共済組合法等の規定による年金の額の改定に関する法律 2条1項: 「第三条第四項」 → 国家公務員共済組合法第九十条の規定による公務傷病年金等の額の改定に関する法律 -/
theorem fail_331AC0000000133_f500052e : resolve T_331AC0000000132 ⟨[3], some 4, none⟩ = .missingPara := by decide +kernel
/-- 昭和二十三年六月三十日以前に給付事由の生じた国家公務員共済組合法等の規定による年金の額の改定に関する法律 2条1項: 「第三項」 → 国家公務員共済組合法第九十条の規定による公務傷病年金等の額の改定に関する法律 -/
theorem fail_331AC0000000133_092cf5cb : resolve T_331AC0000000132 ⟨[3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 夜間課程を置く高等学校における学校給食に関する法律 -条1項: 「第九条」 → 夜間課程を置く高等学校における学校給食に関する法律 -/
theorem fail_331AC0100000157_5bcb11aa : resolve T_331AC0100000157 ⟨[9], none, none⟩ = .missingArticle := by decide +kernel
/-- 旧軍人等の遺族に対する恩給等の特例に関する法律 2条4項: 「第二十九条第二号」 → 旧軍人等の遺族に対する恩給等の特例に関する法律 -/
theorem fail_331AC1000000177_ed9de148 : resolve T_331AC1000000177 ⟨[29], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 旧軍人等の遺族に対する恩給等の特例に関する法律 2条4項: 「第三十条第一項」 → 旧軍人等の遺族に対する恩給等の特例に関する法律 -/
theorem fail_331AC1000000177_080ae217 : resolve T_331AC1000000177 ⟨[30], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 倉庫業法施行令 2条1項: 「第二十七条第一項」 → 倉庫業法施行令 -/
theorem fail_331CO0000000197_f275697e : resolve T_331CO0000000197 ⟨[27], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 建設業法施行令 27条1項: 「同条第四号」 → 電気通信事業法 -/
theorem fail_331CO0000000273_c873071b : resolve T_359AC0000000086 ⟨[9], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 都市公園法施行令 10_2条1項: 「同項第三号」 → 都市再生特別措置法 -/
theorem fail_331CO0000000290_70f3f57f : resolve T_414AC0000000022 ⟨[46], some 17, some [3]⟩ = .missingItem := by decide +kernel
/-- 都市公園法施行令 10_2条1項: 「第四号」 → 都市再生特別措置法 -/
theorem fail_331CO0000000290_16c670f2 : resolve T_414AC0000000022 ⟨[46], some 17, some [4]⟩ = .missingItem := by decide +kernel
/-- 道路整備特別措置法施行令 11_3条1項: 「第十九条の二第一項」 → 道路整備特別措置法 -/
theorem fail_331CO0000000319_eccfb811 : resolve T_331AC0000000007 ⟨[19,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 11_3条1項: 「第三十九条の二第一項」 → 道路整備特別措置法 -/
theorem fail_331CO0000000319_f827ebdf : resolve T_331AC0000000007 ⟨[39,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 11_3条1項: 「第四十七条の二第二項」 → 道路整備特別措置法 -/
theorem fail_331CO0000000319_580c723c : resolve T_331AC0000000007 ⟨[47,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 11_3条1項: 「第四十七条の十五第一項」 → 道路整備特別措置法 -/
theorem fail_331CO0000000319_39438443 : resolve T_331AC0000000007 ⟨[47,15], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 15条1項: 「第三十二条第四項」 → 道路整備特別措置法 -/
theorem fail_331CO0000000319_45088b16 : resolve T_331AC0000000007 ⟨[32], some 4, none⟩ = .missingPara := by decide +kernel
/-- 道路整備特別措置法施行令 16条1項: 「第三十九条の二第七項」 → 高速自動車国道法 -/
theorem fail_331CO0000000319_25e14320 : resolve T_332AC0000000079 ⟨[39,2], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 16条1項: 「第三十九条の五第二項」 → 高速自動車国道法 -/
theorem fail_331CO0000000319_45aee518 : resolve T_332AC0000000079 ⟨[39,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 16条1項: 「第四十五条の二第二項」 → 高速自動車国道法 -/
theorem fail_331CO0000000319_5615056f : resolve T_332AC0000000079 ⟨[45,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 16条1項: 「第四十七条の十二第三項」 → 高速自動車国道法 -/
theorem fail_331CO0000000319_b5fcbef3 : resolve T_332AC0000000079 ⟨[47,12], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 16条1項: 「第四十七条の十八第二項」 → 高速自動車国道法 -/
theorem fail_331CO0000000319_2976a010 : resolve T_332AC0000000079 ⟨[47,18], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 16条1項: 「第七十一条第四項」 → 高速自動車国道法 -/
theorem fail_331CO0000000319_26938441 : resolve T_332AC0000000079 ⟨[71], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 道路整備特別措置法施行令 -条4項: 「第一条の四第二項」 → 道路整備特別措置法施行令 -/
theorem fail_331CO0000000319_4b4edaa3 : resolve T_331CO0000000319 ⟨[1,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国の債権の管理等に関する法律施行令 34条1項: 「第二十条第二項」 → 未帰還者留守家族等援護法 -/
theorem fail_331CO0000000337_77871df8 : resolve T_328AC0000000161 ⟨[20], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 物品管理法施行令 47条1項: 「第三十四条」 → 物品管理法 -/
theorem fail_331CO0000000339_3d863168 : resolve T_331AC0000000113 ⟨[34], none, none⟩ = .deletedArticle := by decide +kernel
/-- 物品管理法施行令 47条2項: 「第十四条」 → 物品管理法 -/
theorem fail_331CO0000000339_85fb6805 : resolve T_331AC0000000113 ⟨[14], none, none⟩ = .deletedArticle := by decide +kernel
/-- 物品管理法施行令 47条2項: 「第二十五条」 → 物品管理法 -/
theorem fail_331CO0000000339_921bfc60 : resolve T_331AC0000000113 ⟨[25], none, none⟩ = .deletedArticle := by decide +kernel
/-- 債権管理事務取扱規則 32条4項: 「第三条の四第二項」 → 債権管理事務取扱規則 -/
theorem fail_331M50000040086_a250e394 : resolve T_331M50000040086 ⟨[3,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 旅客自動車運送事業運輸規則 -条1項: 「第五条第一項第七号」 → 旅客自動車運送事業運輸規則 -/
theorem fail_331M50000800044_82252a6f : resolve T_331M50000800044 ⟨[5], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 旅客自動車運送事業運輸規則 -条1項: 「第四十六条第三項」 → 旅客自動車運送事業運輸規則 -/
theorem fail_331M50000800044_60812b4f : resolve T_331M50000800044 ⟨[46], some 3, none⟩ = .missingPara := by decide +kernel
/-- 旅客自動車運送事業運輸規則 -条1項: 「第三十一条」 → 旅客自動車運送事業運輸規則 -/
theorem fail_331M50000800044_c44fcea9 : resolve T_331M50000800044 ⟨[31], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旅客自動車運送事業運輸規則 -条1項: 「第三十二条」 → 旅客自動車運送事業運輸規則 -/
theorem fail_331M50000800044_2951074a : resolve T_331M50000800044 ⟨[32], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旅客自動車運送事業運輸規則 -条1項: 「第三十四条第四項」 → 旅客自動車運送事業運輸規則 -/
theorem fail_331M50000800044_3cf5ff25 : resolve T_331M50000800044 ⟨[34], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 船舶復原性規則 26条1項: 「次条」に対応する条項が無い -/
theorem noante_331M50000800076_d7785cd7 : (artIndex T_331M50000800076 [26]).any (fun i => i + 1 == T_331M50000800076.length) = true := by decide +kernel

end JpLaw