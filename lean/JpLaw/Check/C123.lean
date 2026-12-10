import JpLaw.Basic
import JpLaw.Data.D005
import JpLaw.Data.D009
import JpLaw.Data.D058
import JpLaw.Data.D060
import JpLaw.Data.D061
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 地方法人税法施行令 3条2項: 「第百四十四条」 → 地方法人税法 -/
theorem fail_426CO0000000139_34179e9d : resolve T_426AC0000000011 ⟨[144], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方法人税法施行令 3条2項: 「第百四十四条の二の三」 → 地方法人税法 -/
theorem fail_426CO0000000139_36b7aaf5 : resolve T_426AC0000000011 ⟨[144,2,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の十第一項第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_48ad3511 : resolve T_425AC0000000027 ⟨[30,10], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の十一第一項第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_977effb8 : resolve T_425AC0000000027 ⟨[30,11], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の十二第一項第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_83ed7662 : resolve T_425AC0000000027 ⟨[30,12], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の十五の二第一項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_16be7d8b : resolve T_425AC0000000027 ⟨[30,15,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の四十四の三第一項第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_b8f3b266 : resolve T_425AC0000000027 ⟨[30,44,3], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の四十四の四第一項第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_f8cc60d6 : resolve T_425AC0000000027 ⟨[30,44,4], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の四十四の五第一項第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_4eceb514 : resolve T_425AC0000000027 ⟨[30,44,5], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 11条1項: 「第三十条の四十四の七第一項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_4a7e17b6 : resolve T_425AC0000000027 ⟨[30,44,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 19条1項: 「第十二条第五項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_e09fccd6 : resolve T_425AC0000000027 ⟨[12], some 5, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 19条1項: 「第三十条の五十一」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_7205ad42 : resolve T_425AC0000000027 ⟨[30,51], none, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 19条1項: 「第三十条の七第一項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_cb507deb : resolve T_425AC0000000027 ⟨[30,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 19条1項: 「第三十条の三十二第二項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_75092f43 : resolve T_425AC0000000027 ⟨[30,32], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 21条1項: 「第七十二条の五十九」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_6d1e1b0a : resolve T_425AC0000000027 ⟨[72,59], none, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 21条1項: 「第二百九十四条第三項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_48e0f5fb : resolve T_425AC0000000027 ⟨[294], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 21条1項: 「第七百三十九条の五第二項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律 -/
theorem fail_426CO0000000155_6f7b3b48 : resolve T_425AC0000000027 ⟨[739,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_ca6baa30 : resolve T_426CO0000000155 ⟨[34], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第三号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_f632d65f : resolve T_426CO0000000155 ⟨[34], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第四号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_bab5ca40 : resolve T_426CO0000000155 ⟨[34], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第六号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_34cc211c : resolve T_426CO0000000155 ⟨[34], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第七号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_71237ecd : resolve T_426CO0000000155 ⟨[34], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第九号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_18fd9020 : resolve T_426CO0000000155 ⟨[34], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第十一号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_27e6ed90 : resolve T_426CO0000000155 ⟨[34], some 1, some [11]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第十三号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_85bb668e : resolve T_426CO0000000155 ⟨[34], some 1, some [13]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第十六号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_622364de : resolve T_426CO0000000155 ⟨[34], some 1, some [16]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第十七号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_4853334b : resolve T_426CO0000000155 ⟨[34], some 1, some [17]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第二十一号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_56e84611 : resolve T_426CO0000000155 ⟨[34], some 1, some [21]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 34条1項: 「第二十二号」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_5b0db420 : resolve T_426CO0000000155 ⟨[34], some 1, some [22]⟩ = .missingItem := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第二項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_2b3f706a : resolve T_426CO0000000155 ⟨[32], some 2, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第三項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_b84cda98 : resolve T_426CO0000000155 ⟨[32], some 3, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第四項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_c5c7257a : resolve T_426CO0000000155 ⟨[32], some 4, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第五項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_da0cdbbb : resolve T_426CO0000000155 ⟨[32], some 5, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第六項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_e8006744 : resolve T_426CO0000000155 ⟨[32], some 6, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第七項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_91c20255 : resolve T_426CO0000000155 ⟨[32], some 7, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 1条1項: 「第八項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律施行令 -/
theorem fail_426CO0000000155_2f169c8c : resolve T_426CO0000000155 ⟨[32], some 8, none⟩ = .missingPara := by decide +kernel
/-- 国と民間企業との間の人事交流に関する法律施行令 2条4項: 「第百十三条第二項」 → 国と民間企業との間の人事交流に関する法律施行令 -/
theorem fail_426CO0000000193_a1d8a873 : resolve T_426CO0000000193 ⟨[113], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国と民間企業との間の人事交流に関する法律施行令 2条4項: 「第三項」 → 国と民間企業との間の人事交流に関する法律施行令 -/
theorem fail_426CO0000000193_fe838f7a : resolve T_426CO0000000193 ⟨[113], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 国と民間企業との間の人事交流に関する法律施行令 2条4項: 「第五項」 → 国と民間企業との間の人事交流に関する法律施行令 -/
theorem fail_426CO0000000193_2502f920 : resolve T_426CO0000000193 ⟨[113], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 国と民間企業との間の人事交流に関する法律施行令 2条4項: 「第八十二条第一項」 → 国と民間企業との間の人事交流に関する法律施行令 -/
theorem fail_426CO0000000193_c105d7f0 : resolve T_426CO0000000193 ⟨[82], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国と民間企業との間の人事交流に関する法律施行令 2条4項: 「第八十二条第五項」 → 国と民間企業との間の人事交流に関する法律施行令 -/
theorem fail_426CO0000000193_a7646f3e : resolve T_426CO0000000193 ⟨[82], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 子ども・子育て支援法施行令 15_3条2項: 「第三百二十八条」 → 子ども・子育て支援法 -/
theorem fail_426CO0000000213_573aa231 : resolve T_424AC0000000065 ⟨[328], none, none⟩ = .missingArticle := by decide +kernel
/-- 難病の患者に対する医療等に関する法律施行令 1条1項: 「第二百九十二条第一項第二号」 → 難病の患者に対する医療等に関する法律 -/
theorem fail_426CO0000000358_3095c7ab : resolve T_426AC0000000050 ⟨[292], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 難病の患者に対する医療等に関する法律施行令 1条1項: 「第三百二十八条」 → 難病の患者に対する医療等に関する法律 -/
theorem fail_426CO0000000358_d235f2a0 : resolve T_426AC0000000050 ⟨[328], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家戦略特別区域法施行規則 1条1項: 「第十二条の二第二号」 → 国家戦略特別区域法施行規則 -/
theorem fail_426M60000002020_b4ca89bb : resolve T_426M60000002020 ⟨[12,2], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律に規定する個人番号、個人番号カード、特定個人情報の提供等に関する命令 1条1項: 「第四十八条第二項」 → 行政手続における特定の個人を識別するための番号の利用等に関する法律に規定する個人番号、個人番号カード、特定個人情報の提供等に関する命令 -/
theorem fail_426M60000008085_6da92067 : resolve T_426M60000008085 ⟨[48], some 2, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律別表の主務省令で定める事務を定める命令 15_2条1項: 「第二項」 → 建築基準法 -/
theorem fail_426M6000000A005_72e3ea39 : resolve T_325AC0000000201 ⟨[77,62], some 2, none⟩ = .missingPara := by decide +kernel
/-- 行政手続における特定の個人を識別するための番号の利用等に関する法律別表の主務省令で定める事務を定める命令 19_2条1項: 「第二百三十六条の六十六第一項」 → 航空法施行規則 -/
theorem fail_426M6000000A005_96224b2e : resolve T_327M50000800056 ⟨[236,66], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 法人番号の指定等に関する省令 13条2項: 「同項第一号」 → 法人番号の指定等に関する省令 -/
theorem fail_426M60000040070_46b3afee : resolve T_426M60000040070 ⟨[13], some 1, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw