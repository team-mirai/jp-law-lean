import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D005
import JpLaw.Data.D006
import JpLaw.Data.D007
import JpLaw.Data.D008
import JpLaw.Data.D009
import JpLaw.Data.D010
import JpLaw.Data.D011
import JpLaw.Data.D012
import JpLaw.Data.D016
import JpLaw.Data.D017
import JpLaw.Data.D018
import JpLaw.Data.D019
import JpLaw.Data.D020
import JpLaw.Data.D022
import JpLaw.Data.D024
import JpLaw.Data.D025
import JpLaw.Data.D026
import JpLaw.Data.D027
import JpLaw.Data.D028
import JpLaw.Data.D029
import JpLaw.Data.D030
import JpLaw.Data.D031
import JpLaw.Data.D032
import JpLaw.Data.D033
import JpLaw.Data.D034
import JpLaw.Data.D035
import JpLaw.Data.D036
import JpLaw.Data.D037
import JpLaw.Data.D038
import JpLaw.Data.D040
import JpLaw.Data.D043
import JpLaw.Data.D044
import JpLaw.Data.D045
import JpLaw.Data.D047
import JpLaw.Data.D048
import JpLaw.Data.D050
import JpLaw.Data.D052
import JpLaw.Data.D053
import JpLaw.Data.D055
import JpLaw.Data.D057
import JpLaw.Data.D058
import JpLaw.Data.D060
import JpLaw.Data.D061
import JpLaw.Data.D068
import JpLaw.Data.D070
import JpLaw.Data.D071
import JpLaw.Data.D073
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 昭和二十一年法律第二十四号（法人に対する政府の財政援助の制限に関する法律）: 2 distinct references resolve -/
theorem refs_ok_321AC0000000024 : checkGroupsT [(T_321AC0000000024, "2||;2|2|")] = true := by native_decide
/-- 労働関係調整法: 20 distinct references resolve -/
theorem refs_ok_321AC0000000025 : checkGroupsT [(T_321AC0000000025, "10||;12|1|;18||;18||4;21|1|;30||;31.2||;35.2||;35.2|3|;35.3|2|2;37||;38||;39||;39|1|;39|2|;39|3|;39|4|"), (T_323AC0000000257, "25||"), (T_324AC0000000174, "19.10|1|;20||")] = true := by native_decide
/-- 金融機関再建整備法: 196 distinct references resolve -/
theorem refs_ok_321AC0000000039 : checkGroupsT [(T_321AC0000000006, "1|1|;10||;14||;16||;17||;18|2|;22|2|;24|1|;27||2;32|3|;8|1|;9|1|"), (T_321AC0000000007, "39||"), (T_321AC0000000039, "10|1|;10|2|;11||;13|1|;13|1|1;13|1|2;13|2|;13|3|;13|4|;14|1|;14|1|1;14|1|2;14|2|;15|1|;15|2|;16|1|;17|1|;17|2|;18||1;18||2;19||;20|1|2;20|2|;20|3|;21||;23||;23|1|;23|1|3;23|1|4;24||;24|1|;24|1|1;24|1|10;24|1|2;24|1|3;24|1|4;24|1|5;24|1|6;24|1|7;24|1|8;24|1|9;25||;25|1|;25|1|2;25|1|3;25|3|;25|4|;25.11||;25.12||;25.16|1|;25.16|2|;25.19|1|;25.2|1|;25.20|1|;25.21||;25.3|1|;25.3|3|;25.4||;25.4|1|;25.4|2|;25.5|1|;25.5|2|;25.5|4|2;25.7||;25.7|1|;25.7|2|;25.7|5|;25.8|1|;25.8|2|;25.9||;25.9|1|;26||;26|1|;26|2|;26|3|;26|4|;26|5|;26|6|;26|7|;26|8|;26.2|1|;26.2|2|;26.2|3|;27||;27|1|;27|2|;28|1|;28|2|;29||;30|2|;31|1|;33|1|;33|2|;34|1|;34|3|;35|1|;36||;36|1|;36|2|;36|3|;37||;37|1|;37|1|2;37.10||;37.2||;37.2|1|1;37.2|1|2;37.2|1|3;37.2|1|4;37.2|1|5;37.2|3|;37.3||;37.3|1|;37.3|2|;37.3|2|1;37.3|2|2;37.3|3|;37.4||;37.5||;37.6||;37.7|2|;37.7|4|;37.8||;38||;38|1|;38.2|2|;38.3||;38.4||;38.4|1|;38.5||;38.5|1|;38.5|2|;38.6|2|;38.7|2|;38.8|1|;38.8|2|;38.8|3|;38.8|4|;38.9|1|;39|1|;39|2|;4|1|;40|1|;41|1|;41|2|;41|3|;42|2|;42|3|;42.4|1|;42.4|3|;42.4|4|;43||;45|1|;45|2|;47||;48|2|;50|1|;50|2|;50|3|;51|1|;51|2|;57|1|;59||;59|1|;59|4|;6||;63||;63||9;63.2||;65||;7||;7|1|;7|3|;8|1|;8|2|;9||"), (T_321AC0000000040, "12||;18||;19||;36|1|1;6||10"), (T_321M30000640001, "64|2|"), (T_322IO0000000074, "1||")] = true := by native_decide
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
/-- 企業再建整備法: 208 distinct references resolve -/
theorem refs_ok_321AC0000000040 : checkGroupsT [(T_129AC0000000089, "192||;194||"), (T_138AC0000000053, "20||;4||"), (T_138AC0000000054, "13|2|;14|2|"), (T_138AC0000000055, "3||"), (T_202AC1000000016, "13||"), (T_214AC0000000009, "5||"), (T_321AC0000000007, "10||;11||;13||;14|1|;15||;15|3|;16|1|;16|3|;16|5|;17||;17|2|;17|3|;17|5|;19||;21||;22||;23||;23|2|;3|1|;5||;6||;7||;8|6|;9||"), (T_321AC0000000039, "37||;37|1|1;37.2||;37.3||;37.9||"), (T_321AC0000000040, "10||;10|1|;10|2|;10|3|;11||;13||;13.2||;14|1|;14|2|;15||;15|1|;15|2|;15|3|;15|4|;16||;17|1|;17|2|;17|3|;18||;18.2||;18.2|1|;18.2|2|;18.2|3|;18.2|4|;18.3||;18.3|1|;18.3|4|;19||;20||;20|1|;20|2|;21|1|;21|2|;21|3|;22||;23||;24||;25||;25.2||;25.2|1|;25.2|2|;25.2|3|;25.2|7|;26||;26|1|;26|2|;26|3|;26|4|;26.2|1|;26.2|1|2;26.2|2|;26.2|3|;26.2|5|;26.2|6|;26.3||;26.3|1|;26.3|2|;26.4|1|;26.4|2|;26.5||;26.5|1|;26.6||;26.6|1|;26.6|3|;26.6|4|;26.6|6|;26.7|5|;26.8|1|;27||;28|3|;28|4|;29||;29|2|;29.2||;29.3|1|;29.4||;29.5||;29.6|1|;29.6|3|;3||;3||1;3||2;31||;34|1|;34|2|;34|4|;34|7|;34.2||;34.2|1|;34.3||;34.4|1|;34.4|3|;34.4|4|;34.4|5|;34.5|1|;34.5|2|;34.6||;34.8|2|;35|1|;35|2|;35|3|;35|4|;35.3|1|;35.3|2|;35.4||;36|1|1;36|1|5;37|1|;40.3||;40.3|2|;41||;41|1|;41|2|;42.2||;42.3||;42.3|1|;42.3|2|;43||;47.2|1|;47.2|2|;47.2|3|;47.3||;49||;49|1|;49|2|;49.2||;5|1|;5|2|;52||;53||;54||;54.2||;54.2|1|;54.2|2|;56||;57||1;57||2;6||;6|1|;6|1|1;6|1|10;6|1|11;6|1|13;6|1|15;6|1|17;6|1|18;6|1|19;6|1|20;6|1|4;6|1|7;6|1|8;6|1|9;6|2|;6|2|5;60||;7||;7||1;7|1|1;7|1|2;7|1|3;8||;8|1|;8|3|;9|1|;9|2|"), (T_322IO0000000074, "1||"), (T_417AC0000000086, "507||;507|3|"), (T_418AC0000000108, "184|1|;184|2|")] = true := by native_decide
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
/-- 大蔵省預金部等損失特別処理法: 7 distinct references resolve -/
theorem refs_ok_321AC0000000056 : checkGroupsT [(T_321AC0000000039, "33|2|;33|4|;33|7|"), (T_321AC0000000056, "1||;3||;4|1|;4|2|")] = true := by native_decide
/-- 日本国憲法: 3 distinct references resolve -/
theorem refs_ok_321CONSTITUTION : checkGroupsT [(T_321CONSTITUTION, "33||;4|1|;60|2|")] = true := by native_decide
/-- 物価統制令: 36 distinct references resolve -/
theorem refs_ok_321IO0000000118 : checkGroupsT [(T_321IO0000000118, "10||;11||;12||;13||;13.2|1|;14||;15||;16||;17||;20||;21||;26||;3||;3|1|;30||;31||;33||;33|1|1;33|1|2;33|1|3;34||;35||;36||;37||1;37||3;37.2||;38||;39||;4||;40||;7||;7|1|;8.2||;9||;9.2||"), (T_322AC0000000067, "2|9|1")] = true := by native_decide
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
/-- 金融機関経理応急措置法施行令: 7 distinct references resolve -/
theorem refs_ok_321IO0000000390 : checkGroupsT [(T_321AC0000000006, "2||;22|2|;27||2;4||;5||"), (T_321IO0000000390, "2|1|;4||")] = true := by native_decide
/-- 会社経理応急措置法施行令: 68 distinct references resolve -/
theorem refs_ok_321IO0000000391 : checkGroupsT [(T_138AC0000000053, "35||"), (T_138AC0000000054, "23||;34||;38|2|;39||;41||;43||;48||"), (T_138AC0000000055, "3||"), (T_202AC1000000016, "13||"), (T_214AC0000000009, "5||"), (T_321AC0000000006, "16||;2||"), (T_321AC0000000007, "1|1|;1|1|1;1|1|2;10|1|;11|1|;11|2|;12|1|;12|2|;12|3|;12|4|;14|1|;14|3|;16|4|;17|1|;17|3|;17|4|;19||;20||;22||;27||;27.2||;7|2|;7|3|;7|6|;8|1|;8|2|"), (T_321IO0000000391, "1|1|1;10|1|2;13|1|6;15||;15|1|;15|3|;15|5|;15|6|;16|1|;16|3|;17||;17|1|;17|2|;17|5|;19|4|;19|6|;2|1|3;2|1|6;20|1|;25|1|7;3||;8.2||;8.2|1|3;8.5||;8.6|1|;9|1|1;9|2|1"), (T_416AC0000000075, "85||"), (T_416AC0000000123, "60||")] = true := by native_decide
/-- 会社経理応急措置法施行令: 2 references resolve only under an alternative reading -/
theorem alt_ok_321IO0000000391 : checkGroupsT [(T_321AC0000000007, "14|1|3;14|1|4")] = true := by native_decide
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
/-- 人口動態調査令: 6 distinct references resolve -/
theorem refs_ok_321IO0000000447 : checkGroupsT [(T_321IO0000000447, "3||;5||;5|2|"), (T_322AC0000000067, "2|9|1;252.19|1|"), (T_322AC0000000101, "5|1|")] = true := by native_decide
/-- 労働関係調整法施行令: 29 distinct references resolve -/
theorem refs_ok_321IO0000000478 : checkGroupsT [(T_321AC0000000025, "12||;14.2||;18||1;18||2;18||3;18||4;18||5;26|2|;30||;35.2|3|;35.3|2|4;37||;42||;8.2||;8.2|2|;8.2|4|;8.2|5|;8.3||;9||"), (T_321IO0000000478, "1||;10.4|1|;1.3||;1.4||"), (T_324AC0000000174, "19.9|4|;24|1|"), (T_325AC1000000095, "6|1|1"), (T_327AC0000000289, "14||3;14||4;15||3")] = true := by native_decide
/-- 金融機関再建整備法施行令: 54 distinct references resolve -/
theorem refs_ok_321IO0000000499 : checkGroupsT [(T_129AC0000000089, "467||"), (T_321AC0000000006, "1|1|"), (T_321AC0000000039, "12|2|;13|1|;14|1|;15|1|;16||;16|2|;19||;20|3|;21||;22||;23|1|;24||;26|2|;27|1|;28||;30|1|;36|1|;37.2|1|;37.3|1|;37.4||;37.6|6|;38.5|2|;38.8|1|;38.9|1|;39|1|;39|2|;4|1|;40|1|;41|1|;41|2|;41|3|;43||;44|1|;50||;51|1|;51|2|;6||;8|2|"), (T_321IO0000000499, "10|1|;10|2|;2|1|1;2|1|2;2|1|4;2|1|5;2|2|;5||;5|1|;5|2|;5|3|;6|1|;6|3|;9||")] = true := by native_decide
/-- 金融機関再建整備法施行令 9条2項: 「第百五条第三項」 → 金融機関再建整備法施行令 -/
theorem fail_321IO0000000499_f4861be1 : resolve T_321IO0000000499 ⟨[105], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行令: 100 distinct references resolve -/
theorem refs_ok_321IO0000000501 : checkGroupsT [(T_138AC0000000053, "3|1|1;3|1|4;3|1|6;3|1|7"), (T_138AC0000000054, "11||2;39||"), (T_138AC0000000055, "2||5;3||"), (T_202AC1000000016, "14||1;14||3;14||5;14||6"), (T_214AC0000000009, "2|1|2;2|1|5;2|1|6;5||"), (T_321AC0000000006, "27||;8|1|"), (T_321AC0000000007, "14|1|"), (T_321AC0000000039, "24|1|7;24|1|9;25.4|1|;25.5|1|;25.9|1|"), (T_321AC0000000040, "10|1|;10|2|;11|1|;15|1|;15|3|;18||;18.2|1|;18.2|3|;19||;19|1|;20|2|;21|2|;29.5|1|;30|1|;34|2|;34|4|;34.4||;34.4|1|;34.4|3|;34.5|1|;34.8|2|;34.9|2|;35|4|;35.4||;36|1|1;39|2|;40.2|1|;41|1|;42.3|1|;51||;54.3||;55.2||;6|1|10;7||;7|1|2"), (T_321IO0000000391, "25||9"), (T_321IO0000000501, "12||;12|1|3;13||;15|1|;15.2|1|;16|1|;16|3|;16|4|;17|1|;17|2|;18||;19|1|;19|4|;2||;20||;20|1|;20|2|;21|1|;21.2||;24|1|;24|2|;26|1|;27|1|;27|2|;3||;30|1|;30|1|1;30|1|2;30|2|;34.2|1|;5||;5|1|;5|3|;6||;7|3|"), (T_322IO0000000074, "1||;9||"), (T_340AC0000000034, "16|1|;18||;21||")] = true := by native_decide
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
/-- 予算決算及び会計令臨時特例: 65 distinct references resolve -/
theorem refs_ok_321IO0000000558 : checkGroupsT [(T_321IO0000000558, "1|1|;1|1|3;2||;2||2;2||6;2||6.2;3||1;3||4;3||6;4.10|1|;4.10|2|;4.2|1|;4.2|2|;4.3||;4.6||;4.7||;4.8||;4.9|1|;5|1|1"), (T_322AC0000000034, "20|2|"), (T_322AC0000000035, "17||;22||;29.3|1|;29.3|5|;29.4|1|"), (T_322IO0000000165, "51||;52|1|;75||;79||;80|1|;83||;99.2||;99.3||;99.4||"), (T_323AC0000000025, "2|14|"), (T_323AC0000000073, "19||;2|1|6;24||;26||"), (T_326AC0100000246, "17.2||;2|1|"), (T_327AC0000000110, "5||"), (T_327AC0000000184, "2|1|;2|4|"), (T_327AC0000000243, "2||"), (T_327AC1000000356, "3||"), (T_329AC0000000165, "76|1|;76|1|1"), (T_338AC0000000182, "2|2|;4||"), (T_339AC0000000170, "2|1|11.3;2|1|13;2|1|9"), (T_341AC0000000132, "18||;18||2;18||5"), (T_341CO0000000262, "1||2"), (T_342AC0000000110, "9|2|"), (T_349AC0000000101, "5|2|"), (T_351AC0000000043, "13|1|"), (T_352AC1000000094, "7|1|"), (T_352AC1000000096, "3|1|"), (T_356AC0000000072, "20|1|"), (T_420AC0100000081, "11||;2|1|")] = true := by native_decide
/-- 特別経理会社等に関する登記取扱手続: 18 distinct references resolve -/
theorem refs_ok_321M30000010070 : checkGroupsT [(T_321AC0000000006, "27||2;28|2|"), (T_321AC0000000007, "1|1|1;1|1|2;3||;7|7|;8|6|"), (T_321AC0000000039, "34|3|"), (T_321AC0000000040, "37|1|;42|2|"), (T_321IO0000000391, "15|2|"), (T_321M30000010070, "4|1|;5.2|2|;6||;7||;8||;8.2|1|"), (T_322CO0000000075, "2||")] = true := by native_decide
/-- 金融機関経理応急措置法施行規則: 25 distinct references resolve -/
theorem refs_ok_321M30000040092 : checkGroupsT [(T_321AC0000000006, "10||;14|1|;14|2|;16||;2|1|1;2|1|2;2|2|;24|1|;25|1|;25|2|;26|1|;27||2;28||;29||;4||;8|1|"), (T_321AC0000000039, "25|4|"), (T_321IO0000000390, "3|1|2;3|3|"), (T_321M30000040092, "12.4||2;5||1;5||2;5|1|2;7||1;7||2")] = true := by native_decide
/-- 昭和二十一年厚生省令第四十二号（死産の届出に関する規程）: 1 distinct references resolve -/
theorem refs_ok_321M30000100042 : checkGroupsT [(T_322AC0000000067, "252.19|1|")] = true := by native_decide
/-- 昭和二十一年大蔵省・厚生省令第一号（会社経理応急措置法施行令第八条第三項、第十二条第二項及び第十三条第二号の規定による命令）: 3 distinct references resolve -/
theorem refs_ok_321M30000140001 : checkGroupsT [(T_321IO0000000391, "8|2|"), (T_321M30000140001, "3|1|;3|1|1")] = true := by native_decide
/-- 金融機関再建整備法施行規則: 114 distinct references resolve -/
theorem refs_ok_321M30000640001 : checkGroupsT [(T_321AC0000000006, "2|1|1;25|1|;27||2"), (T_321AC0000000039, "13||;13|1|;13|1|1;13|1|2;13|4|;14||;14|1|;14|1|1;14|1|2;14|2|;15||;15|1|;15|2|;16|1|;16|2|;17|1|;17|2|;18||1;18||2;19||;20||;20|1|;20|1|2;20|3|;21||;22||;23||;23|1|;23|2|;24||;24|1|;24|1|10;25|3|;25|4|;25.3|1|;26|3|;26|4|;26|7|;27|1|;27|2|;28|1|;30|2|;31|1|;31|3|;33|1|;34|1|;36|2|;36|3|;37||;37|1|;37.2|1|;37.2|1|4;37.3|4|;37.7||;38.3|1|;38.5||;38.5|2|;38.8|1|;38.8|2|;38.8|3|;38.8|5|;38.9|1|;39||;39|1|;4|1|;40|1|;41|1|;41|2|;42|2|;43||;46|1|;46|2|;5||;50||;51|1|;51|3|;56|1|;56|2|;57|1|;59|1|;59|7|;6||;61||;7|1|;7|2|;8|1|;8|2|"), (T_321IO0000000391, "24||"), (T_321IO0000000499, "2|1|;2|2|;21||"), (T_321M30000040092, "12.5||1;12.5||2"), (T_321M30000640001, "10||;25|1|3;26|1|;30|1|;35|1|1;37|1|1;37|1|2;39|1|;40.2||;40.3||;46|1|1;46|1|2;62.2|1|;63||;8||"), (T_325CO0000000252, "2|2|;2|3|;2|4|")] = true := by native_decide
/-- 金融機関再建整備法施行規則: 1 references resolve only under an alternative reading -/
theorem alt_ok_321M30000640001 : checkGroupsT [(T_321AC0000000039, "30|2|")] = true := by native_decide
/-- 金融機関再建整備法施行規則 40_2条2項: 「第三十七条の二第一項」 → 金融機関再建整備法施行規則 -/
theorem fail_321M30000640001_79e98093 : resolve T_321M30000640001 ⟨[37,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 会社経理応急措置法施行規則: 38 distinct references resolve -/
theorem refs_ok_321M30000F40001 : checkGroupsT [(T_321AC0000000006, "27||"), (T_321AC0000000007, "1||2;1|1|1;1|2|;1|3|;1|6|;11|5|;14|3|;15|2|;17|5|;19||;2||;22|1|;25|3|;7|5|;8|3|;8.2||"), (T_321AC0000000040, "29.3|1|"), (T_321IO0000000391, "1||;16|2|;17|1|;17|3|;17|5|;18|1|;19|6|;20|1|;24||;25||;5|2|"), (T_321M30000F40001, "1|1|;1|2|;1|3|;12||;15|1|;20||;22|2|;8||;9|1|")] = true := by native_decide
/-- 昭和二十一年大蔵省・厚生省・農林省・商工省・運輸省令第二号（会社経理応急措置法施行令第二十四条の規定による債権に関する件）: 3 distinct references resolve -/
theorem refs_ok_321M30000F40002 : checkGroupsT [(T_321IO0000000391, "24||"), (T_321M30000F40002, "3||1;3||2")] = true := by native_decide
/-- 企業再建整備法施行規則: 211 distinct references resolve -/
theorem refs_ok_321M30000F50001 : checkGroupsT [(T_321AC0000000006, "27||"), (T_321AC0000000007, "14|1|;17|5|"), (T_321AC0000000039, "13|4|;25.5|1|"), (T_321AC0000000040, "10|1|;10|2|;11||;13.2||;14|1|;14|2|;15|1|;15|3|;16||;18||;18.3|1|;18.3|4|;19||;19|1|;20||;20|1|;20|2|;21|1|;21|2|;21|3|;24||;25||;25.2|1|;25.2|2|;25.2|3|;25.2|4|;25.3||;26||;26|1|;26|2|;26.2|1|;26.2|1|2;26.2|2|;26.2|3|;26.2|5|;26.3||;26.4||;26.4|1|;26.4|2|;26.5|1|;26.5|2|;26.6|1|;26.6|1|1;26.6|1|2;26.6|3|;26.6|4|;26.7|3|;26.7|4|;29.3|1|;29.4||;29.6|1|;29.6|3|;3||;3||1;3||2;34||;34|1|;34|2|;34|6|;34.4|1|;34.4|3|;34.4|4|;34.4|5|;34.5|1|;34.8|1|;35|1|;35|2|;35|3|;35|4|;35.2||;35.4||;36|1|1;4||;40.3||;40.3|2|;41|1|;41|4|;42.2||;42.3|2|;47||;47.2|1|;47.2|2|;47.2|3|;49|3|;5|1|;54.2|1|;6|1|10;6|1|7;6|1|9;6|2|;7||;7||1;8||;9|1|;9|2|"), (T_321IO0000000118, "21||"), (T_321IO0000000501, "12||;13||;14|1|;14|2|;16|1|;16|3|;17|1|;19|1|;24|3|;26|1|2;26|1|3;28|1|;3|2|;3|3|;30||;30|1|2"), (T_321M30000F50001, "10||;11||;12||;12|1|;13||;13||4;13||5;14||;15|1|1;15|1|3;15.2||;15.4|1|;15.5||;15.6|1|4;16|1|;17|1|;19.3||;2||;2||1;2||2;2||3;2|1|1;20|1|;21.2||;23||;24||;26||;27|1|1;27|1|2;2.2||;3||;3|1|;3|1|1;3|1|2;3|1|5;3|1|6;3|1|7;3|1|8;3|1|9;3|2|;3.2||;3.2|1|;3.2|1|1;3.2|1|2;3.2|1|6;3.2|1|7;3.2|1|8;4|1|;4|3|;4|4|;4.2|1|;5|1|;5|2|;6|1|;6|1|6;6|2|;6|3|;7||;7||1;7||10;7||11;7||12;7||12.2;7||13;7||15;7||17;7||18;7||19;7||20;7||21;7||22;7||23;7||4;7||7;7||7.2;7||8;7||9;7|1|;8||;8|1|1;8|1|12;8|1|14;8|1|16;8|1|19;8|1|19.4;8|1|20.2;8|1|21;8|1|3;8|1|5;8.2||;9||;9|1|;9|2|;9.2|1|")] = true := by native_decide
/-- 企業再建整備法施行規則: 1 references resolve only under an alternative reading -/
theorem alt_ok_321M30000F50001 : checkGroupsT [(T_321M30000F50001, "3|1|9")] = true := by native_decide
/-- 企業再建整備法施行規則 2条1項: 「第二条第一号」 → 企業再建整備法 -/
theorem fail_321M30000F50001_933ea9b6 : resolve T_321AC0000000040 ⟨[2], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第二十五条の四第一項」 → 企業再建整備法施行令 -/
theorem fail_321M30000F50001_ca616977 : resolve T_321IO0000000501 ⟨[25,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 企業再建整備法施行規則 2条1項: 「第二十五条の五第一項」 → 企業再建整備法施行令 -/
theorem fail_321M30000F50001_e9553b7b : resolve T_321IO0000000501 ⟨[25,5], some 1, none⟩ = .missingArticle := by decide +kernel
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
/-- 昭和二十一年二復省令第一号（死亡ニ関スル諸手続ヲ完了シタル海軍軍人及軍属生還シタル場合ニ於ケル届出等ニ関スル件）: 5 distinct references resolve -/
theorem refs_ok_321M30004000001 : checkGroupsT [(T_321M30004000001, "1||;3||;4||"), (T_322AC0000000224, "116||;119||")] = true := by native_decide
/-- 皇室典範: 22 distinct references resolve -/
theorem refs_ok_322AC0000000003 : checkGroupsT [(T_129AC0000000089, "798||"), (T_322AC0000000003, "11|1|;11|2|;14|1|;16|2|;17||;17|1|2;17|1|6;17|2|;18||;2||;20||;27||;28||;28|3|;3||;38|1|;38|3|;38|8|;38|9|;6||;7||")] = true := by native_decide
/-- 皇室経済法: 17 distinct references resolve -/
theorem refs_ok_322AC0000000004 : checkGroupsT [(T_322AC0000000003, "11||;14|4|;14|4|1;29||;30|3|;30|7|;31||;33|1|;36||;37||"), (T_322AC0000000004, "4|1|;4|2|;4|3|;4|4|;6|1|;6|3|;6|5|")] = true := by native_decide
/-- 内閣法: 36 distinct references resolve -/
theorem refs_ok_322AC0000000005 : checkGroupsT [(T_321CONSTITUTION, "73||"), (T_322AC0000000005, "12|2|1;12|2|13;12|2|14;12|2|15;12|2|2;12|2|5;12|2|6;12|2|7;15|4|;15|5|;15|6|;15.2|6|;16|2|1;17|3|;2|2|;20|2|;21|3|;22|1|"), (T_322AC0000000120, "100|1|;100|2|;18.2||;96|1|;98|1|;99||"), (T_361AC0000000071, "12||;6||"), (T_411AC0000000103, "54|1|"), (T_424AC0000000031, "17|2|;70.7||"), (T_425AC0000000108, "3|1|"), (T_426AC1000000104, "2||;35||"), (T_508AC0000000028, "12||;2||;7||")] = true := by native_decide
/-- 恩赦法: 1 distinct references resolve -/
theorem refs_ok_322AC0000000020 : checkGroupsT [(T_322AC0000000020, "7|2|")] = true := by native_decide
/-- 学校教育法: 164 distinct references resolve -/
theorem refs_ok_322AC0000000026 : checkGroupsT [(T_322AC0000000026, "1||;10||;100||;104|3|;104|5|;104|6|;104|7|;105||;106||;107||;108|2|;108|4|;109||;109|2|;109|3|;109|5|;109|7|;11||;110||;110|2|;110|3|;110|4|;111|2|;113||;12||;124||;125||;127||;128|1|3;13|1|;13|1|2;13|2|;130|1|;131||;133|1|;134|2|;135||;136|2|;14||;15|1|;15|2|;15|3|;17|1|;17|2|;17|3|;2|1|;20||;21||;22||;22|1|;23||;25|1|;26||;27||;27|1|;27|12|;27|12|2;27|7|;27|9|;28|1|;28|2|;29||;3||;30||;30|1|;30|2|;31||;32||;34||;34|1|;34|2|;34|3|;35||;36||;37||;37|1|;37|11|;37|13|;37|15|;37|18|;37|20|;37|20|2;37|4|;37|6|;37|8|;37|9|;39|1|;4|1|;4|1|1;4|2|1;4|3|;4|5|;42||;42|1|;43||;44||;45||;46||;47||;49||;49.2||;49.3||;49.8||;5||;53||;54||;55||;56||;57||;58||;58.2||;59||;6||;60||;60|1|;60|4|;60|6|;61||;62||;63||;64||;65||;66||;69||;69|1|;7||;70|1|;72||;74||;75||;81|1|;82||;83||;83|1|;83.2|1|;83.2|2|;84||;85||;86||;87|1|;87|2|;87.2|1|;9||;90|1|;94||;95||;97||;98||"), (T_322AC0000000067, "252.14|3|;252.19|1|;252.2.2|2|"), (T_322AC0000000164, "45|2|;45|2|3"), (T_323AC0000000120, "8||"), (T_324AC0000000147, "10|1|2;10|1|3;11|1|;11|3|"), (T_324AC0000000270, "3||"), (T_346AC0000000077, "8|1|"), (T_415AC0000000112, "2|1|"), (T_415AC0000000118, "68|1|"), (T_418AC0000000077, "10|1|"), (T_418AC0000000120, "5|2|")] = true := by native_decide
/-- 財政法: 23 distinct references resolve -/
theorem refs_ok_322AC0000000034 : checkGroupsT [(T_322AC0000000034, "14.3|1|;15|1|;15|2|;18||;2|1|;31|1|;31|3|;33|1|;33|2|;34|1|;35|1|;35|2|;35|3|;4|1|;4|3|;42||;43|2|;43|3|;43|4|;43.3||;46.3|1|;5||;7|3|")] = true := by native_decide
/-- 会計法: 41 distinct references resolve -/
theorem refs_ok_322AC0000000035 : checkGroupsT [(T_322AC0000000034, "20|2|;31|1|;34||;34.2|1|;35|3|;43|1|;43.3||"), (T_322AC0000000035, "10||;13|1|;13|3|;13|4|;13.2|1|;13.3|1|;13.3|2|;13.3|3|;15||;17||;19||;20|2|;21||;24|1|;24|2|;24|3|;24|4|;29.11|1|;29.11|2|;29.2|1|;29.2|3|;29.2|4|;29.3|1|;29.3|3|;29.3|4|;29.3|5|;29.4||;29.4|2|;48|1|;49.3|1|;4.2|1|;4.2|3|;4.2|4|"), (T_322AC0000000067, "2|9|1")] = true := by native_decide
/-- 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律）: 1 distinct references resolve -/
theorem refs_ok_322AC0000000042 : checkGroupsT [(T_322AC0000000042, "9|3|")] = true := by native_decide
/-- 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） 13条1項: 「第五条」 → 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） -/
theorem fail_322AC0000000042_6541642f : resolve T_322AC0000000042 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） 13条1項: 「第八条」 → 昭和二十二年法律第四十二号（公債金特別会計法外四法律の廃止等に関する法律） -/
theorem fail_322AC0000000042_5eb6be2d : resolve T_322AC0000000042 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 労働基準法: 178 distinct references resolve -/
theorem refs_ok_322AC0000000049 : checkGroupsT [(T_211AC0000000070, "40|1|"), (T_322AC0000000049, "1||;100|3|;101||;104|2|;104.2||;105||;106||;109||;11||;117||;119||;12|1|;12|6|;121||;14||;14|1|;15|1|;15|3|;16||;17||;18|1|;18|2|;18|7|;19||;19|2|;20||;20|1|;21|1|1;21|1|2;21|1|3;21|1|4;22|1|;22|2|;22|3|;22|4|;23||;24|1|;26||;27||;3||;32||;32|1|;32|2|;32.2||;32.2|1|;32.2|2|;32.3|1|;32.3|1|2;32.3|4|;32.4||;32.4|1|;32.4|1|2;32.4|1|4;32.4|2|;32.4|3|;32.4|4|;32.4.2||;32.5||;32.5|1|;32.5|2|;32.5|3|;33||;33|1|;33|2|;33|3|;34||;34|1|;34|2|;34|3|;35||;36||;36|1|;36|2|;36|2|2;36|2|4;36|3|;36|5|;36|6|;36|6|2;36|6|3;36|7|;36|8|;36|9|;37||;37|1|;37|3|;37|4|;38.2|2|;38.2|3|;38.3|1|;38.3|1|1;38.3|1|2;38.3|2|;38.4|1|;38.4|1|1;38.4|1|2;38.4|1|3;38.4|1|4;38.4|2|;38.4|3|;38.4|5|;39||;39|1|;39|10|;39|2|;39|3|;39|3|1;39|4|;39|4|1;39|4|2;39|5|;39|6|;39|7|;39|9|;4||;40||;41.2||;41.2|1|;41.2|1|1;41.2|1|2;41.2|1|3;41.2|1|4;41.2|1|5;41.2|1|6;41.2|3|;5||;56||;56|2|;57||;59||;6||;61||;61|1|;61|2|;62||;63||;64||;64.2||;64.3||;65||;67||;68||;7||;70||;71||;72||;75||;77||;79||;80||;81||;85|1|;85|2|;85|3|;89||;90|1|;91||;92|2|;94|2|;95|1|;95|1|1;95|1|4;95|2|;96||;96.2|1|;96.2|2|;96.3||;96.3|1|;96.3|2|"), (T_322AC0000000100, "1|1|"), (T_344AC0000000064, "24|1|;27.2|2|"), (T_403AC0000000076, "2||1;2||2;61|3|;61.2|3|"), (T_419AC0000000128, "12||")] = true := by native_decide
/-- 労働者災害補償保険法: 128 distinct references resolve -/
theorem refs_ok_322AC0000000050 : checkGroupsT [(T_322AC0000000035, "31|1|"), (T_322AC0000000049, "12||;12|1|;19|1|;75||;76|1|;77||;79||;80||;81||"), (T_322AC0000000050, "1||;11||;11|1|;12.7||;12.8|3|2;12.8|4|;12.8|4|2;13||;13|1|;14||;14|1|;14|2|;14.2||;15|1|;15|2|;15.2||;16.2||;16.2|1|4;16.2|3|;16.3|2|;16.3|3|;16.4|1|;16.5|1|;16.6|1|2;16.6|2|;16.7|1|2;16.7|1|3;16.9||;17||;18||;18|2|;18.2||;19.2||;20.6|3|;22.2|3|;22.4|3|;29|1|;3|1|;31|1|;31|2|;33||;33||1;33||2;33||3;33||4;33||5;33||6;33||7;33|1|2;33|1|4;33|1|5;33|1|7;34|1|;34|1|1;34|1|2;34|1|3;34|2|;34|3|;34|4|;35|1|;35|1|1;35|1|3;36|1|1;38|1|;42|2|;46||;47||;48|1|;48|2|;48|3|;49|1|;51||;53||;7|1|1;7|1|2;7|1|3;7|2|1;8||;8|2|;8.2|1|2;8.2|2|;8.2|2|1;8.2|2|2;8.2|4|;8.3|1|;8.3|1|2"), (T_322AC0000000067, "252.19|1|"), (T_322AC0000000100, "1||;89|1|;91|1|;92||;93||;94||"), (T_323AC0000000130, "6|13|"), (T_344AC0000000084, "10|2|1;10|2|2;10|2|3;10|2|3.2;15|3|;27||;27|2|;29||;30||;33|1|;33|3|;41||;4.2|1|;8|1|;8|2|"), (T_347AC0000000057, "2||3;66|1|;66|5|;66.4||"), (T_360AC0000000088, "44|1|"), (T_414AC0000000171, "12|1|"), (T_417AC0000000123, "5|11|;5|7|"), (T_426AC0000000068, "22||")] = true := by native_decide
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
/-- 昭和二十二年法律第五十三号（社寺等に無償で貸し付けてある国有財産の処分に関する法律）: 3 distinct references resolve -/
theorem refs_ok_322AC0000000053 : checkGroupsT [(T_322AC0000000053, "1||;2|1|;5||")] = true := by native_decide
/-- 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律）: 308 distinct references resolve -/
theorem refs_ok_322AC0000000054 : checkGroupsT [(T_129AC0000000089, "667|1|"), (T_322AC0000000054, "1||;10||;10|1|;10|10|;10|14|;10|2|;10|3|;10|4|;10|5|;10|8|;10|9|;10|9|1;10|9|3;10|9|4;10|9|5;10|9|6;100|1|1;102|1|;102|2|;103.2|1|;103.3||;11||;11|1|;11|1|1;11|1|3;11|1|4;11|1|6;11|2|;113||;114|2|;114.3|2|;114.3|4|;114.3|5|;13||;13|1|;14||;15|1|;15|2|;15|3|;15.2|1|;15.2|2|;15.2|3|;15.2|4|;15.3|1|;15.3|2|;15.3|3|;16|1|;16|1|1;16|1|2;16|2|;16|3|;17||;17.2||;17.2|1|;18|1|;19||;2|9|1;2|9|2;2|9|3;2|9|4;2|9|5;2|9|6;20||;20|1|;20|2|;20.2||;20.4||;20.5||;20.6||;20.7||;22||3;23|1|;23|2|;23|5|10;23|5|7;23|6|;24||;25||;26|1|;27|1|;29|2|;2.2||;2.2|14|;3||;30|4|;31||1;31||3;31||5;31||6;33|2|;34|1|;34|2|;34|4|;35|4|;35.2|1|;39||;40||;43.2|1|;45|1|;45|2|;45|4|;47||;47|1|;47|1|1;47|1|2;47|1|3;47|1|4;47|2|;48.2||;48.3|1|;48.3|3|;48.3|4|;48.3|5|;48.3|6|;48.3|7|;48.3|8|;48.5||;48.5|1|;48.5|1|1;48.5|1|2;48.6|1|1;48.6|1|2;48.7|1|;48.7|3|;48.7|6|;48.7|7|;48.9||;48.9|1|;49||;50|1|;50|1|1;50|1|2;52||;52|1|;54|1|;54|3|;55||;56|1|;56|2|;58|1|;58|2|;58|4|;6||;60||;62|1|;62|4|;63|1|;63|2|;63|3|;63|4|;63|5|;65||;65|1|;68|1|;68|2|;69|1|;69|2|;69|3|;7|1|;7|2|;70|2|;70.2|1|;70.4|1|;70.4|2|;70.5|1|;70.5|2|;70.7||;74|1|;76|2|;79|1|;7.2||;7.2|1|;7.2|1|1;7.2|1|3;7.2|1|4;7.2|2|;7.2|2|4;7.2|2|5;7.2|3|;7.3||;7.3|1|;7.3|3|;7.4||;7.4|1|;7.4|1|1;7.4|2|;7.4|2|1;7.4|2|2;7.4|2|3;7.4|2|4;7.4|2|5;7.4|3|;7.4|3|1;7.4|3|2;7.4|3|3;7.4|4|;7.4|4|1;7.4|4|2;7.4|4|3;7.4|6|;7.4|7|;7.5||;7.5|1|;7.5|1|1;7.5|1|2;7.5|11|;7.5|2|;7.5|2|1;7.5|2|2;7.5|3|;7.5|4|;7.5|5|;7.5|9|;7.6||;7.6|1|3;7.7||;7.7|1|;7.7|3|;7.8|1|;7.8|2|;7.8|4|;7.8|6|;7.9|1|;7.9|1|1;7.9|1|2;7.9|1|3;7.9|2|;7.9|3|;7.9|4|;8||;8||1;8||2;8||3;8||4;8||5;80|1|;80|3|;81|1|;81|1|1;81|3|;83|1|;83|3|;84.2|1|;85||;85||1;85||2;85.2||;89||;89|1|1;89|1|2;8.2|1|;8.2|2|;8.2|3|;8.3||;8.4|1|;9||;9|1|;9|2|;9|4|;9|7|;90||;90||1;90||2;90||3;91||;91.2||;94||;94.2||;94.3|1|;95|1|;95|2|;95|3|;95.4|1|;96|1|;97||;98||"), (T_322AC0000000194, "6||"), (T_323AC0000000025, "28|1|"), (T_323AC0000000131, "2||"), (T_337AC0000000139, "3|1|"), (T_405AC0000000047, "2|6|"), (T_408AC0000000109, "100|1|;101||;101|1|;102.2||;103||;105||;106||;108||;122||;252|1|;253|2|;4||;5||;7||;92|1|"), (T_410AC0000000090, "2|2|"), (T_411AC0000000089, "17|2|;17|8|;49|3|"), (T_413AC0000000075, "147|1|;148|1|"), (T_414AC0000000151, "3||9;6|1|;7|1|"), (T_417AC0000000040, "2||"), (T_417AC0000000086, "879|3|")] = true := by native_decide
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
/-- 裁判所法: 55 distinct references resolve -/
theorem refs_ok_322AC0000000059 : checkGroupsT [(T_140AC0000000045, "130||;186||;235||;236||;238||;239||;252||;254||;256||;54|1|;77||;79||"), (T_215AC0000000060, "1.2|1|;1.2|2|;1.3|1|"), (T_305AC0000000009, "2||;3||"), (T_321CONSTITUTION, "82|2|"), (T_322AC0000000026, "99|2|"), (T_322AC0000000059, "16||1;16||2;16||4;26|2|;27||;31||;31.3|1|1;31.3|1|2;31.3|1|3;33|1|1;37||;40|1|;41|1|1;41|1|2;41|1|3;41|1|5;41|1|6;42|1|2;42|1|5;44|1|;44|1|2;44|1|4;60||;66||;67|1|;7||2;71||;80||"), (T_324AC0000000108, "31||;33||"), (T_324AC0000000140, "4|2|"), (T_325AC0000000158, "30||;32||"), (T_331AC0000000114, "26||"), (T_415AC0000000109, "32|1|;32|3|")] = true := by native_decide
/-- 裁判所法施行法: 6 distinct references resolve -/
theorem refs_ok_322AC0000000060 : checkGroupsT [(T_321CONSTITUTION, "103||;80|1|"), (T_322AC0000000059, "39|4|;41|1|6"), (T_322AC0000000060, "3|1|;3|4|")] = true := by native_decide
/-- 検察庁法: 26 distinct references resolve -/
theorem refs_ok_322AC0000000061 : checkGroupsT [(T_322AC0000000061, "15||;18||;18|1|;18|1|1;18|1|3;18|3|;19|1|1;19|1|3;19|1|4;20.2||;22||;22|1|;25||;4||;6||;7|1|;8||;9|2|;9|3|;9|4|"), (S_322AC0000000061, "3||;4||"), (T_322AC0000000120, "60.2||;81.7||"), (S_322AC0000000120, "4||"), (T_323AC0000000120, "8||")] = true := by native_decide
/-- 地方自治法: 837 distinct references resolve -/
theorem refs_ok_322AC0000000067 : checkGroupsT [(T_129AC0000000089, "153|2|;604||"), (T_212AC0000000048, "19||"), (T_322AC0000000026, "1||"), (T_322AC0000000067, "100|1|;100|13|;100|14|;100|15|;100|2|;100|20|;100|3|;100|5|;100|7|;100|8|;100.2||;101|1|;101|2|;101|3|;101|5|;101|6|;102.2|1|;102.2|3|;102.2|4|;103|1|;105.2||;106|1|;106|2|;109|5|;112|1|;113||;115.2||;115.2|1|;115.2|2|;117||;118|1|;118|5|;118|6|;121|1|;123|4|;124||;125||;127|1|;135|1|4;138|1|;138|2|;138.2|1|;138.2|2|;138.2|4|;138.4|1|;138.4|3|;141||;141|1|;141|2|;142||;143|1|;143|2|;143|3|;143|4|;145||;150|1|;150|1|1;150|2|;150|2|2;150|4|;150|6|;150|8|;150|9|;152||;153|1|;154||;155|1|;156|1|;158|1|;159||;16|2|;160||;162||;164||;165|1|;165|2|;166|1|;166|3|;172|1|;172|2|;172|4|;174|1|;175|2|;176|1|;176|2|;176|4|;176|5|;176|6|;176|7|;176|8|;177|1|;177|1|1;177|1|2;177|2|;178|1|;179|1|;179|2|;179|4|;180|1|;180|2|;180.3||;180.5|1|;180.5|6|;180.5|8|;182|1|;182|2|;182|3|;182|4|;184|2|;189|1|;192||;195|2|;196|3|;199|1|;199|10|;199|11|;199|12|;199|14|;199|15|;199|2|;199|6|;199|7|;199|8|;199|9|;199.3|3|;2|14|;2|15|;2|2|;2|3|;2|5|;2|6|;200.2|1|;202.4|1|;202.4|2|;202.5|2|;202.5|5|;202.6||;202.9||;203||;203.2|1|;204||;204|1|;206|2|;211|2|;214||;219|2|;221|3|;229|2|;231||;231.2.2||;231.2.2|1|2;231.2.3|1|;231.2.5|1|;231.2.5|2|;231.2.6|1|;231.2.6|2|;231.2.6|3|;231.3|1|;231.3|2|;231.3|3|;231.3|4|;231.3|7|;231.4||;231.4|1|;231.4|4|;232.4|1|;232.4|2|;233|3|;233|5|;234|2|;234.2|1|;235||;235.2|1|;235.3|1|;235.4|3|;238|1|6;238.2|2|;238.4||;238.4|1|;238.4|2|;238.4|2|2;238.4|3|;238.4|4|;238.4|7|;238.5|2|;238.5|3|;238.5|4|;238.5|5|;238.5|6|;238.5|7|;238.6||;238.6|2|;238.7|2|;241|1|;241|2|;242|1|;242|10|;242|11|;242|4|;242|5|;242|6|;242|7|;242|9|;242.2|1|;242.2|1|1;242.2|1|4;242.2|2|;242.2|2|1;242.2|2|3;242.2|7|;242.3|5|;243.2|1|;243.2|8|;243.2.2|1|;243.2.2|2|;243.2.2|3|;243.2.4||;243.2.4|2|;243.2.4|4|;243.2.6||;243.2.6|3|;243.2.7|1|;243.2.7|2|;243.2.7|4|;243.2.7|6|;243.2.8|2|;243.2.9|1|;243.2.9|11|;243.2.9|3|;243.3|2|;243.3|3|;244.2|3|;244.4||;244.4|2|;244.6|1|;244.6|2|;245||1;245||2;245||3;245.4|1|;245.4|2|;245.5|1|;245.5|2|;245.5|2|3;245.5|3|;245.5|4|;245.7|1|;245.7|2|;245.7|3|;245.7|4|;245.8|1|;245.8|11|;245.8|12|;245.8|13|;245.8|2|;245.8|3|;245.8|4|;245.8|6|;245.8|8|;245.9|1|;245.9|2|;245.9|3|;250.10|3|;250.11|2|;250.13|1|;250.13|2|;250.13|3|;250.13|4|;250.13|7|;250.14|1|;250.14|2|;250.14|3|;250.14|4|;250.14|5|;250.15||;250.15|1|;250.16|1|;250.17||;250.17|1|;250.18|1|;250.19|2|;250.2|1|;250.4||;250.5||;250.9|1|;250.9|10|;250.9|11|;250.9|12|;250.9|14|;250.9|2|;250.9|4|;250.9|8|;250.9|9|;250.9|9|2;251|2|;251.2||;251.2|1|;251.2|2|;251.2|3|;251.2|5|;251.2|6|;251.2|7|;251.2|9|;251.3|1|;251.3|11|;251.3|13|;251.3|2|;251.3|3|;251.3|5|;251.3|6|;251.3|7|;251.3|9|;251.3.2|1|;251.3.2|2|;251.3.2|3|;251.5|1|;251.5|1|1;251.5|1|2;251.5|1|3;251.5|1|4;251.5|2|1;251.5|2|2;251.5|2|3;251.5|2|4;251.5|3|;251.5|6|;251.5|7|;251.6|1|;251.6|1|1;251.6|1|2;251.6|1|3;251.6|1|4;251.6|2|1;251.6|2|2;251.6|2|3;251.6|2|4;251.7|1|;251.7|1|1;251.7|1|2;252|1|;252|1|1;252|1|2;252|2|;252|3|;252|3|1;252|3|2;252.13||;252.14|1|;252.16.2||;252.16.2|1|;252.17|1|;252.17|2|;252.17|3|;252.17.2|1|;252.17.2|2|;252.17.3||;252.17.3|1|;252.17.3|2|;252.17.3|3|;252.17.4||;252.17.4|1|;252.17.4|2|;252.17.4|3|;252.17.5|1|;252.17.5|2|;252.17.6|2|;252.17.6|3|;252.17.6|4|;252.17.7||;252.18|1|;252.19|1|;252.2|1|;252.2|7|;252.20|1|;252.20|10|;252.20|2|;252.20|4|;252.20|7|;252.20.2|2|;252.20.2|4|;252.20.2|8|;252.21||;252.21.2|5|;252.21.3|1|;252.21.3|4|;252.21.3|5|;252.21.4||;252.21.4|2|;252.22|1|;252.24|1|;252.26.3|1|;252.26.3|2|;252.26.3|3|;252.26.4||;252.26.4|1|3;252.26.5|1|;252.26.5|3|;252.26.6|1|;252.26.7|1|;252.26.7|2|;252.26.8|1|;252.26.8|2|;252.26.8|3|;252.26.8|4|;252.26.9|1|;252.27|3|;252.28|1|;252.28|2|;252.28|3|;252.28|3|12;252.29||;252.2.2|1|;252.2.2|2|;252.2.2|3|;252.2.2|4|;252.32|1|;252.32|2|;252.33|1|;252.34||;252.35|1|;252.35|2|;252.35|3|;252.35|4|;252.35|5|;252.36|1|;252.36|1|2;252.36|2|;252.36|5|1;252.36|5|2;252.37|1|;252.37|5|;252.38||;252.38|1|;252.38|2|;252.38|4|;252.38|5|;252.38|6|;252.39||;252.39|1|;252.39|11|;252.39|14|;252.39|3|;252.39|4|;252.39|5|;252.39|6|;252.39|7|;252.39|8|1;252.39|8|3;252.4|1|2;252.40|1|;252.40|2|;252.40|3|;252.40|4|;252.40|5|;252.40|6|;252.41|1|;252.42|1|;252.43|1|;252.43|2|;252.43|5|;252.45||;252.6.2|1|;252.7||;252.7|1|;252.7|2|;252.7.2|1|;252.8||;252.8||2;252.9|1|;252.9|2|;252.9|3|;252.9|4|;252.9|5|;255.2||;255.2|1|;255.2|2|;255.5|1|;256||;258|1|;259|1|;259|3|;260|1|;260.15||;260.19.2||;260.2|1|;260.2|10|;260.2|12|;260.2|14|;260.2|2|;260.2|2|1;260.2|2|2;260.2|5|;260.22|2|;260.25||;260.28|1|;260.30|1|;260.39|3|;260.4|1|;260.40|1|;260.40|2|;260.41|2|;260.41|3|;260.44|1|;260.45|1|2;260.45|2|;260.46|1|;260.46|2|;260.46|4|;260.46|5|;260.49|2|;260.49|7|;261|2|;261|3|;261|4|;262|1|;263.2|1|;263.3|2|;281|2|;281.4|1|;281.4|10|;281.4|11|;281.4|2|;281.4|3|;281.4|4|;281.4|5|;281.4|6|;281.4|7|;281.4|8|;281.4|9|;282|1|;282|2|;283|1|;284|2|;284|3|;285||;285.2|1|;286||;286|1|;286|2|;286.2||;286.2|1|;286.2|2|;286.2|4|;287|1|1;287|1|2;287|1|4;287|1|6;287|1|7;287.2|2|;287.2|7|;287.3|2|;287.4||;288||;289||;291|1|;291|2|;291.10|1|;291.10|3|;291.12|1|;291.13||;291.2|1|;291.2|2|;291.2|3|;291.3|1|;291.3|3|;291.3|4|;291.3|5|;291.4|1|3;291.4|1|4;291.4|1|6;291.4|1|9;291.4|4|;291.5|2|;291.6|1|;291.6|2|;291.6|5|;291.6|8|;291.8|1|;291.8|2|;292||;295|1|;295|2|;296.2|1|;3|3|;3|6|;4|1|;4|2|;4.2|1|;6|1|;6|2|;6.2|1|;7||;7|1|;7|2|;7|3|;7|4|;7|6|;7|7|;7|8|;74|1|;74|3|;74|5|;74|6|;74|6|1;74|6|3;74|7|;74|8|;74|9|;74.2||;74.2|1|;74.2|10|;74.2|2|;74.2|3|;74.2|4|;74.2|5|;74.2|6|;74.2|7|;74.2|8|;74.2|9|;74.3|3|;74.4||;74.4|3|;74.4|4|;75|1|;75|2|;75|3|;75|5|;75|6|;76|1|;76|2|;76|3|;76|4|;7.2|1|;8|3|;80|1|;80|3|;80|4|;81|1|;81|2|;85||;85|1|;86|1|;86|3|;86|4|;89|1|;8.2|1|;8.2|2|;8.2|4|;9|1|;9|10|;9|11|;9|2|;9|3|;9|5|;9|6|;9|7|;9|8|;9|9|;90|1|;90|4|;91|1|;91|3|;91|5|;92|2|;92.2||;95||;96|1|12;97|1|;98|1|;98|2|;99||;9.2|1|;9.2|5|;9.3|1|;9.3|2|;9.3|3|;9.3|6|"), (T_323AC0000000120, "3|2|;5|1|"), (T_323AC0000000135, "1||;2||"), (T_323AC1000000194, "28||"), (T_325AC0000000226, "1|1|14;13.4|1|;19.4||;5|2|;72.24.7|1|;72.24.7|5|;72.24.7|9|;734|1|;734|2|;734|2|2;734|4|;747.10|1|;747.10|2|;747.10|3|;747.10|4|;747.12||;747.6|3|;747.7||;747.8|1|;747.9||;785|1|;785|2|;786|1|;786|2|;787|2|;788|1|;788|2|;789||;790||;790.2||;796|1|;797|1|;798||;800||;801||1;801||2"), (T_325AC0000000261, "22.2|1|1;22.2|1|2;22.4|1|"), (T_325AC1000000100, "100|6|;11||;11|1|;11.2||;202|1|;202|2|;203|1|;206|1|;206|2|;207|1|;210||;210|1|;211||;22|1|;22|3|;252||;258||;259||;259.2||;260||;268||;27|1|;27|2|;28||;46|1|;46|4|;47||;48||;68|1|;9|3|"), (T_326AC0100000198, "139.12|1|"), (T_326AC1000000237, "44||2;44||3;48|1|"), (T_326AC1000000238, "54.4|1|"), (T_331AC0000000162, "55|1|"), (T_337AC0000000139, "11||;13||;16||;19||;22||;25||;29||;3|2|;3|3|;31||;32||;34||;40|2|;41|2|;43||;43|1|;43|3|;8|2|"), (T_403AC0000000090, "3||;4||"), (T_407AC0000000105, "61.10|1|"), (T_408AC0000000109, "205|2|;205|3|;252|1|;253|2|"), (T_410AC0000000105, "2|8|"), (T_411AC0000000089, "4|3|;49|1|;49|2|"), (T_411AC0000000103, "2|4|"), (T_413AC0000000075, "66||1"), (T_413AC0000000093, "62.2|1|"), (T_414AC0000000099, "2|2|;2|6|;2|9|"), (T_414AC0000000151, "6|1|;7|1|"), (T_415AC0000000118, "2|2|"), (T_416AC0000000123, "2||10;60||;74|1|"), (T_418AC0000000048, "4||;78||"), (T_419AC0000000053, "2|4|"), (T_419AC0000000102, "2|1|"), (T_426AC0000000068, "14||;17||;18|1|;18|3|;19|1|;19|2|;19|4|;19|5|3;2||;21||;22|1|;22|3|;22|5|;23||;24||;3||;38||;40||;42||;43||;44||;45||;46|1|;47||;48||;50||;53||;9||"), (T_426AC1000000104, "2||"), (T_503AC0000000036, "4|2|"), (T_508AC0000000061, "4|2|")] = true := by native_decide
/-- 地方自治法: 1 references resolve only under an alternative reading -/
theorem alt_ok_322AC0000000067 : checkGroupsT [(T_322AC0000000067, "258|1|")] = true := by native_decide
/-- 地方自治法 251_3条8項: 「第六項」 → 地方自治法 -/
theorem fail_322AC0000000067_f0440012 : resolve T_322AC0000000067 ⟨[250,14], some 6, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法 251_3条11項: 「第七項」 → 地方自治法 -/
theorem fail_322AC0000000067_b5b23298 : resolve T_322AC0000000067 ⟨[250,14], some 7, none⟩ = .missingPara := by decide +kernel
/-- 宮内庁法: 8 distinct references resolve -/
theorem refs_ok_322AC0000000070 : checkGroupsT [(T_322AC0000000070, "15|4|;2||;3|1|;3|3|"), (T_411AC0000000089, "56||;57||;58|4|;7|4|")] = true := by native_decide
/-- 昭和二十二年法律第七十二号（日本国憲法施行の際現に効力を有する命令の規定の効力等に関する法律）: 1 distinct references resolve -/
theorem refs_ok_322AC0000000072 : checkGroupsT [(T_322AC0000000072, "1.4|1|")] = true := by native_decide
/-- 会計検査院法: 33 distinct references resolve -/
theorem refs_ok_322AC0000000073 : checkGroupsT [(T_321CONSTITUTION, "90||"), (T_322AC0000000073, "19.2||;19.3|8|;22||5;23||;24||;26||;29||;30.2||;31||;32||;32|1|;32|2|;34||;35||;36||;37||;38||;4|3|"), (T_322AC1000000079, "105||;54.4|1|"), (T_324AC1000000256, "13|2|"), (T_325AC0000000172, "10|3|;11|2|;4|1|;5||;6|1|;6|4|;8|3|;9|2|;9|5|"), (T_411AC0000000042, "19|1|"), (T_415AC0000000057, "105|1|")] = true := by native_decide
/-- 船員法: 382 distinct references resolve -/
theorem refs_ok_322AC0000000100 : checkGroupsT [(T_308AC0000000011, "9|1|;9|2|"), (T_321AC0000000025, "6||"), (T_322AC0000000049, "1||;11||;116|2|;117||;119||;121||"), (T_322AC0000000067, "2|9|1"), (T_322AC0000000100, "1|1|;1|2|;1|2|1;1|2|2;10||;100||;100.10|1|;100.10|2|;100.12||;100.12|2|;100.12|2|1;100.12|3|1;100.12|3|3;100.12|4|2;100.12|4|4;100.14||;100.15||;100.16|1|;100.16|2|;100.17||;100.17|1|;100.17|2|;100.19|1|;100.19|2|;100.19|2|2;100.19|2|4;100.2|1|;100.20||;100.21||;100.22||;100.23||;100.24||;100.25||;100.25|1|;100.26|1|;100.26|1|1;100.26|1|2;100.26|1|3;100.26|1|6;100.26|2|;100.26|2|6;100.3|1|;100.3|1|1;100.3|1|10;100.3|1|12;100.3|1|14;100.3|1|18;100.3|1|23;100.3|1|27;100.3|1|31;100.3|1|34;100.3|1|35;100.3|1|5;100.3|2|;100.3|3|;100.3|4|;100.3|5|2;100.4||;100.6|1|;100.6|3|;100.7||;100.8||;100.9|1|;100.9|2|;101|1|;101|2|;101|3|;104|1|;104|3|;107|1|;107|2|;107|3|;107|4|;109||;11||;111||;112||;112|1|;112|2|;113||;113|1|;113|3|;116|2|;117||;117.2|1|;117.2|2|;117.2|3|;117.2|5|;117.3|1|;117.3|3|;117.4|1|;117.4|3|;118|1|;118|2|;118|3|1;118|3|2;118.2||;118.4||;118.5|1|;118.5|2|;118.5|3|;118.6|1|;118.6|2|;118.6|3|;118.6|4|;12||;120.3|1|;120.3|1|1;120.3|1|2;120.3|2|;120.3|4|;129||;13||;130.2||;130.3||;131||;131||7;131.2||;131.3||;132|1|;133|2|;133|2|4;133|2|6;135|1|;135|2|;13.2|1|;14||;14.3|1|;15||;16||;17||;18||;18|1|2;18|1|3;19||;32|1|;32|1|2;32|2|;32|3|;32|4|;32.2||;32.2|1|3;32.2|1|4;33||;34||;34|1|;34|2|;34|4|;35||;36|1|;36|2|;36|3|;37||;39||;39|1|;39|3|;40||1;40||2;40||4;40||5;40||6;41|1|1;41|1|2;41|1|3;42||;43|1|;43|2|;44.2|1|;44.2|2|;44.3||;44.3|1|;44.3|3|;45||;46||;46|1|4;47|1|;47|2|;49||;50|2|;50|4|;50|5|;53|1|;53|2|;53|3|;54||;55||;56||;58||;58|1|;58.2||;60||;60|1|;60|2|;61||;62||;62|1|;62|2|;63||;64||;64|1|;64|2|;64|3|;64.2|1|;64.2|2|;65||;65.2||;65.2|1|;65.2|2|;65.2|3|;65.2|4|;65.2|5|;65.3||;65.3|1|;65.3|2|;65.3|3|;66||;66.2||;67||;67|1|;67|2|;67.2|1|;68|1|;69||;70||;71||;72||;73||;73|1|;74||;74|1|;74|2|;74|3|;75|1|;75|2|;75|3|;75|4|;78||;8||;80||;80|1|;80|3|;80|4|;81|1|;81|2|;81|3|;81|4|;81.2|1|;81.2|1|3;81.2|1|4;81.2|2|;81.3|1|;81.3|2|;81.3|3|;81.3|3|1;81.3|3|2;81.3|4|2;81.3|4|3;81.3|5|;81.3|5|2;81.3|5|3;81.4||;81.5||;82||;82||1;82||2;82.2|1|;82.2|1|1;82.2|2|;82.2|3|1;82.2|3|2;83||;83|1|;83.10||;83.11||;83.12||;83.13||;83.13||1;83.14|1|;83.16|1|;83.17||;83.18|3|3;83.19||;83.2||;83.20|1|2;83.20|1|4;83.3||;83.3|1|;83.3|2|1;83.3|2|3;83.3|3|2;83.3|3|4;83.4||;83.5|2|;83.6||;83.6|1|;83.7||;83.7|2|;83.8||;83.9|1|;83.9|2|;83.9|2|2;83.9|2|4;84||;85|1|;85|2|;85|3|;86||;86|1|;87|1|;87|2|;88||;88.2||;88.2.2|1|;88.2.2|2|;88.2.2|3|;88.2.2|4|;88.2.2|5|;88.2.2|6|;88.3|1|;88.3|3|;88.3|4|;88.4|1|;88.5||;88.6||;88.7||;89||;9||;91||;92||;93||;94||;95||;96|1|;96|2|;97||;97|1|;97|3|;98||;99||"), (T_323AC0000000130, "34|1|;40|1|;44|1|;44|2|;6|3|;6|4|;6|8|"), (T_324AC0000000187, "26|1|;26|3|;38|4|"), (T_326AC0000000149, "18||;18|4|;19|1|;2|1|;2|2|;2|4|;22.2|5|;4|1|;4|2|;5|1|1;5|1|2"), (T_327AC1000000151, "12|1|;8|1|"), (T_352AC1000000096, "7|2|"), (T_403AC0000000076, "2||1;2||2;61|3|;61.2|3|"), (T_413AC0000000112, "21|1|;4|1|;5|1|"), (T_417AC0000000086, "575|1|;879|1|")] = true := by native_decide
/-- 地域保健法: 18 distinct references resolve -/
theorem refs_ok_322AC0000000101 : checkGroupsT [(T_322AC0000000067, "252.19|1|;252.22|1|"), (T_322AC0000000101, "19||;21|1|;21|3|;24|1|;24|2|2;26|1|;26|2|;26|3|;5|1|;6||"), (T_323AC0000000205, "30.4|2|14"), (T_325AC0000000261, "3|2|"), (T_409AC0000000123, "118|2|1"), (T_410AC0000000114, "16|2|"), (T_505AC0000000046, "23|1|5;23|1|6")] = true := by native_decide
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律）: 11 distinct references resolve -/
theorem refs_ok_322AC0000000109 : checkGroupsT [(T_321AC0000000006, "1|1|"), (T_321AC0000000039, "26|2|;40|1|;41|1|;41|2|"), (T_322AC0000000109, "1|1|;2|3|;3||;4|1|;4|3|;9|1|")] = true := by native_decide
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） 1344条1項: 「第七十一条」 → 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） -/
theorem fail_322AC0000000109_07dc3e91 : resolve T_322AC0000000109 ⟨[71], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） 1344条1項: 「第七十六条」 → 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） -/
theorem fail_322AC0000000109_a969b8cc : resolve T_322AC0000000109 ⟨[76], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） 1344条1項: 「第千三百一条」 → 昭和二十二年法律第百九号（生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律） -/
theorem fail_322AC0000000109_5fc17fcb : resolve T_322AC0000000109 ⟨[1301], none, none⟩ = .missingArticle := by decide +kernel
/-- 皇族の身分を離れた者等の戸籍の取扱い等に関する法律: 26 distinct references resolve -/
theorem refs_ok_322AC0000000111 : checkGroupsT [(T_129AC0000000089, "739||;739|2|;764||;812||"), (T_322AC0000000003, "10||;11||;11|2|;14||;14|1|;14|2|;14|3|;14|4|;14|4|1;14|4|2;38|1|;38|2|;38|4|"), (T_322AC0000000111, "1|1|;1|2|;1|3|;1|4|;11|1|;2|1|;3||;4||;9|1|")] = true := by native_decide
/-- 皇室経済法施行法: 5 distinct references resolve -/
theorem refs_ok_322AC0000000113 : checkGroupsT [(T_322AC0000000004, "2||4;4|1|;6|1|;6|3|;6|4|")] = true := by native_decide
/-- 災害救助法: 66 distinct references resolve -/
theorem refs_ok_322AC0000000118 : checkGroupsT [(T_322AC0000000067, "2|9|1;252.19|1|"), (T_322AC0000000118, "10|1|;10|2|;10|3|;11||;12||;13|1|;13|2|;14||;16||;18||;19||;2||;2|1|;2|2|;2|3|;20|1|;20|2|;20|3|;20|4|;21|1|;21|3|;23||;2.2|1|;2.2|2|;31.2||;32||;4||;4|1|;4|3|;5|1|;5|2|;5|3|;6|1|;6|2|;6|3|;6|5|;7||;7|1|;7|2|;7|4|;7|5|;8||;8|1|;8|2|;8|4|;9|1|;9|2|"), (T_323AC0000000120, "3|2|"), (T_325AC0000000211, "14||"), (T_328AC0000000096, "3|4|4"), (T_336AC0000000223, "2||3;23|7|;23.3|1|;23.3|2|;24|1|;24|2|;28.2|1|;28.2|2|;90.3|2|1;90.3|2|4;90.3|4|"), (T_359AC0000000086, "2||5"), (T_411AC0000000089, "49|1|;49|2|")] = true := by native_decide
/-- 国家公務員法: 233 distinct references resolve -/
theorem refs_ok_322AC0000000120 : checkGroupsT [(T_321CONSTITUTION, "73||"), (T_322AC0000000035, "29.3|1|"), (T_322AC0000000067, "234|1|"), (T_322AC0000000120, "1||;100||;100|1|;100|2|;100|4|;100|5|;102|1|;103||;103|4|;103|5|;106.12|1|;106.16||;106.17|1|;106.17|2|;106.17|3|;106.18|2|;106.19||;106.2||;106.2|1|;106.2|2|2;106.2|4|;106.20|1|;106.23|1|;106.23|3|;106.24|1|;106.24|1|2;106.24|1|3;106.24|2|;106.3|1|;106.3|2|4;106.3|3|;106.3|4|;106.4||;106.4|1|;106.4|4|;106.4|5|;106.4|5|6;106.4|6|;106.4|7|;106.4|9|;106.5||;106.8|1|;107|1|;108||;108.2|5|;108.3|1|;108.3|2|;108.3|4|;108.3|5|;108.3|6|;108.3|9|;108.5|1|;108.6||;108.6|1|;108.6|3|;109||;109||12;109||2;109||4;109|1|14;110|1|1;110|1|15;110|1|17;110|1|19;110|1|4;110|1|7;110|1|8;110|1|9;112||;15||;16|2|;17|1|;17|2|;17|3|;17|5|;18||;18.3|1|;18.3|2|;18.4||;18.7|3|;19||;2|6|;20||;22||;23||;24||;27||;28||;28|2|;3|2|;33|1|;33|2|1;33|2|2;33.2||;34|1|5;34|2|;36||;38||;38||2;38||4;39||;40||;41||;44||;45.2|1|;45.2|1|1;45.2|1|2;45.2|1|3;45.2|1|4;45.2|2|;47|1|;47|3|;48||;5|3|;5|5|;54|1|;54|2|4;54|2|6;54|2|7;55|1|;56||;57||;58||;58|1|;58|2|;58|3|;60||;60.2|1|;60.2|3|;60.2|4|;61.11||;61.2||;61.2|1|;61.2|1|2;61.2|1|3;61.2|2|;61.2|3|;61.2|4|;61.3||;61.4|1|;61.4|2|;61.4|3|;61.4|4|;61.5||;61.6||;61.7|1|;61.9|1|;61.9|2|2;61.9|2|3;63||;65|1|1;67||;68||;7|3|;70||;70.3|1|;70.5|1|;70.6|1|;70.6|1|1;70.6|1|2;70.6|1|3;75||;78||;78.2|1|3;79||1;79||2;8|1|2;8|3|;81.2|1|;81.2|2|1;81.2|2|2;81.2|3|;81.5|1|;81.5|2|;81.5|3|;81.5|4|;81.6|1|;81.6|2|;81.7||;81.7|1|;81.7|2|;82|2|;83|1|;83|2|;84|2|;86||;87||;89||;89|1|;9|2|;90|1|;90|3|;91|2|;91|3|;92||;92.2||;95||;98|2|"), (T_323AC0000000120, "18|1|;21|1|;6||;7|1|;7|5|;8.2||"), (T_323AC0000000257, "2||2;7|1|"), (T_325AC1000000095, "10.2|1|;6.2|1|;8|1|"), (T_329AC0000000164, "4|1|24;4|1|25;41||"), (T_329AC0000000165, "2|5|;30.2|1|2;30.2|1|6;30.2|1|7;31|1|;31|3|"), (T_330AC0000000179, "2|1|"), (T_405AC0000000088, "2||2;2||3;2||7"), (T_411AC0000000089, "50||"), (T_411AC0000000103, "2|1|;2|4|;54|1|"), (T_411AC0000000224, "2|3|"), (T_411AC1000000129, "5|3|;5|4|"), (T_415AC0000000118, "2|2|")] = true := by native_decide
/-- 国家公務員法 8条4項: 「第八十一条の二第二項第三号」 → 国家公務員法 -/
theorem fail_322AC0000000120_d481e1b2 : resolve T_322AC0000000120 ⟨[81,2], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 裁判官分限法: 5 distinct references resolve -/
theorem refs_ok_322AC0000000127 : checkGroupsT [(T_322AC0000000059, "80||"), (T_322AC0000000127, "1|1|;2||;6||"), (T_423AC0000000051, "121||")] = true := by native_decide
/-- 農業協同組合法: 1315 distinct references resolve -/
theorem refs_ok_322AC0000000132 : checkGroupsT [(T_129AC0000000089, "108||;398.10||;467||;724||;724.2||"), (T_132AC0000000048, "601||;608||;609||;612||;613||;614||;615||;617||"), (T_318AC0000000043, "1|1|"), (T_322AC0000000054, "22||1;22||3;8||1;8||4;9|4|1"), (T_322AC0000000067, "2|9|1"), (T_322AC0000000132, "10||;10|1|;10|1|1;10|1|10;10|1|11;10|1|12;10|1|13;10|1|14;10|1|2;10|1|3;10|1|4;10|1|8;10|12|;10|17|;10|18|;10|2|;10|23|;10|24|;10|3|;10|4|;10|5|;10|5|2;10|6|;10|6|1;10|6|10.2;10|6|12;10|6|12.2;10|6|15;10|6|16;10|6|17;10|6|2;10|6|3;10|6|3.2;10|6|4;10|6|5;10|6|6;10|6|6.2;10|6|6.3;10|6|7;10|6|8.2;10|7|;10|7|3;10|7|4;10|7|5;10|7|6;10|7|7;10|8|;100.2||;100.4||;100.5||5;100.6|1|4;101|1|;101|1|23;101|1|40.2;103||3;104|1|;104|2|;106||;11|1|;11|3|;11|4|;11.10|1|;11.11||;11.12||;11.13|1|;11.13|4|;11.17|1|;11.17|4|;11.19|1|;11.19|1|1;11.19|4|;11.2|1|1;11.2|1|2;11.2|2|;11.2|3|;11.20|1|;11.24||;11.24||1;11.24||3;11.24|1|1;11.24|1|4;11.25|1|;11.27||;11.28|1|;11.3||;11.30|1|;11.30|1|1;11.30|1|2;11.30|2|2;11.30|3|;11.30|4|1;11.30|4|2;11.32||;11.34||;11.36||;11.38||;11.39|1|;11.39|2|;11.4||;11.4||1;11.4|1|4;11.40|1|;11.41||;11.42|1|;11.42|4|;11.48|1|;11.48|4|;11.5||;11.50|1|;11.50|3|;11.51|1|;11.51|3|;11.51|4|;11.52|1|;11.52|3|;11.53||;11.55|1|;11.55|2|;11.55|4|;11.56|1|;11.56|2|;11.56|3|;11.57|1|;11.57|2|;11.57|2|2;11.57|2|4;11.58|2|;11.59|1|;11.6|1|;11.60||;11.61|1|;11.62|1|;11.62|2|;11.62|3|;11.63|1|;11.63|2|;11.64|1|;11.64|1|1;11.64|1|2;11.64|2|;11.64|2|1;11.64|2|2;11.64|2|3;11.64|3|;11.64|4|;11.65|1|;11.65|2|;11.65|3|;11.65|4|;11.65|5|;11.65|6|;11.65|7|;11.66|1|;11.66|1|1;11.66|1|10;11.66|1|1.2;11.66|1|4;11.66|1|5;11.66|1|6;11.66|1|7;11.66|1|8;11.66|1|9;11.66|2|1;11.66|2|4;11.66|4|;11.66|5|;11.66|6|;11.66|7|;11.66|8|;11.66|9|;11.66.2||;11.66.2|1|;11.67|1|;11.67|2|;11.67|3|;11.67|4|;11.68|1|;11.68|1|1;11.68|1|2.2;11.68|1|3;11.68|1|4;11.68|1|5;11.68|2|1;11.68|2|2;11.68|4|;11.68|5|;11.68|6|;11.69|1|;11.69|2|;11.69|3|;11.7|1|;11.7|1|1;11.7|1|2;11.7|3|;11.8||;11.8|1|;11.8|2|;11.9||;12|1|1;12|1|2;12|1|4;12|2|1;12|2|2;12|2|3;13||;13|4|;14||;14|1|;14|2|;16|1|;16|2|;16|3|;16|4|;16|5|;16|6|;16|7|;16|8|;17||;18||;19||;20|1|;20|2|;20|3|;21||;21|1|;21|2|;22||;22|1|;22|2|;23||;24||;25||;27||;27|1|3;27|1|4;27|2|;27|3|;28|1|;28|1|1;28|1|10;28|1|11;28|1|12;28|1|6;28|1|8;28|1|9;28|3|;29.2||;29.2|1|;29.2|2|;29.2|2|2;29.2|2|3;29.2|2|4;3|2|;30|10|;30|11|;30|12|;30|12|1;30|13|;30|14|;30|15|;30|2|;30|3|;30|4|;30|5|;30|9|;30.2|4|;30.2|5|;30.3||;30.4||;30.5|1|;30.5|2|;30.5|3|;31|1|;32||;33||;33|3|;34|5|;34|6|;34|7|;34|8|;35||;35|1|;35|2|;35|3|;35|3|2;35|4|;35.2||;35.2|1|;35.2|2|;35.2|4|;35.3|2|;35.3|3|;35.4||;35.5|1|;35.5|2|;35.5|3|;35.5|5|;35.6||;35.6|1|;35.6|10|;35.6|3|;35.6|4|;35.6|4|1;35.6|4|2;35.6|5|;35.6|7|;35.6|8|;35.6|9|;35.6|9|1;35.6|9|2;35.7|1|;35.7|1|1;35.7|1|2;35.7|3|;35.7|4|;35.8|1|;35.8|3|;36||;36|1|;36|10|;36|11|;36|11|2;36|11|3;36|11|4;36|13|;36|2|;36|4|;36|9|;37.2|3|;37.3|1|;38|1|;38|2|;38|4|;38|5|;38|6|;39|1|;40|1|;43|1|;43|2|;43|4|;43.2||;43.3|2|;43.3|3|;43.3|4|;43.4||;43.4|2|;43.4|3|;43.5||;43.5|1|;43.5|1|2;43.5|2|;43.6||;43.6|1|;43.6|2|;43.6|3|;43.6|5|;43.6.2||;43.7||;44|1|;44|2|;44|4|;45|2|;45|3|;46||;46||1;46||2;46||4;46.2||;46.3||;46.4||;46.4|1|;46.4|2|;46.4|3|;46.4|4|;46.4|4|2;48.2||;48.2|1|;48.2|2|;48.2|4|;49||;49|2|;49|2|1;49|2|2;49|2|3;49|3|;50||;50|1|;50|2|;50.2|1|;50.2|2|;50.2|3|;50.2|4|;50.2|7|;50.3|1|;50.3|2|;50.4|1|;50.4|2|;50.4|4|;50.4|5|;50.5||;50.6|1|;51|1|;51|2|;51|3|;51|4|;51|5|;51|6|;51|7|;52||;53||;54|1|;54.2|1|;54.2|2|;54.3|1|;54.3|2|;54.3|4|;54.4||;54.4|1|;54.4|2|;54.4|3|;54.4|4|;54.5||;54.5|1|;54.5|2|;54.5|3|;58|7|;59|1|;59|2|;60||;61||;61|1|;61|2|;62||;62|1|;62|3|;63|1|;64|1|;64|1|1;64|1|2;64|1|4;64|1|5;64|2|;64|4|;64|5|;64|6|;64|7|1;64|7|2;64|7|3;64|8|;64.2||;64.2|1|;64.3||;64.3|1|;64.3|2|;64.3|3|;65||;65|1|;65|2|;65|3|;65|4|;65.2|1|;65.2|3|;65.2|4|;65.3||;65.3|1|;65.3|1|2;65.3|1|3;65.3|2|;65.3|2|2;65.3|2|4;65.4|1|;65.4|2|;66||;66|1|;67||;68||;68.2||;68.2|1|;68.2|2|;68.2|3|;68.2|3|2;68.2|3|4;68.2|4|;69||;7|3|;70|1|;70|2|;70|3|;70.2||;70.3|1|;70.3|2|5;70.3|5|;70.4|1|;70.5|1|;71|1|;72|1|;72.10|1|1;72.10|1|2;72.13|1|1;72.13|1|4;72.16|1|1;72.17|4|;72.17|5|;72.2|1|;72.25|3|;72.25|4|;72.25|4|2;72.25|4|4;72.28|1|;72.29|1|3;72.29|2|;72.3||;72.30||;72.31||;72.32|4|;72.34|1|;72.34|2|;72.35|3|;72.37||;72.40|1|;72.42|1|;72.5|2|;72.9||;73|1|;73|2|;73|4|;73.10||;73.3|1|;73.3|2|;73.3|3|;73.3|4|;73.3|4|1;73.3|4|2;73.3|4|3;73.3|4|5;73.3|4|6;73.3|5|;73.3|6|;73.4||;73.4|1|;73.5|3|;73.6||;73.7||;73.7|1|;73.8|4|;73.8|5|;73.9||;73.9|1|;74||;74|1|;74|2|;74|2|2;74|2|3;74|2|4;76||;78||;78|1|;78|2|1;78|2|2;78|2|5;80||;82||;82|1|;82|2|;82|2|1;82|2|10;82|2|2;82|2|3;82|2|4;82|2|5;82|2|9;83||;84|1|;85||;85|3|;86||;88||;88|1|;88|2|1;88|2|2;88|2|4;88|2|7;88|2|8;89|1|;9||;9|1|;90|1|;92||;92.2|1|;92.2|2|;92.2|3|;92.3|3|;92.4||;92.4|1|;92.5||;92.5.2|1|;92.5.2|2|;92.5.2|2|1;92.5.2|2|2;92.5.3||;92.5.3|1|;92.5.4|1|;92.5.6|1|3;92.5.6|1|4;92.5.7|1|3;92.5.8|1|;92.5.8|2|;92.5.8|4|;92.5.9|1|;92.6|1|;92.6|1|4;92.6|1|5;92.6|1|7;92.6|1|8;92.6|5|1;92.6|5|2;92.6|5|3;92.7|1|8;92.8|1|;92.9|1|;93||;93|1|;93|2|;93|3|;94||;94|1|;94|3|;94|5|;94.2||;94.2|1|;94.2|2|;94.2|3|;95|1|;95|2|;95|3|;95.2||;97||;97||12;97|1|11;97|1|5;97|1|6;97|1|7;97|1|8;97.2||;97.3|1|;97.4|2|;97.4|2|1;97.4|2|2;97.4|2|3;97.4|5|;98|13|;98|15|;98|2|;98|3|;98|6|;98|8|;98|9|;99|1|;99.10|1|;99.10|2|;99.11||;99.2||;99.2||2;99.3||;99.3||3;99.4||;99.4||2;99.5||;99.6||;99.6||3;99.7||;99.8||1;99.8||2;99.9||;99.9||1"), (T_323AC0000000025, "197|1|1;197|1|4.2;197|1|5;197|1|6;197|2|;197.2|1|1;197.2|1|10.3;197.2|1|13;197.2|1|15;198|1|8;199||;2|11|;2|11|1;2|11|3;2|12|;2|17|;2|20|;2|22|;2|3|;2|8|1;2|8|10;2|8|3;2|8|6;2|8|8;2|9|;200||1;200||12.2;200||20;200||21;203|3|;205||1;205||19;205||20;205||6;209.2||;209.2|1|;209.2|2|;209.3|2|;209.4|3|;209.4|5|;209.5|1|;28|6|;28|8|;28|8|3;28|8|4;28|8|5;28|8|6;33|2|;34.2|6|;34.2|8|;34.3|5|;34.3|6|;35||;35|1|1;35|1|8;36.4||;37|1|;37|1|2;37|2|;37.2||;37.3|1|;37.3|1|1;37.3|1|2;37.3|1|6;37.3|2|;37.3|3|;37.4||;37.5||;37.6|1|;37.6|2|;37.6|3|;37.6|4|;37.6|5|;37.7||;38||1;38||2;38||7;38||8;38.2||;39|1|;39|1|1;39|1|2;39|1|3;39|2|;39|3|;39|4|;39|6|;39|7|;40.2||;40.7||;45||;45||3;45||4"), (T_323AC0000000200, "2|1|;26|1|1;26|1|16;26|1|7;26|1|9;30.2|2|;57|2|;59||"), (T_323AC0000000205, "1.5|1|;1.5|2|;41||;42.2|1|;42.2|2|;44|2|1;44|2|10;44|2|12;44|2|8;45|2|;46.5.3|2|;67||;73||"), (T_326AC0100000198, "139.12|1|"), (T_326AC1000000238, "54.4|1|"), (T_327AC0000000229, "2|1|;43|1|"), (T_330AC0000000097, "16.2||;23.3|1|;5||"), (T_331AC0000000121, "12||;12|1|;12|2|;22||;27||;27|1|;8|1|;8|2|"), (T_340AC0000000034, "2||7"), (T_355AC0000000065, "13|1|;19|1|;7||3"), (T_356AC0000000059, "2|1|;2|2|;2|22|;4|5|;52.36|1|;52.36|2|;52.36|3|;52.37|1|;52.37|2|;52.37|2|2;52.38|2|;52.39||;52.39|1|;52.39|2|;52.40|1|;52.40|2|;52.40|3|;52.41||;52.42|1|;52.43||;52.44|1|2;52.44|2|;52.44|3|;52.45||;52.45||1;52.45.2||;52.48||;52.49||;52.50|1|;52.51|1|;52.51|2|;52.52||;52.53||;52.54|1|;52.55||;52.56||;52.56|1|;52.58||;52.60||;52.60.2||;52.61.10||;52.61.11||;52.61.12||;52.61.13||;52.61.14|1|;52.61.14|2|;52.61.15|1|;52.61.15|2|;52.61.16||;52.61.17|1|;52.61.17|1|3;52.61.17|2|;52.61.18||;52.61.19||;52.61.2||;52.61.20||;52.61.21||;52.61.21|1|;52.61.21|2|;52.61.21|3|;52.61.25||;52.61.26||;52.61.27|1|;52.61.28|1|;52.61.28|2|;52.61.3|1|;52.61.3|2|;52.61.3|2|3;52.61.30||;52.61.4|1|;52.61.5|1|1;52.61.5|1|2;52.61.6|1|;52.61.6|3|;52.61.7|1|;52.61.8||;52.61.8|1|;52.61.8|2|;52.62||;52.63|1|;52.63|1|1;52.63|1|3;52.63|2|;52.63|2|1;52.63|2|6;52.64|1|;52.65|1|;52.65|2|;52.66||;52.67|1|;52.67|2|;52.67|2|1;52.67|2|4;52.67|3|;52.67|4|;52.67|5|;52.67|5|1;52.68|1|;52.69||;52.71||;52.73|3|2;52.73|9|;52.74|2|;52.76||;52.77||;52.78|1|;52.79||;52.79||1;52.80|1|;52.81|1|;52.81|2|;52.82|1|;52.82|2|1;52.83|1|;52.83|2|;52.83|3|;52.84|1|;52.84|1|1;52.84|1|2;52.84|2|1;52.84|3|;53|4|;53|6|;56||;56||10;56||11;56||12;56||20;56||21;56||22;56||23;56||24;56||25;56||26"), (T_401AC0000000091, "56||"), (T_405AC0000000088, "12||;14||"), (T_407AC0000000105, "2|1|;2|18|;2|2|;303||;304||;305|1|;306||;307|1|;307|1|3;308.11||;308.13|3|2;308.13|9|;308.14|2|;308.16||;308.17||;308.18|1|;308.19||;308.19||1;308.2||;308.20|1|;308.21||;308.21|1|;308.21|2|;308.22|1|;308.22|2|1;308.23|1|;308.23|2|;308.23|3|;308.24|1|;308.24|1|1;308.24|1|2;308.24|2|1;308.24|3|;308.24|4|;308.3|1|;308.3|1|1;308.3|1|3;308.3|2|;308.3|2|1;308.3|2|6;308.4|1|;308.5|1|;308.5|2|;308.6||;308.7|1|;308.7|2|;308.7|2|1;308.7|2|4;308.7|3|;308.7|4|;308.7|5|;308.7|5|1;308.8|1|;308.9||;311||;311|1|;311|2|;61.10|1|"), (T_409AC0000000123, "8|28|;8|29|"), (T_410AC0000000105, "2|3|;2|4|;2|7|;2|8|"), (T_410AC0000000117, "2|8|"), (T_411AC0000000225, "255||;256||;258||;260||;262||;60||;61|1|"), (T_412AC0000000101, "11|2|;11|4|;11|4|1;11|4|2;11|4|3;11|6|;12||"), (T_412AC0000000103, "2||;2|1|;4|4|;5|3|;6|2|;6|3|;8||"), (T_413AC0000000075, "66||1"), (T_413AC0000000093, "62.2|1|;95.5.5||;95.5.5|1|;95.5.6||"), (T_416AC0000000075, "265||;266||;268||;272||;274||"), (T_416AC0000000151, "2||3"), (T_416AC0000000154, "14|2|;2|1|;2|2|"), (T_417AC0000000086, "11|1|;11|3|;12||;13||;2||34;234|1|;234|2|;234|5|;301||;301|1|;301|2|;302||;302|1|;302|2|;302|3|;302|4|;310||;310|1|;310|2|;310|3|;310|4|;310|5|;310|6|;310|7|;310|7|2;310|8|;310|8|3;310|8|4;311||;311|1|;311|2|;311|3|;311|4|;312||;312|1|;312|2|;312|3|;312|4|;312|5|;312|6|;312|6|3;312|6|4;325.3|1|;325.3|1|4;325.3|1|6;329|1|;337||;337|3|1;337|3|2;338|1|;338|2|;339||;340|1|;340|3|;343|1|;343|2|;344|1|;344|2|;345|1|;345|2|;345|3|;346|2|;349|5|;350||;354||;357|1|;360|1|;361|1|;361|1|3;361|1|5;361|4|;366||;368||;368|1|;381|3|;381|4|;383|1|;383|2|;383|3|;384||;385||;386|1|;386|1|1;386|2|;386|2|1;386|2|2;387||;388||;396|1|;396|2|;396|2|2;396|3|;396|4|;396|5|;396|5|2;396|5|3;397|1|;397|2|;398|1|;398|2|;399|1|;401|3|;403|3|;432|2|;434||;439||;443||;475||;475||3;476||;478|2|;484|1|;499||;499|1|;500|1|;502||;503||;507|1|;507|3|;507|4|;780||;780|3|;828|1|;828|1|1;828|1|10;828|1|5;828|1|6;828|1|7;828|1|8;828|2|;828|2|1;828|2|10;828|2|5;828|2|6;828|2|7;828|2|8;830||;831||;831|1|;834||;834||1;834||10;834||16;834||17;834||5;834||6;834||7;834||8;835||;835|1|;836||;836|1|;836|3|;837||;838||;839||;843||;843|1|;843|1|3;843|1|4;843|2|;843|4|;846||;847|1|;847|2|;847|4|;847.2||;847.3||;849|11|;849|2|;849|3|2;849|3|3;849|6|;849.2||2;849.2||3;850|4|;851||;853|1|2;853|1|3;868|1|;868|6|;869||;870|2|;870|2|1;870|2|6;870.2||;871||;872||;872||5;872.2||;873||;874||;874||4;875||;876||;879|3|;940|3|;941||;946||;946|3|;947||;951|2|;953||;955||;955|1|;955|2|;976||"), (T_418AC0000000048, "11|1|1;11|1|3;11|1|5;11|1|7;75|2|;78||"), (T_418AC0000000108, "103||;104||;146||;163||;164||;166|1|;169|1|;173|1|;180|1|;223||;23|2|;23|4|;230|2|;267||;269||;270|2|;270|4|;28||;3||;3||3;35||;4|3|;40|2|;55||;56|1|;6||;79||;89||;93||;95||;96||;98||"), (T_419AC0000000102, "2|1|"), (T_421AC0000000059, "2|2|;2|3|"), (T_425AC0000000101, "2|4|"), (T_506AC0000000052, "26|1|")] = true := by native_decide
/-- 農業協同組合法: 5 references resolve only under an alternative reading -/
theorem alt_ok_322AC0000000132 : checkGroupsT [(T_322AC0000000132, "92.5.9||;92.5.9|1|;92.8||;92.8|1|;92.9|1|")] = true := by native_decide
/-- 農業協同組合法 73条2項: 「同項第二号」 → 農業協同組合法 -/
theorem fail_322AC0000000132_fcd24544 : resolve T_322AC0000000132 ⟨[54,5], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 海難審判法: 18 distinct references resolve -/
theorem refs_ok_322AC0000000135 : checkGroupsT [(T_322AC0000000100, "103|1|;19||"), (T_322AC0000000135, "16|2|;17|1|;27|1|2;28|1|;32|2|;35|1|;44|1|;49||;51||;6||;8||"), (T_326AC0000000149, "22.2|1|;22.2|7|;22.3|1|;22.3|2|;7|1|")] = true := by native_decide
/-- 職業安定法: 162 distinct references resolve -/
theorem refs_ok_322AC0000000141 : checkGroupsT [(T_140AC0000000045, "204||;206||;208||;208.2||;222||;247||"), (T_211AC0000000070, "208||;213.2||;214|1|"), (T_314AC0000000073, "156||;159||;160|1|"), (T_322AC0000000026, "1||"), (T_322AC0000000050, "51||;54|1|"), (T_322AC0000000067, "2|9|1"), (T_322AC0000000120, "106.2|2|3;18.5|1|;18.7|1|"), (T_322AC0000000141, "1||;11|1|;11|3|;17|2|;20||;20|1|;20|2|;27|1|;27|2|;29|1|;3||;30|1|;30|2|;30|3|;30|4|;31||;31|1|;31|2|;32||;32||1;32||2;32||4;32||5;32||8;32||9;32|1|1;32|1|2;32.10||;32.11|1|;32.12||;32.12|1|;32.13||;32.14||;32.15||;32.16||;32.16|1|;32.16|2|;32.16|3|;32.3|1|;32.3|1|2;32.3|2|;32.3|4|;32.4||;32.4|1|;32.4|2|;32.5||;32.5|1|;32.6|2|;32.6|3|;32.6|5|;32.6|6|;32.7||;32.7|1|;32.7|2|;32.8|1|;32.8|2|;32.9||;32.9|1|;32.9|1|1;32.9|1|2;32.9|1|3;32.9|2|;33|1|;33|4|;33|5|;33.2||;33.2|1|;33.2|1|1;33.2|1|2;33.2|7|;33.3||;33.3|1|;33.3|2|;33.4||;33.5||;36|1|;36|2|;36|3|;37||;39||;4|6|3;4|6|4;40||;41|1|;41|2|;42||;43.2||;43.2|1|;43.2|2|;43.2|3|;43.3||;43.4||;43.8||;44||;45||;45.2||;46||;48||;48.2||;48.3|1|;49||;50|1|;50|2|;51||;51|1|;5.3||;5.3|1|;5.3|2|;5.3|3|;5.4|1|;5.4|2|;5.4|3|;5.5||;5.5|1|;5.6|1|;5.6|3|;5.7|1|;63||;9||"), (T_323AC0000000130, "6|1|"), (T_326CO0000000319, "73.2|1|"), (T_329AC0000000115, "102||;103.2||;104|1|"), (T_329AC0000000165, "65.10|2|"), (T_344AC0000000064, "15.7|1|;27|1|;30.3||"), (T_344AC0000000084, "46||;48|1|"), (T_346AC0000000068, "26|1|;26|2|"), (T_349AC0000000116, "58||;83||;86||"), (T_351AC0000000033, "2|10|"), (T_360AC0000000088, "2||1;2||3"), (T_363AC0000000040, "2||1;2||2"), (T_403AC0000000077, "2||6"), (T_405AC0000000088, "15||"), (T_411AC0000000103, "54|1|")] = true := by native_decide

end JpLaw