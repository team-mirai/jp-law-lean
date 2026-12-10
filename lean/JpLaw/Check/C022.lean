import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D011
import JpLaw.Data.D047
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 日本国における国際連合の軍隊の地位に関する協定の実施に伴う所得税法等の臨時特例に関する法律 -条1項: 「第二十二条」 → 日本国における国際連合の軍隊の地位に関する協定の実施に伴う所得税法等の臨時特例に関する法律 -/
theorem fail_329AC0000000149_175979cd : resolve T_329AC0000000149 ⟨[22], none, none⟩ = .missingArticle := by decide +kernel
/-- 自衛隊法 89条1項: 「第六条の二」 → 自衛隊法 -/
theorem fail_329AC0000000165_255ccdd7 : resolve T_329AC0000000165 ⟨[6,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 自衛隊法 91_2条5項: 「第三項」 → 警察官職務執行法 -/
theorem fail_329AC0000000165_5585b366 : resolve T_323AC0000000136 ⟨[7], some 3, none⟩ = .missingPara := by decide +kernel
/-- 自衛隊法 106条1項: 「第三項」 → 自衛隊法 -/
theorem fail_329AC0000000165_a8bfbb98 : resolve T_329AC0000000165 ⟨[33], some 3, none⟩ = .missingPara := by decide +kernel
/-- 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律 -条1項: 「第二十二条」 → 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律 -/
theorem fail_329AC0000000188_f37f3157 : resolve T_329AC0000000188 ⟨[22], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本中央競馬会法 20_2条1項: 「第二条第七項」 → 日本中央競馬会法 -/
theorem fail_329AC0000000205_598f70a3 : resolve T_329AC0000000205 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 厚生年金保険法施行令 1_4条1項: 「第七号」 → 厚生年金保険法施行令 -/
theorem fail_329CO0000000110_cb040a42 : resolve T_329CO0000000110 ⟨[1,4], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 自衛隊法施行令 -条1項: 「第四十五条」 → 自衛隊法施行令 -/
theorem fail_329CO0000000179_e521bf62 : resolve T_329CO0000000179 ⟨[45], none, none⟩ = .deletedArticle := by decide +kernel
/-- 日本中央競馬会法施行令 1条1項: 「第一条第二項」 → 競馬法 -/
theorem fail_329CO0000000258_960413fa : resolve T_323AC0000000158 ⟨[1], some 2, none⟩ = .missingPara := by decide +kernel
/-- 高等学校の定時制教育及び通信教育振興法施行令 -条1項: 「第一条」 → 高等学校の定時制教育及び通信教育振興法施行令 -/
theorem fail_329CO0000000312_b31961b7 : resolve T_329CO0000000312 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 高等学校の定時制教育及び通信教育振興法施行令 -条1項: 「第三条」 → 高等学校の定時制教育及び通信教育振興法施行令 -/
theorem fail_329CO0000000312_3648faba : resolve T_329CO0000000312 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 2_2条5項: 「第百九十四条第五項」 → 地方税法 -/
theorem fail_329M50000002023_4e9eb000 : resolve T_325AC0000000226 ⟨[194], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地方税法施行規則 2_2条5項: 「第百九十五条第五項」 → 地方税法 -/
theorem fail_329M50000002023_4aed5118 : resolve T_325AC0000000226 ⟨[195], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地方税法施行規則 2_2条5項: 「第百九十五条の三第二項」 → 地方税法 -/
theorem fail_329M50000002023_f7ace32a : resolve T_325AC0000000226 ⟨[195,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 2_2条5項: 「第二百三条の六第三項」 → 地方税法 -/
theorem fail_329M50000002023_fa430da9 : resolve T_325AC0000000226 ⟨[203,6], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 2_3条3項: 「第百九十五条の二第二項」 → 地方税法 -/
theorem fail_329M50000002023_2122b906 : resolve T_325AC0000000226 ⟨[195,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 3_8条1項: 「第四十二条第三項」 → 地方税法 -/
theorem fail_329M50000002023_a29e482a : resolve T_325AC0000000226 ⟨[42], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方税法施行規則 3_13_4条1項: 「第七十六条第二項第三号」 → 地方税法施行令 -/
theorem fail_329M50000002023_a551fdbb : resolve T_325CO0000000245 ⟨[76], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 3_13_4条1項: 「第三項第三号」 → 地方税法施行令 -/
theorem fail_329M50000002023_3d0a0c30 : resolve T_325CO0000000245 ⟨[76], some 3, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 6_7条1項: 「第三項」 → 地方税法施行規則 -/
theorem fail_329M50000002023_38d4243c : resolve T_329M50000002023 ⟨[6,7], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方税法施行規則 15_4条3項: 「第一号」 → 地方税法施行規則 -/
theorem fail_329M50000002023_3a7c44d4 : resolve T_329M50000002023 ⟨[15,4], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 15_4条3項: 「第二号」 → 地方税法施行規則 -/
theorem fail_329M50000002023_8ae992e1 : resolve T_329M50000002023 ⟨[15,4], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 15_4条3項: 「第三号」 → 地方税法施行規則 -/
theorem fail_329M50000002023_f59606b0 : resolve T_329M50000002023 ⟨[15,4], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 15_4条7項: 「第一号」 → 地方税法施行規則 -/
theorem fail_329M50000002023_0fbce85d : resolve T_329M50000002023 ⟨[15,4], some 7, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 15_4条7項: 「第二号」 → 地方税法施行規則 -/
theorem fail_329M50000002023_41961b6c : resolve T_329M50000002023 ⟨[15,4], some 7, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 15_4条7項: 「第三号」 → 地方税法施行規則 -/
theorem fail_329M50000002023_b598819c : resolve T_329M50000002023 ⟨[15,4], some 7, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 15_9条1項: 「第四百四十八条第一項第一号」 → 地方税法 -/
theorem fail_329M50000002023_c4e1d373 : resolve T_325AC0000000226 ⟨[448], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 16_27条1項: 「第五十四条の三十四第一項第十号」 → 地方税法施行令 -/
theorem fail_329M50000002023_dd0e4c15 : resolve T_325CO0000000245 ⟨[54,34], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行規則 24_5_2条1項: 「第三十条第一項第一号」 → 独立行政法人中小企業基盤整備機構法施行令 -/
theorem fail_329M50000002023_bd2d1284 : resolve T_416CO0000000182 ⟨[30], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行規則 32条1項: 「第二十三項」 → 地方税法施行規則 -/
theorem fail_329M50000002023_940311e8 : resolve T_329M50000002023 ⟨[32], some 23, none⟩ = .missingPara := by decide +kernel
/-- 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律第四条の規定に基く国際連合の軍隊等の証明の様式に関する総理府令 -条1項: 「第二十二条」 → 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律第四条の規定に基く国際連合の軍隊等の証明の様式に関する総理府令 -/
theorem fail_329M50000002053_83faf5db : resolve T_329M50000002053 ⟨[22], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw