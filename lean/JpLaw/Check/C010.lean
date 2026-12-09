import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D004
import JpLaw.Data.D005
import JpLaw.Data.D008
import JpLaw.Data.D018
import JpLaw.Data.D048
import JpLaw.Data.D056
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 建設業法施行規則 3条3項: 「第八号」 → 建設業法 -/
theorem fail_324M50004000014_6ab4f244 : resolve T_324AC0000000100 ⟨[7], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13条3項: 「第八号」 → 建設業法 -/
theorem fail_324M50004000014_8e28dd20 : resolve T_324AC0000000100 ⟨[15], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第二号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_6e921103 : resolve T_324M50004000014 ⟨[4], some 1, some [2]⟩ = .deletedItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第二項第二号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_53fb04d0 : resolve T_324M50004000014 ⟨[4], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第三号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_f5b19e1e : resolve T_324M50004000014 ⟨[4], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第五号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_26ed5a37 : resolve T_324M50004000014 ⟨[4], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第六号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_ff986016 : resolve T_324M50004000014 ⟨[4], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第三項第二号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_036042ad : resolve T_324M50004000014 ⟨[4], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第三号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_8ef6d6f6 : resolve T_324M50004000014 ⟨[4], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第五号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_e61d67bb : resolve T_324M50004000014 ⟨[4], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_2条7項: 「第六号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_66b082b2 : resolve T_324M50004000014 ⟨[4], some 3, some [6]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 13_6条3項: 「前項第一号」 → 建設業法施行規則 -/
theorem fail_324M50004000014_40c0c7bb : resolve T_324M50004000014 ⟨[13,6], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 17_13条1項: 「第二十五号の三」 → 建設業法 -/
theorem fail_324M50004000014_9ba2e441 : resolve T_324AC0000000100 ⟨[27,18], some 1, some [25,3]⟩ = .missingItem := by decide +kernel
/-- 建設業法施行規則 17_32条5項: 「第三項」 → 建設業法 -/
theorem fail_324M50004000014_c6385546 : resolve T_324AC0000000100 ⟨[27,10], some 3, none⟩ = .missingPara := by decide +kernel
/-- 土地改良法施行規則 2条1項: 「第五条第四項」 → 土地改良法施行法 -/
theorem fail_324M50010000075_53267ff4 : resolve T_324AC0000000196 ⟨[5], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行規則 57_26条2項: 「第三項」 → 土地改良法施行規則 -/
theorem fail_324M50010000075_6d8b55be : resolve T_324M50010000075 ⟨[57,26], some 3, none⟩ = .missingPara := by decide +kernel
/-- 土地改良法施行規則 93条1項: 「第五条第二項」 → 土地改良法施行法 -/
theorem fail_324M50010000075_8a4a5ee5 : resolve T_324AC0000000196 ⟨[5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行規則 94条1項: 「第五条第三項」 → 土地改良法施行法 -/
theorem fail_324M50010000075_a7780b50 : resolve T_324AC0000000196 ⟨[5], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行規則 98条1項: 「第六条第二項」 → 土地改良法施行法 -/
theorem fail_324M50010000075_b8af26ae : resolve T_324AC0000000196 ⟨[6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行規則 103条1項: 「第七十六条の十八」 → 土地改良法施行規則 -/
theorem fail_324M50010000075_6a40f40e : resolve T_324M50010000075 ⟨[76,18], none, none⟩ = .missingArticle := by decide +kernel
/-- 労働委員会規則 7_4条1項: 「第五項」 → 労働委員会規則 -/
theorem fail_324M50100000001_3c0fe01e : resolve T_324M50100000001 ⟨[7,4], some 5, none⟩ = .missingPara := by decide +kernel
/-- 人事院規則一―四（現行の法律、命令及び規則の廃止） -条12項: 「第四条」 → 人事院規則一―四（現行の法律、命令及び規則の廃止） -/
theorem fail_324RJNJ01004000_ae62ebf7 : resolve T_324RJNJ01004000 ⟨[4], none, none⟩ = .missingArticle := by decide +kernel
/-- 相続税法 32条1項: 「第九百四条の二」 → 相続税法 -/
theorem fail_325AC0000000073_a7de23a9 : resolve T_325AC0000000073 ⟨[904,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 公立大学に置かれた文部事務官等の身分上の措置に関する法律 -条3項: 「第二十二条」 → 恩給法 -/
theorem fail_325AC0000000081_23a3cae9 : resolve T_212AC0000000048 ⟨[22], none, none⟩ = .deletedArticle := by decide +kernel
/-- 資産再評価法 8条2項: 「第六十三条第三項」 → 資産再評価法 -/
theorem fail_325AC0000000110_bd4e92cf : resolve T_325AC0000000110 ⟨[63], some 3, none⟩ = .missingPara := by decide +kernel
/-- 資産再評価法 17条4項: 「第四条」 → 企業合理化促進法 -/
theorem fail_325AC0000000110_875137cb : resolve T_327AC1000000005 ⟨[4], none, none⟩ = .deletedArticle := by decide +kernel
/-- 資産再評価法 39条1項: 「第六十四条第四項」 → 私立学校法 -/
theorem fail_325AC0000000110_106e6bd6 : resolve T_324AC0000000270 ⟨[64], some 4, none⟩ = .missingPara := by decide +kernel
/-- 資産再評価法 83条2項: 「第六十九条第二項」 → 資産再評価法 -/
theorem fail_325AC0000000110_61cfe1ce : resolve T_325AC0000000110 ⟨[69], some 2, none⟩ = .missingPara := by decide +kernel
/-- 資産再評価法 101条1項: 「第百十二条」 → 資産再評価法 -/
theorem fail_325AC0000000110_d929a645 : resolve T_325AC0000000110 ⟨[112], none, none⟩ = .deletedArticle := by decide +kernel
/-- 資産再評価法 107条2項: 「第三百四十三条」 → 商法 -/
theorem fail_325AC0000000110_849e552d : resolve T_132AC0000000048 ⟨[343], none, none⟩ = .deletedArticle := by decide +kernel
/-- 資産再評価法 107条3項: 「第百条」 → 商法 -/
theorem fail_325AC0000000110_9392c08b : resolve T_132AC0000000048 ⟨[100], none, none⟩ = .deletedArticle := by decide +kernel
/-- 資産再評価法 109_2条1項: 「第二百八十八条ノ二第一項」 → 商法 -/
theorem fail_325AC0000000110_1c251aa6 : resolve T_132AC0000000048 ⟨[288,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 国家公務員等の旅費に関する法律 -条1項: 「第十三条」 → 国家公務員等の旅費に関する法律 -/
theorem fail_325AC0000000114_8b799455 : resolve T_325AC0000000114 ⟨[13], none, none⟩ = .missingArticle := by decide +kernel
/-- 造船法 27条1項: 「第五十八条」 → 造船法 -/
theorem fail_325AC0000000129_91fc735b : resolve T_325AC0000000129 ⟨[58], none, none⟩ = .missingArticle := by decide +kernel
/-- 電波法 38_31条6項: 「第三項」 → 電波法 -/
theorem fail_325AC0000000131_c9d53d3c : resolve T_325AC0000000131 ⟨[38,15], some 3, none⟩ = .missingPara := by decide +kernel
/-- 国会議員の選挙等の執行経費の基準に関する法律 7条2項: 「第一号」 → 国会議員の選挙等の執行経費の基準に関する法律 -/
theorem fail_325AC0000000179_d85bc915 : resolve T_325AC0000000179 ⟨[7], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 国会議員の選挙等の執行経費の基準に関する法律 7条2項: 「第五号」 → 国会議員の選挙等の執行経費の基準に関する法律 -/
theorem fail_325AC0000000179_1e5d221a : resolve T_325AC0000000179 ⟨[7], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 建築基準法 27条3項: 「第四号」 → 建築基準法 -/
theorem fail_325AC0000000201_bd9d2ae8 : resolve T_325AC0000000201 ⟨[27], some 3, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法 88条1項: 「第一項第一号」 → 建築基準法 -/
theorem fail_325AC0000000201_1f4ce978 : resolve T_325AC0000000201 ⟨[88], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 建築基準法 88条1項: 「第二号」 → 建築基準法 -/
theorem fail_325AC0000000201_591d1879 : resolve T_325AC0000000201 ⟨[88], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 建築基準法 88条1項: 「同項第三号」 → 建築基準法 -/
theorem fail_325AC0000000201_29d976d8 : resolve T_325AC0000000201 ⟨[88], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方税法 23条1項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_325AC0000000226_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法 32条3項: 「第八項」 → 所得税法 -/
theorem fail_325AC0000000226_56fedf61 : resolve T_340AC0000000033 ⟨[2], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地方税法 72_58条1項: 「第四項」 → 地方税法 -/
theorem fail_325AC0000000226_3b7a4114 : resolve T_325AC0000000226 ⟨[72,58], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方税法 180条2項: 「同項第一号」 → 地方税法 -/
theorem fail_325AC0000000226_e2c98cd6 : resolve T_325AC0000000226 ⟨[180], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方税法 328_10条1項: 「同条第四項」 → 地方税法 -/
theorem fail_325AC0000000226_e89754b3 : resolve T_325AC0000000226 ⟨[329], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方税法 448条3項: 「同項第二号」 → 地方税法 -/
theorem fail_325AC0000000226_786e5086 : resolve T_325AC0000000226 ⟨[448], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方税法 757条1項: 「第二条第一項第九号」 → 租税特別措置の適用状況の透明化等に関する法律 -/
theorem fail_325AC0000000226_dd5ff319 : resolve T_422AC0000000008 ⟨[2], some 1, some [9]⟩ = .missingItem := by decide +kernel

end JpLaw