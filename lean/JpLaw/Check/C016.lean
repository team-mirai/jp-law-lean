import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D008
import JpLaw.Data.D010
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- ポツダム宣言の受諾に伴い発する命令に関する件に基く厚生省関係諸命令の措置に関する法律 3条1項: 「第七条」 → 昭和二十二年政令第五十二号（ポツダム宣言の受諾に伴い発する命令に関する件に基く陸軍刑法を廃止する等の政令） -/
theorem fail_327AC0000000120_751b0e18 : resolve T_322CO0000000052 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- ポツダム宣言の受諾に伴い発する命令に関する件に基く厚生省関係諸命令の措置に関する法律 3条1項: 「前二条」に対応する条項が無い -/
theorem noante_327AC0000000120_879afca8 : (artsBefore T_327AC0000000120 [3]).any (fun n => decide (n < 2)) = true := by decide +kernel
/-- ポツダム宣言の受諾に伴い発する命令に関する件に基く外務省関係諸命令の措置に関する法律 4条1項: 「第一条」 → ポツダム宣言の受諾に伴い発する命令に関する件に基く外務省関係諸命令の措置に関する法律 -/
theorem fail_327AC0000000126_7acc4afa : resolve T_327AC0000000126 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第十五条の十四」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_3fe033e2 : resolve T_327AC0000000140 ⟨[15,14], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第三十条の二」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_d4bde7b9 : resolve T_327AC0000000140 ⟨[30,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第三十六条第五項」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_610eb590 : resolve T_327AC0000000140 ⟨[36], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第三十六条の二第四項」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_9286d5b0 : resolve T_327AC0000000140 ⟨[36,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第四十二条第四項」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_a2b551ce : resolve T_327AC0000000140 ⟨[42], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第六項」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_84fd1fb9 : resolve T_327AC0000000140 ⟨[42], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第百二十五条第一項」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_91747dc3 : resolve T_327AC0000000140 ⟨[125], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第二項第二号」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_27f9a96d : resolve T_327AC0000000140 ⟨[125], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第四号」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_c6808e0a : resolve T_327AC0000000140 ⟨[125], some 2, some [4]⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第五号」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_7c495081 : resolve T_327AC0000000140 ⟨[125], some 2, some [5]⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第百三十九条」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_73df0933 : resolve T_327AC0000000140 ⟨[139], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第百三十九条の三」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_7130a978 : resolve T_327AC0000000140 ⟨[139,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 14条1項: 「第百四十三条第五号」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う土地等の使用等に関する特別措置法 -/
theorem fail_327AC0000000140_b4a7069a : resolve T_327AC0000000140 ⟨[143], none, some [5]⟩ = .missingArticle := by decide +kernel
/-- 日本国との平和条約の効力の発生及び日本国とアメリカ合衆国との間の安全保障条約第三条に基く行政協定の実施等に伴い国家公務員法等の一部を改正する等の法律 -条1項: 「第六条」 → 日本国との平和条約の効力の発生及び日本国とアメリカ合衆国との間の安全保障条約第三条に基く行政協定の実施等に伴い国家公務員法等の一部を改正する等の法律 -/
theorem fail_327AC0000000174_7d1a3ca4 : resolve T_327AC0000000174 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国との平和条約の効力の発生及び日本国とアメリカ合衆国との間の安全保障条約第三条に基く行政協定の実施等に伴い国家公務員法等の一部を改正する等の法律 -条1項: 「第七条」 → 日本国との平和条約の効力の発生及び日本国とアメリカ合衆国との間の安全保障条約第三条に基く行政協定の実施等に伴い国家公務員法等の一部を改正する等の法律 -/
theorem fail_327AC0000000174_0d38c129 : resolve T_327AC0000000174 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- 公共工事の前払金保証事業に関する法律 12条9項: 「第七項」 → 公共工事の前払金保証事業に関する法律 -/
theorem fail_327AC0000000184_f00a8322 : resolve T_327AC0000000184 ⟨[6], some 7, none⟩ = .missingPara := by decide +kernel
/-- 農地法 57条1項: 「第五十三条の五第一項」 → 土地区画整理法施行法 -/
theorem fail_327AC0000000229_f61419fc : resolve T_329AC0000000120 ⟨[53,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農地法 57条1項: 「第九十六条」 → 土地区画整理法施行法 -/
theorem fail_327AC0000000229_e644fa06 : resolve T_329AC0000000120 ⟨[96], none, none⟩ = .missingArticle := by decide +kernel
/-- 農地法 57条1項: 「第九十六条の四第一項」 → 土地区画整理法施行法 -/
theorem fail_327AC0000000229_87d60f7c : resolve T_329AC0000000120 ⟨[96,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農地法 57条1項: 「第八十九条の二第六項」 → 土地区画整理法施行法 -/
theorem fail_327AC0000000229_4a776cdb : resolve T_329AC0000000120 ⟨[89,2], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 農地法施行法 6条2項: 「第七十八条」 → 農地法 -/
theorem fail_327AC0000000230_1b1bd743 : resolve T_327AC0000000229 ⟨[78], none, none⟩ = .missingArticle := by decide +kernel
/-- 農地法施行法 7条1項: 「第六条第一項第二号」 → 農地法 -/
theorem fail_327AC0000000230_76e5e7e9 : resolve T_327AC0000000229 ⟨[6], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 農地法施行法 8条2項: 「第七条第一項第三号」 → 農地法 -/
theorem fail_327AC0000000230_eb6d9137 : resolve T_327AC0000000229 ⟨[7], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 農地法施行法 9条1項: 「同条第二項」 → 農地法 -/
theorem fail_327AC0000000230_11b95761 : resolve T_327AC0000000229 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 農地法施行法 12条1項: 「第七十一条」 → 農地法 -/
theorem fail_327AC0000000230_f5493fbe : resolve T_327AC0000000229 ⟨[71], none, none⟩ = .missingArticle := by decide +kernel
/-- 農地法施行法 12条1項: 「第七十四条」 → 農地法 -/
theorem fail_327AC0000000230_559f9ce3 : resolve T_327AC0000000229 ⟨[74], none, none⟩ = .missingArticle := by decide +kernel
/-- 農地法施行法 12条1項: 「第七十二条第一項」 → 農地法 -/
theorem fail_327AC0000000230_df53d6d1 : resolve T_327AC0000000229 ⟨[72], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農地法施行法 12条1項: 「第七十三条第一項」 → 農地法施行法 -/
theorem fail_327AC0000000230_448ee408 : resolve T_327AC0000000230 ⟨[73], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 農地法施行法 12条1項: 「第七十四条」 → 農地法施行法 -/
theorem fail_327AC0000000230_15843c9b : resolve T_327AC0000000230 ⟨[74], none, none⟩ = .missingArticle := by decide +kernel
/-- 防衛省の職員の給与等に関する法律 27条1項: 「第三項第六号」 → 防衛省の職員の給与等に関する法律 -/
theorem fail_327AC0000000266_7debf968 : resolve T_327AC0000000266 ⟨[4], some 3, some [6]⟩ = .missingItem := by decide +kernel
/-- 漁船損害等補償法 44_2条4項: 「第二項」 → 漁船損害等補償法 -/
theorem fail_327AC1000000028_71de639e : resolve T_327AC1000000028 ⟨[42], some 2, none⟩ = .missingPara := by decide +kernel
/-- 道路法 36条1項: 「第二条第一項第十七号」 → ガス事業法 -/
theorem fail_327AC1000000180_af3c83e1 : resolve T_329AC0000000051 ⟨[2], some 1, some [17]⟩ = .missingItem := by decide +kernel
/-- 道路法 36条1項: 「同項第三号」 → ガス事業法 -/
theorem fail_327AC1000000180_e4f96db2 : resolve T_329AC0000000051 ⟨[2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 道路法 36条1項: 「同項第十五号の四」 → ガス事業法 -/
theorem fail_327AC1000000180_f36a8ced : resolve T_329AC0000000051 ⟨[2], some 1, some [15,4]⟩ = .missingItem := by decide +kernel
/-- 道路法 47_10条4項: 「第二項第三号」 → 道路法 -/
theorem fail_327AC1000000180_923c5e7c : resolve T_327AC1000000180 ⟨[47,5], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- 道路法 -条1項: 「第七十四条第一号」 → 道路法 -/
theorem fail_327AC1000000180_31265520 : resolve T_327AC1000000180 ⟨[74], none, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw