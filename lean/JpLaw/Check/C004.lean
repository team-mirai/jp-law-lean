import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D002
import JpLaw.Data.D005
import JpLaw.Data.D018
import JpLaw.Data.D050
import JpLaw.Data.D057
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 金融機関再建整備法 25_2条3項: 「第二百十三条第二項」 → 商法 -/
theorem fail_321AC0000000039_b3b575b1 : resolve T_132AC0000000048 ⟨[213], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_4条2項: 「第三条第二項」 → 信託法 -/
theorem fail_321AC0000000039_31dfc83a : resolve T_418AC0000000108 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第二百十四条第一項」 → 商法 -/
theorem fail_321AC0000000039_8124c211 : resolve T_132AC0000000048 ⟨[214], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第三項」 → 商法 -/
theorem fail_321AC0000000039_fd533f6a : resolve T_132AC0000000048 ⟨[214], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第二百十五条」 → 商法 -/
theorem fail_321AC0000000039_c4a649fb : resolve T_132AC0000000048 ⟨[215], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第二百二十条第一項」 → 商法 -/
theorem fail_321AC0000000039_f48c9667 : resolve T_132AC0000000048 ⟨[220], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第三項」 → 商法 -/
theorem fail_321AC0000000039_283a7db6 : resolve T_132AC0000000048 ⟨[220], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第二百十五条第一項」 → 商法 -/
theorem fail_321AC0000000039_1f686e58 : resolve T_132AC0000000048 ⟨[215], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条2項: 「第二項」 → 商法 -/
theorem fail_321AC0000000039_5a4f3953 : resolve T_132AC0000000048 ⟨[215], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条4項: 「第三百九十二条」 → 商法 -/
theorem fail_321AC0000000039_68cda027 : resolve T_132AC0000000048 ⟨[392], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条4項: 「第三百九十三条」 → 商法 -/
theorem fail_321AC0000000039_487cdab7 : resolve T_132AC0000000048 ⟨[393], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条4項: 「第百三十五条ノ二十四」 → 非訟事件手続法 -/
theorem fail_321AC0000000039_aadc022c : resolve T_423AC0000000051 ⟨[135,24], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条4項: 「第百三十五条ノ四十三」 → 非訟事件手続法 -/
theorem fail_321AC0000000039_6a0a9dcb : resolve T_423AC0000000051 ⟨[135,43], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融機関再建整備法 25_7条4項: 「第百三十五条ノ四十六」 → 非訟事件手続法 -/
theorem fail_321AC0000000039_a461564d : resolve T_423AC0000000051 ⟨[135,46], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融機関再建整備法 25_13条2項: 「第三項」 → 金融機関再建整備法 -/
theorem fail_321AC0000000039_73ca9d01 : resolve T_321AC0000000039 ⟨[25,13], some 3, none⟩ = .missingPara := by decide +kernel
/-- 金融機関再建整備法 25_16条1項: 「第二百条第二項」 → 商法 -/
theorem fail_321AC0000000039_06db98f0 : resolve T_132AC0000000048 ⟨[200], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_16条3項: 「第百二十五条第二項」 → 商法 -/
theorem fail_321AC0000000039_6639a6fe : resolve T_132AC0000000048 ⟨[125], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_16条3項: 「第三項」 → 商法 -/
theorem fail_321AC0000000039_3f7f6409 : resolve T_132AC0000000048 ⟨[125], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_18条1項: 「第二百十三条」 → 商法 -/
theorem fail_321AC0000000039_9bb88719 : resolve T_132AC0000000048 ⟨[213], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 25_18条1項: 「第二百二十条」 → 商法 -/
theorem fail_321AC0000000039_cb790810 : resolve T_132AC0000000048 ⟨[220], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 37_4条1項: 「第五号」 → 金融機関再建整備法 -/
theorem fail_321AC0000000039_9c43bc0b : resolve T_321AC0000000039 ⟨[37], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 金融機関再建整備法 53条1項: 「第二百八十五条」 → 商法 -/
theorem fail_321AC0000000039_5ad21c2b : resolve T_132AC0000000048 ⟨[285], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 53条1項: 「第二百八十五条ノ七」 → 商法 -/
theorem fail_321AC0000000039_fe04ec32 : resolve T_132AC0000000048 ⟨[285,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 53_2条1項: 「第四百十九条」 → 商法 -/
theorem fail_321AC0000000039_3331e6d7 : resolve T_132AC0000000048 ⟨[419], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 53_2条1項: 「第四百二十一条」 → 商法 -/
theorem fail_321AC0000000039_5cd9b9de : resolve T_132AC0000000048 ⟨[421], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 53_2条1項: 「第四百二十二条第一項」 → 商法 -/
theorem fail_321AC0000000039_0b42d118 : resolve T_132AC0000000048 ⟨[422], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法 57_2条1項: 「第二十五条の六」 → 金融機関再建整備法 -/
theorem fail_321AC0000000039_1d6aa381 : resolve T_321AC0000000039 ⟨[25,6], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 3条1項: 「第二百八十六条」 → 商法 -/
theorem fail_321AC0000000040_d7b705e5 : resolve T_132AC0000000048 ⟨[286], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 3条1項: 「第二百八十七条」 → 商法 -/
theorem fail_321AC0000000040_0d514afb : resolve T_132AC0000000048 ⟨[287], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 3条1項: 「第二百九十一条第四項」 → 商法 -/
theorem fail_321AC0000000040_3c66edcc : resolve T_132AC0000000048 ⟨[291], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 6条1項: 「第百六十六条第一項第一号」 → 商法 -/
theorem fail_321AC0000000040_f8e93bb2 : resolve T_132AC0000000048 ⟨[166], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 6条1項: 「第八号」 → 商法 -/
theorem fail_321AC0000000040_087dc534 : resolve T_132AC0000000048 ⟨[166], some 1, some [8]⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 11条1項: 「第二百四十二条第二項」 → 商法 -/
theorem fail_321AC0000000040_feb0f185 : resolve T_132AC0000000048 ⟨[242], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 18_2条2項: 「第百条第二項」 → 商法 -/
theorem fail_321AC0000000040_138e6a49 : resolve T_132AC0000000048 ⟨[100], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 18_2条2項: 「第三項」 → 商法 -/
theorem fail_321AC0000000040_0cfb8073 : resolve T_132AC0000000048 ⟨[100], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 18_2条3項: 「第百条第一項」 → 商法 -/
theorem fail_321AC0000000040_c1c90bce : resolve T_132AC0000000048 ⟨[100], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 18_2条3項: 「第三百七十六条第二項」 → 商法 -/
theorem fail_321AC0000000040_ebc807e4 : resolve T_132AC0000000048 ⟨[376], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_2条2項: 「第二百八条」 → 商法 -/
theorem fail_321AC0000000040_cde9d631 : resolve T_132AC0000000048 ⟨[208], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_2条2項: 「第二百九条第四項」 → 商法 -/
theorem fail_321AC0000000040_63c73b80 : resolve T_132AC0000000048 ⟨[209], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_3条3項: 「第二百八十八条ノ二」 → 商法 -/
theorem fail_321AC0000000040_14b6b578 : resolve T_132AC0000000048 ⟨[288,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_6条1項: 「第二百五十四条第一項」 → 商法 -/
theorem fail_321AC0000000040_888b85a4 : resolve T_132AC0000000048 ⟨[254], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_6条1項: 「第二百五十七条」 → 商法 -/
theorem fail_321AC0000000040_1c9c3c82 : resolve T_132AC0000000048 ⟨[257], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_6条1項: 「第二百八十条」 → 商法 -/
theorem fail_321AC0000000040_1d4237a0 : resolve T_132AC0000000048 ⟨[280], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 29_7条1項: 「第四百十七条」 → 商法 -/
theorem fail_321AC0000000040_46a96fb0 : resolve T_132AC0000000048 ⟨[417], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 30_2条1項: 「第三百四十七条第一項」 → 商法 -/
theorem fail_321AC0000000040_9d270de1 : resolve T_132AC0000000048 ⟨[347], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第百六十五条」 → 商法 -/
theorem fail_321AC0000000040_e2e66220 : resolve T_132AC0000000048 ⟨[165], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第百七十三条」 → 商法 -/
theorem fail_321AC0000000040_131ed312 : resolve T_132AC0000000048 ⟨[173], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第百八十一条」 → 商法 -/
theorem fail_321AC0000000040_aa774497 : resolve T_132AC0000000048 ⟨[181], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第百八十四条第二項」 → 商法 -/
theorem fail_321AC0000000040_5183b37d : resolve T_132AC0000000048 ⟨[184], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第百八十五条」 → 商法 -/
theorem fail_321AC0000000040_cefd1e28 : resolve T_132AC0000000048 ⟨[185], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第百八十七条」 → 商法 -/
theorem fail_321AC0000000040_00a9f3e4 : resolve T_132AC0000000048 ⟨[187], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 31条1項: 「第二百八十条ノ八」 → 商法 -/
theorem fail_321AC0000000040_a5d0b6d3 : resolve T_132AC0000000048 ⟨[280,8], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 34条3項: 「第二百二条」 → 商法 -/
theorem fail_321AC0000000040_a7cef35e : resolve T_132AC0000000048 ⟨[202], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 34_5条2項: 「第二百八十八条」 → 商法 -/
theorem fail_321AC0000000040_82f4e7d4 : resolve T_132AC0000000048 ⟨[288], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 34_9条3項: 「第九条第五項」 → 法人税法 -/
theorem fail_321AC0000000040_32382d0c : resolve T_340AC0000000034 ⟨[9], some 5, none⟩ = .missingPara := by decide +kernel
/-- 企業再建整備法 34_9条3項: 「第七百四十四条第十三項」 → 地方税法 -/
theorem fail_321AC0000000040_dccef423 : resolve T_325AC0000000226 ⟨[744], some 13, none⟩ = .missingPara := by decide +kernel
/-- 企業再建整備法 35_5条1項: 「第三百七十五条第一項」 → 商法 -/
theorem fail_321AC0000000040_93761dc3 : resolve T_132AC0000000048 ⟨[375], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 39条1項: 「第二百八十五条ノ二」 → 商法 -/
theorem fail_321AC0000000040_5a42fc9f : resolve T_132AC0000000048 ⟨[285,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 39条1項: 「第二百八十五条ノ三」 → 商法 -/
theorem fail_321AC0000000040_11e0d8b9 : resolve T_132AC0000000048 ⟨[285,3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 39条1項: 「第二百八十五条ノ五」 → 商法 -/
theorem fail_321AC0000000040_c922724c : resolve T_132AC0000000048 ⟨[285,5], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 39条1項: 「第二百八十五条ノ七」 → 商法 -/
theorem fail_321AC0000000040_fe04ec32 : resolve T_132AC0000000048 ⟨[285,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法 53条1項: 「第三百九十八条」 → 商法 -/
theorem fail_321AC0000000040_59abadb0 : resolve T_132AC0000000048 ⟨[398], none, none⟩ = .deletedArticle := by decide +kernel
/-- 物価統制令 41条1項: 「第十一条第二項」 → 物価統制令 -/
theorem fail_321IO0000000118_0baab8c7 : resolve T_321IO0000000118 ⟨[11], some 2, none⟩ = .missingPara := by decide +kernel
/-- 物価統制令 41条1項: 「第二十四条」 → 物価統制令 -/
theorem fail_321IO0000000118_2e28666c : resolve T_321IO0000000118 ⟨[24], none, none⟩ = .deletedArticle := by decide +kernel
/-- 物価統制令 41条1項: 「第二十九条」 → 物価統制令 -/
theorem fail_321IO0000000118_ec08f700 : resolve T_321IO0000000118 ⟨[29], none, none⟩ = .deletedArticle := by decide +kernel
/-- 物価統制令 45条2項: 「第四十三条第三項」 → 物価統制令 -/
theorem fail_321IO0000000118_96e6cfaf : resolve T_321IO0000000118 ⟨[43], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 物価統制令 47条1項: 「第四条ノ四第一項」 → 物価統制令 -/
theorem fail_321IO0000000118_71917fd1 : resolve T_321IO0000000118 ⟨[4,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 会社経理応急措置法施行令 1条1項: 「第二百八十六条」 → 商法 -/
theorem fail_321IO0000000391_d7b705e5 : resolve T_132AC0000000048 ⟨[286], none, none⟩ = .deletedArticle := by decide +kernel
/-- 会社経理応急措置法施行令 1条1項: 「第二百八十七条」 → 商法 -/
theorem fail_321IO0000000391_0d514afb : resolve T_132AC0000000048 ⟨[287], none, none⟩ = .deletedArticle := by decide +kernel
/-- 会社経理応急措置法施行令 1条1項: 「第二百九十一条第四項」 → 商法 -/
theorem fail_321IO0000000391_3c66edcc : resolve T_132AC0000000048 ⟨[291], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 会社経理応急措置法施行令 6条1項: 「第六十二条ノ二」 → 公証人法 -/
theorem fail_321IO0000000391_fa3e2863 : resolve T_141AC0000000053 ⟨[62,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社経理応急措置法施行令 8_3条2項: 「第二十九条第三項」 → 鉄道抵当法 -/
theorem fail_321IO0000000391_57d0a9fa : resolve T_138AC0000000053 ⟨[29], some 3, none⟩ = .missingPara := by decide +kernel
/-- 会社経理応急措置法施行令 8_3条2項: 「第三十条第二項」 → 鉄道抵当法 -/
theorem fail_321IO0000000391_c7a18a88 : resolve T_138AC0000000053 ⟨[30], some 2, none⟩ = .missingPara := by decide +kernel
/-- 会社経理応急措置法施行令 9条1項: 「前条第二項」 → 会社経理応急措置法施行令 -/
theorem fail_321IO0000000391_e9761c8d : resolve T_321IO0000000391 ⟨[8,7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 会社経理応急措置法施行令 9条1項: 「同条第三項」 → 会社経理応急措置法施行令 -/
theorem fail_321IO0000000391_a71c7bb8 : resolve T_321IO0000000391 ⟨[8,7], some 3, none⟩ = .missingPara := by decide +kernel
/-- 会社経理応急措置法施行令 15条3項: 「第三百四条」 → 商法 -/
theorem fail_321IO0000000391_476c9199 : resolve T_132AC0000000048 ⟨[304], none, none⟩ = .deletedArticle := by decide +kernel
/-- 会社経理応急措置法施行令 15条3項: 「第三百二十九条」 → 商法 -/
theorem fail_321IO0000000391_3aacd896 : resolve T_132AC0000000048 ⟨[329], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関再建整備法施行令 9条2項: 「第百五条第三項」 → 金融機関再建整備法施行令 -/
theorem fail_321IO0000000499_f4861be1 : resolve T_321IO0000000499 ⟨[105], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 1条3項: 「第三条第二項」 → 信託法 -/
theorem fail_321IO0000000501_31dfc83a : resolve T_418AC0000000108 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 企業再建整備法施行令 3_2条1項: 「第百六十八条第一項第五号」 → 商法 -/
theorem fail_321IO0000000501_84e45d8a : resolve T_132AC0000000048 ⟨[168], some 1, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 3_2条1項: 「第六号」 → 商法 -/
theorem fail_321IO0000000501_16947b60 : resolve T_132AC0000000048 ⟨[168], some 1, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 3_2条2項: 「第百七十五条第二項第七号」 → 商法 -/
theorem fail_321IO0000000501_297747e9 : resolve T_132AC0000000048 ⟨[175], some 2, some [7]⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 3_2条2項: 「第二百八十条ノ六第三号」 → 商法 -/
theorem fail_321IO0000000501_78007a83 : resolve T_132AC0000000048 ⟨[280,6], none, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 6_3条2項: 「第二百八十八条」 → 商法 -/
theorem fail_321IO0000000501_82f4e7d4 : resolve T_132AC0000000048 ⟨[288], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 6_4条1項: 「第九条第五項」 → 法人税法 -/
theorem fail_321IO0000000501_32382d0c : resolve T_340AC0000000034 ⟨[9], some 5, none⟩ = .missingPara := by decide +kernel
/-- 企業再建整備法施行令 8条2項: 「第二百五十六条第三項」 → 商法 -/
theorem fail_321IO0000000501_7c101cce : resolve T_132AC0000000048 ⟨[256], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 8条2項: 「第二百八十条」 → 商法 -/
theorem fail_321IO0000000501_1d4237a0 : resolve T_132AC0000000048 ⟨[280], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 18条1項: 「第千五十一条」 → 民法 -/
theorem fail_321IO0000000501_afe771ab : resolve T_129AC0000000089 ⟨[1051], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 19条2項: 「第二百十四条第二項」 → 商法 -/
theorem fail_321IO0000000501_0aaa5443 : resolve T_132AC0000000048 ⟨[214], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 19条2項: 「第三項」 → 商法 -/
theorem fail_321IO0000000501_fd533f6a : resolve T_132AC0000000048 ⟨[214], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 19条3項: 「第三百九十二条」 → 商法 -/
theorem fail_321IO0000000501_68cda027 : resolve T_132AC0000000048 ⟨[392], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 19条3項: 「第三百九十三条」 → 商法 -/
theorem fail_321IO0000000501_487cdab7 : resolve T_132AC0000000048 ⟨[393], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 19条3項: 「第百三十五条ノ二十四」 → 非訟事件手続法 -/
theorem fail_321IO0000000501_aadc022c : resolve T_423AC0000000051 ⟨[135,24], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 19条3項: 「第百三十五条ノ四十三」 → 非訟事件手続法 -/
theorem fail_321IO0000000501_6a0a9dcb : resolve T_423AC0000000051 ⟨[135,43], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 19条3項: 「第百三十五条ノ四十六」 → 非訟事件手続法 -/
theorem fail_321IO0000000501_a461564d : resolve T_423AC0000000051 ⟨[135,46], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 25条1項: 「第二百四十一条第二項」 → 商法 -/
theorem fail_321IO0000000501_2f8f13c6 : resolve T_132AC0000000048 ⟨[241], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 27条1項: 「第二百条第二項」 → 商法 -/
theorem fail_321IO0000000501_06db98f0 : resolve T_132AC0000000048 ⟨[200], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 27条3項: 「第百二十五条第二項」 → 商法 -/
theorem fail_321IO0000000501_6639a6fe : resolve T_132AC0000000048 ⟨[125], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 27条3項: 「第三項」 → 商法 -/
theorem fail_321IO0000000501_3f7f6409 : resolve T_132AC0000000048 ⟨[125], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 29条1項: 「第二百十三条」 → 商法 -/
theorem fail_321IO0000000501_9bb88719 : resolve T_132AC0000000048 ⟨[213], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 29条1項: 「第二百二十条」 → 商法 -/
theorem fail_321IO0000000501_cb790810 : resolve T_132AC0000000048 ⟨[220], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 30条4項: 「第三百七十六条第二項」 → 商法 -/
theorem fail_321IO0000000501_ebc807e4 : resolve T_132AC0000000048 ⟨[376], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 30条4項: 「第三項」 → 商法 -/
theorem fail_321IO0000000501_bee40425 : resolve T_132AC0000000048 ⟨[376], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 32条1項: 「第二百四十一条第一項」 → 商法 -/
theorem fail_321IO0000000501_8adeb023 : resolve T_132AC0000000048 ⟨[241], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行令 35条1項: 「第三十七条」 → 企業再建整備法施行令 -/
theorem fail_321IO0000000501_16dffb70 : resolve T_321IO0000000501 ⟨[37], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 35条1項: 「第四十二条」 → 企業再建整備法施行令 -/
theorem fail_321IO0000000501_7828ef38 : resolve T_321IO0000000501 ⟨[42], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 35条1項: 「第五十四条」 → 企業再建整備法施行令 -/
theorem fail_321IO0000000501_824c0e60 : resolve T_321IO0000000501 ⟨[54], none, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令 35条1項: 「第六十条第四号」 → 企業再建整備法施行令 -/
theorem fail_321IO0000000501_6fc894e0 : resolve T_321IO0000000501 ⟨[60], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 金融機関再建整備法施行規則 40_2条2項: 「第三十七条の二第一項」 → 金融機関再建整備法施行規則 -/
theorem fail_321M30000640001_79e98093 : resolve T_321M30000640001 ⟨[37,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第二条第一号」 → 企業再建整備法 -/
theorem fail_321M30000F50001_933ea9b6 : resolve T_321AC0000000040 ⟨[2], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第二百八十六条」 → 商法 -/
theorem fail_321M30000F50001_d7b705e5 : resolve T_132AC0000000048 ⟨[286], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第二百八十七条」 → 商法 -/
theorem fail_321M30000F50001_0d514afb : resolve T_132AC0000000048 ⟨[287], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第二百九十一条第四項」 → 商法 -/
theorem fail_321M30000F50001_3c66edcc : resolve T_132AC0000000048 ⟨[291], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第十九条」 → 物価統制令 -/
theorem fail_321M30000F50001_373145b1 : resolve T_321IO0000000118 ⟨[19], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行規則 7条1項: 「第十条第二項」 → 企業再建整備法施行規則 -/
theorem fail_321M30000F50001_8f8f5ff0 : resolve T_321M30000F50001 ⟨[10], some 2, none⟩ = .missingPara := by decide +kernel
/-- 企業再建整備法施行規則 7条1項: 「第三十四条の七」 → 企業再建整備法 -/
theorem fail_321M30000F50001_f287f913 : resolve T_321AC0000000040 ⟨[34,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 企業再建整備法施行規則 7条1項: 「第二百九十七条」 → 商法 -/
theorem fail_321M30000F50001_f94d1767 : resolve T_132AC0000000048 ⟨[297], none, none⟩ = .deletedArticle := by decide +kernel
/-- 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） 13条1項: 「第五条」 → 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） -/
theorem fail_322AC0000000042_6541642f : resolve T_322AC0000000042 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） 13条1項: 「第八条」 → 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） -/
theorem fail_322AC0000000042_5eb6be2d : resolve T_322AC0000000042 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 労働者災害補償保険法 36条1項: 「同条第六号」 → 労働者災害補償保険法 -/
theorem fail_322AC0000000050_f123fd6c : resolve T_322AC0000000050 ⟨[34], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 労働者災害補償保険法 36条1項: 「第七号」 → 労働者災害補償保険法 -/
theorem fail_322AC0000000050_80eb06ee : resolve T_322AC0000000050 ⟨[34], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 労働者災害補償保険法 42条2項: 「第五十八条第一項」 → 労働者災害補償保険法 -/
theorem fail_322AC0000000050_2ac6f6c9 : resolve T_322AC0000000050 ⟨[58], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 労働者災害補償保険法 42条2項: 「第六十条の二第一項」 → 労働者災害補償保険法 -/
theorem fail_322AC0000000050_51b4e514 : resolve T_322AC0000000050 ⟨[60,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 労働者災害補償保険法 42条2項: 「第六十一条第一項」 → 労働者災害補償保険法 -/
theorem fail_322AC0000000050_0274f214 : resolve T_322AC0000000050 ⟨[61], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） 2_2条4項: 「第十三項」 → 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） -/
theorem fail_322AC0000000054_28143b45 : resolve T_322AC0000000054 ⟨[7,9], some 13, none⟩ = .missingPara := by decide +kernel
/-- 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） 2_2条4項: 「第十四項」 → 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） -/
theorem fail_322AC0000000054_046241cc : resolve T_322AC0000000054 ⟨[7,9], some 14, none⟩ = .missingPara := by decide +kernel
/-- 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） 3条3項: 「第十一条第五項」 → 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） -/
theorem fail_322AC0000000054_90e5fd7c : resolve T_322AC0000000054 ⟨[11], some 5, none⟩ = .missingPara := by decide +kernel
/-- 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） 4条1項: 「第五条」 → 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） -/
theorem fail_322AC0000000054_ecb71dd2 : resolve T_322AC0000000054 ⟨[5], none, none⟩ = .deletedArticle := by decide +kernel
/-- 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） 6条1項: 「第十二条」 → 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） -/
theorem fail_322AC0000000054_c62c697d : resolve T_322AC0000000054 ⟨[12], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法 251_3条8項: 「第六項」 → 地方自治法 -/
theorem fail_322AC0000000067_f0440012 : resolve T_322AC0000000067 ⟨[250,14], some 6, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法 251_3条11項: 「第七項」 → 地方自治法 -/
theorem fail_322AC0000000067_b5b23298 : resolve T_322AC0000000067 ⟨[250,14], some 7, none⟩ = .missingPara := by decide +kernel
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） 1344条1項: 「第七十一条」 → 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） -/
theorem fail_322AC0000000109_07dc3e91 : resolve T_322AC0000000109 ⟨[71], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） 1344条1項: 「第七十六条」 → 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） -/
theorem fail_322AC0000000109_a969b8cc : resolve T_322AC0000000109 ⟨[76], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） 1344条1項: 「第千三百一条」 → 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） -/
theorem fail_322AC0000000109_5fc17fcb : resolve T_322AC0000000109 ⟨[1301], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員法 8条4項: 「第八十一条の二第二項第三号」 → 国家公務員法 -/
theorem fail_322AC0000000120_d481e1b2 : resolve T_322AC0000000120 ⟨[81,2], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 農業協同組合法 73条2項: 「同項第二号」 → 農業協同組合法 -/
theorem fail_322AC0000000132_fcd24544 : resolve T_322AC0000000132 ⟨[54,5], some 3, some [2]⟩ = .missingItem := by decide +kernel

end JpLaw