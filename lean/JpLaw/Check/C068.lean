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
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D016
import JpLaw.Data.D017
import JpLaw.Data.D018
import JpLaw.Data.D019
import JpLaw.Data.D020
import JpLaw.Data.D021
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
import JpLaw.Data.D037
import JpLaw.Data.D038
import JpLaw.Data.D039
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
import JpLaw.Data.D056
import JpLaw.Data.D057
import JpLaw.Data.D063
import JpLaw.Data.D071
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 地震防災対策特別措置法: 27 distinct references resolve -/
theorem refs_ok_407AC1000000111 : checkGroupsT [(T_130AC0000000029, "1||"), (T_323AC0000000205, "31||"), (T_324AC0000000195, "2|2|1"), (T_325AC0000000218, "2|5|2;2|5|3;2|5|4"), (T_325AC1000000137, "3||1;3||2"), (T_326AC1000000249, "41||"), (T_331AC0000000101, "2|1|"), (T_333AC0000000030, "2|3|"), (T_336AC0000000223, "14|1|;17|1|;40||;42||;43||"), (T_339AC0000000167, "3|2|"), (T_344AC0000000057, "2|2|"), (T_407AC1000000111, "11|1|;3|1|7;3|2|;4|3|;7|2|1;7|2|3;7|2|4;7|2|5;7|2|6")] = true := by native_decide
/-- 科学技術・イノベーション基本法: 5 distinct references resolve -/
theorem refs_ok_407AC1000000130 : checkGroupsT [(T_407AC1000000130, "12|1|;12|2|2;17||;7||"), (T_420AC0100000063, "2|9|")] = true := by native_decide
/-- 接収刀剣類の処理に関する法律: 2 distinct references resolve -/
theorem refs_ok_407AC1000000133 : checkGroupsT [(T_407AC1000000133, "4|1|;4|2|")] = true := by native_decide
/-- 阪神・淡路大震災についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令: 12 distinct references resolve -/
theorem refs_ok_407CO0000000011 : checkGroupsT [(T_337AC0000000150, "12|1|;2|1|;25|1|"), (T_337CO0000000403, "24||;25||;27||;27||1;33||;43|1|2;43|1|3"), (T_407AC0000000016, "2|1|"), (T_407CO0000000011, "1||")] = true := by native_decide
/-- 阪神・淡路大震災についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 2条1項: 「第十五条第一項」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_407CO0000000011_71ef3740 : resolve T_337AC0000000150 ⟨[15], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 2条1項: 「第二十八条」 → 激甚災害に対処するための特別の財政援助等に関する法律施行令 -/
theorem fail_407CO0000000011_7a71dbf2 : resolve T_337CO0000000403 ⟨[28], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 3条1項: 「第三十一条」 → 激甚災害に対処するための特別の財政援助等に関する法律施行令 -/
theorem fail_407CO0000000011_eb0a3ea8 : resolve T_337CO0000000403 ⟨[31], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 3条1項: 「第二十六条」 → 激甚災害に対処するための特別の財政援助等に関する法律施行令 -/
theorem fail_407CO0000000011_7d3e01d8 : resolve T_337CO0000000403 ⟨[26], none, none⟩ = .deletedArticle := by decide +kernel
/-- 平成六年の三陸はるか沖地震による青森県八戸市の区域に係る災害についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令: 1 distinct references resolve -/
theorem refs_ok_407CO0000000014 : checkGroupsT [(T_337AC0000000150, "2|1|")] = true := by native_decide
/-- 平成六年の三陸はるか沖地震による青森県八戸市の区域に係る災害についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 2条1項: 「第十五条第一項」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_407CO0000000014_71ef3740 : resolve T_337AC0000000150 ⟨[15], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 原子爆弾被爆者に対する援護に関する法律施行令: 71 distinct references resolve -/
theorem refs_ok_407CO0000000026 : checkGroupsT [(T_211AC0000000070, "88|1|"), (T_322AC0000000067, "2|9|1"), (T_333AC0000000192, "45|6|"), (T_406AC0000000117, "1||1;1||2;11|1|;11|2|;12|1|;12|2|;12|3|;13|2|;15|3|;17|1|;17|3|;18|1|;19|1|;2|2|;2|3|;20|1|;21||;24|1|;24|2|;24|3|;25|1|;25|2|;25|3|;26|1|;26|2|;26|3|;27|1|;27|2|;27|4|;28|1|;28|2|;28|3|;31||;32||;33|3|;43|1|;43|2|;51||;7||"), (T_407CO0000000026, "10|1|;11||;12||;13||;15||;16||;19||;1.2||;2||;20||;20||6;20|1|6;21||;22|1|;3|1|;3|2|;4||;5||;6||;8||;8|1|;8|2|;8|3|;8|4|"), (T_409AC0000000123, "179||;41|1|;53|1|;8|4|;8.2|3|")] = true := by native_decide
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令: 377 distinct references resolve -/
theorem refs_ok_407CO0000000029 : checkGroupsT [(T_322CO0000000268, "3.2|1|"), (T_323AC0000000025, "76|1|"), (T_325AC0000000201, "2||9.2;2||9.3"), (T_329AC0000000061, "100||2"), (T_329AC0000000119, "77||;78|1|"), (T_329CO0000000150, "62||;65||;87|3|;88|1|"), (T_329CO0000000164, "2|1|;3|1|"), (T_332AC0000000026, "31.2|2|10;31.2|2|11;31.2|2|12;31.2|2|7;31.2|3|;33||;33.2|1|;33.2|2|;33.3||;33.4||;33.6||;33.6|1|;34||;34|1|;34|2|;34|2|1;34.2||;34.2|1|;34.3||;34.3|1|;35||;35|1|;36.2||;36.2|1|;36.2|2|;36.5||;37|1|;37|6|;37.5||;37.5|1|;37.5|4|;37.5|5|;37.6|1|;37.6|1|1;37.6|1|2;41||;41|1|;41|17|;41|18|;41|2|;41|3|;41|5|;41|7|;41.2.2||;41.3||;52.2||;52.3||;62.3|4|10;62.3|4|11;62.3|4|12;62.3|4|7;62.3|5|;62.3|9|;63|4|;65.10||;65.10|1|;65.3||;65.3|1|;65.3|1|1;65.4||;65.4|1|;65.5||;65.5|1|;65.7||;65.7|1|;65.7|8|;65.7|9|;65.8|1|;65.8|2|;65.8|7|;65.8|8|;66.12||;66.13||;68.2||"), (T_332CO0000000043, "19|10|;20|4|;20.2|15|;25|23|;25.11|5|;25.8|11|;26.3|3|;26.3|4|;30|3|;30|3|1;30|4|;31||;34||;34|2|;38.4|25|;39.7|36|"), (T_337AC0000000066, "19|3|;24||;26||"), (T_337AC0000000069, "2|1|"), (T_340AC0000000033, "183||;2|1|20;2|1|5;203.2||;204|1|;35|2|2;58|1|;60|1|;72|1|"), (T_340AC0000000034, "2||12;2||12.10;2||12.2;2||12.3;2||14;2||18;2||23;2||31.3;50|1|;50|5|;57||;62.6||;62.6|1|;67|2|;67|3|;81||"), (T_340CO0000000096, "111||;112||;142||;143||;203||;205|1|;205|2|;206|1|1;206|1|3;206|2|;206|3|"), (T_340CO0000000097, "138|1|;73||;73|2|"), (T_346AC0000000032, "2|1|"), (T_403AC0000000069, "16||;2||7;22||"), (T_407AC0000000011, "10|1|;11|1|;11|2|;12|1|;12|6|1;13|1|;13|1|1;13|2|;13.2|1|;14|1|;14|2|;14|3|;14|4|;14|5|;14|6|;14|6|1;14|6|2;14|7|;14|7|1;15|1|;15|2|;16|1|;16|3|;17|1|;17|3|;17|5|;18|1|;19|1|;19|1|1;19|2|;2|1|;2|2|;2|3|;2|5|3;2|5|7;20||;20|1|;20|10|;20|13|;20|2|;20|3|;20|4|;20|6|;20|7|;20|8|;21||;21|1|;21|10|;21|13|;21|14|;21|15|;21|2|;21|2|1;21|4|;21|4|1;21|4|2;21|4|3;21|7|;21|8|;21|9|;22||;22||1;23|1|;23|1|1;23|6|;24|1|;24|2|;25|1|;25|2|;26.2|1|;26.2|3|;26.2|5|;26.3|1|;26.4|1|;26.5||;26.5|1|;26.5|10|;26.5|13|;26.5|2|;26.5|3|;26.5|4|;26.5|6|;26.5|7|;26.5|8|;26.6||;26.6|1|;26.6|10|;26.6|11|;26.6|12|;26.6|14|;26.6|15|;26.6|16|;26.6|3|;26.6|3|1;26.6|5|;26.6|5|1;26.6|5|2;26.6|5|3;26.6|8|;26.6|9|;26.7||;26.7||1;29|1|;3|1|;3|2|;30|1|;32|1|;33|1|;34|1|;34|2|;35|1|;36|1|;36|2|;37|1|;38||;4|1|;4|2|;4|3|;4|4|;4|6|;41||;42|1|;43|1|;43|3|;43|4|;44|1|;44|1|1;44|1|2;44|2|;45|1|;45|1|1;45|1|2;45|1|3;45|2|;46||;8|1|;8.2|1|;9|1|"), (T_407CO0000000029, "1|1|2;1|1|4;13|18|;14.2|1|;14.2|2|4;14.2|2|5;15|1|;15|1|4;15|2|;18|10|1;18|10|2;18|11|;18|13|1;18|13|2;18|16|1;18|16|2;18|17|;18|17|1;18|17|2;18|18|;18|19|;18|21|3;18|24|3;18|28|1;18|28|2;18|28|3;18|28|4;18|28|5;18|29|3;18|3|;18|7|1;18|7|2;18|8|;19|4|;2||;2|1|;21.5|10|1;21.5|10|2;21.5|11|;21.5|13|1;21.5|13|2;21.5|16|1;21.5|16|2;21.5|17|;21.5|17|1;21.5|17|2;21.5|18|;21.5|19|;21.5|21|4;21.5|24|4;21.5|28|1;21.5|28|2;21.5|28|3;21.5|28|4;21.5|28|5;21.5|29|4;21.5|3|;21.5|7|1;21.5|7|2;21.5|8|;22|3|;23|3|;24|2|;25|3|;26|2|;27|4|;28|2|1;28|2|2;29|1|;29|2|;29|2|3;29|2|4;35|1|4;35|3|;35|4|3;35|5|;35|5|2;8||;8|1|;8|1|1;8|1|2;8|1|3;8|1|4;8|2|;8|3|;8|4|;8.3|1|2;9|1|4"), (T_408AC0000000093, "3|1|2")] = true := by native_decide
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令: 4 references resolve only under an alternative reading -/
theorem alt_ok_407CO0000000029 : checkGroupsT [(T_332CO0000000043, "25|24|"), (T_407AC0000000011, "21|10|;26.5|6|"), (T_407CO0000000029, "8|1|2")] = true := by native_decide
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 2条1項: 「第十八条の五第二十四項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_043fb729 : resolve T_332CO0000000043 ⟨[18,5], some 24, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 5条3項: 「第百四十二条第三号」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_661971c3 : resolve T_407AC0000000011 ⟨[142], none, some [3]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 9条4項: 「第百三十三条の二」 → 所得税法施行令 -/
theorem fail_407CO0000000029_afbf3419 : resolve T_340CO0000000096 ⟨[133,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 11条4項: 「第三十三条第三項第二号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_eb912dcb : resolve T_332AC0000000026 ⟨[33], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 11条5項: 「第三十七条の九の二」 → 租税特別措置法 -/
theorem fail_407CO0000000029_033e1a55 : resolve T_332AC0000000026 ⟨[37,9,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 11条5項: 「第三十七条の九の五」 → 租税特別措置法 -/
theorem fail_407CO0000000029_c681aa56 : resolve T_332AC0000000026 ⟨[37,9,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 11条5項: 「第三十七条の九の二第一項第二号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_a8005ace : resolve T_332AC0000000026 ⟨[37,9,2], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 11条5項: 「第三十七条の九の五第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_0241c6a9 : resolve T_332AC0000000026 ⟨[37,9,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 12条2項: 「第三十四条の二第二項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_8391ce69 : resolve T_407AC0000000011 ⟨[34,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 12条2項: 「第三十四条の三第二項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_99caab60 : resolve T_407AC0000000011 ⟨[34,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条9項: 「第二十五項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_5cc80e00 : resolve T_332CO0000000043 ⟨[25], some 25, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条9項: 「第二十五条第二十三項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_8860dfcf : resolve T_407AC0000000011 ⟨[25], some 23, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条9項: 「同条第二十五項第二号」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_4cb55c29 : resolve T_407AC0000000011 ⟨[25], some 25, some [2]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条9項: 「第三号」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_611d70a7 : resolve T_407AC0000000011 ⟨[25], some 25, some [3]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条10項: 「第二十五条第二十七項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_c47d5444 : resolve T_332CO0000000043 ⟨[25], some 27, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条10項: 「第二十五条第二十七項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_5d7abbb8 : resolve T_332AC0000000026 ⟨[25], some 27, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十六条の六」 → 租税特別措置法 -/
theorem fail_407CO0000000029_847baaa6 : resolve T_332AC0000000026 ⟨[36,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十七条の七」 → 租税特別措置法 -/
theorem fail_407CO0000000029_e2433f94 : resolve T_332AC0000000026 ⟨[37,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十七条の九の三」 → 租税特別措置法 -/
theorem fail_407CO0000000029_e85706b4 : resolve T_332AC0000000026 ⟨[37,9,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十六条の六第三項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_ded2120b : resolve T_332AC0000000026 ⟨[36,6], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「同項第三号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_bc86ccd2 : resolve T_332AC0000000026 ⟨[37,6], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十七条の七第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_177934a5 : resolve T_332AC0000000026 ⟨[37,7], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十七条の九の二第一項第一号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_08c07805 : resolve T_332AC0000000026 ⟨[37,9,2], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 13条21項: 「第三十七条の九の三第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_6e166b04 : resolve T_332AC0000000026 ⟨[37,9,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 14条4項: 「第三十六条の六第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_c28a8455 : resolve T_332AC0000000026 ⟨[36,6], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 14条4項: 「第三十六条の六第二項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_8723bfac : resolve T_332AC0000000026 ⟨[36,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 14_2条1項: 「第四十一条の三の二第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_c2366534 : resolve T_332AC0000000026 ⟨[41,3,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 14_2条1項: 「第四項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_d964a1bb : resolve T_332AC0000000026 ⟨[41,3,2], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 14_2条1項: 「同条第二項第二号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_63956a7a : resolve T_332AC0000000026 ⟨[41], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 15条4項: 「第六十条の二」 → 法人税法施行令 -/
theorem fail_407CO0000000029_7902d52b : resolve T_340CO0000000097 ⟨[60,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 15条5項: 「同項第五号」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_821f10dc : resolve T_332CO0000000043 ⟨[30], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 17条2項: 「第六十五条の四第一項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_4255f5c3 : resolve T_407AC0000000011 ⟨[65,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 17条2項: 「第六十五条の五第一項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407CO0000000029_15738078 : resolve T_407AC0000000011 ⟨[65,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 17条3項: 「第六十五条の七第十五項第一号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_36b161cb : resolve T_332AC0000000026 ⟨[65,7], some 15, some [1]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 18条13項: 「第六十五条の七第十五項第三号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_d022301d : resolve T_332AC0000000026 ⟨[65,7], some 15, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 18条16項: 「第六十八条の七十八第八項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_d51045f6 : resolve T_332AC0000000026 ⟨[68,78], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 18条25項: 「第六十五条の七第十五項第四号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_9fca59a8 : resolve T_332AC0000000026 ⟨[65,7], some 15, some [4]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 18条35項: 「第十四条の五第三号」 → 法人税法施行令 -/
theorem fail_407CO0000000029_7ed64a4a : resolve T_340CO0000000097 ⟨[14,5], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 19条1項: 「第四十二条の八第六項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_b7f10dcc : resolve T_332AC0000000026 ⟨[42,8], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 19条2項: 「第六十六条の十四」 → 租税特別措置法 -/
theorem fail_407CO0000000029_f9954a48 : resolve T_332AC0000000026 ⟨[66,14], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 19条3項: 「第十四条第一項第九号」 → 法人税法施行令 -/
theorem fail_407CO0000000029_7db9a83b : resolve T_340CO0000000097 ⟨[14], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 19条7項: 「第三十四条の三」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_cc3e42f4 : resolve T_332CO0000000043 ⟨[34,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 19条7項: 「第三十四条の三第二項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_2900cc2c : resolve T_332CO0000000043 ⟨[34,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条2項: 「第八十一条の三第一項」 → 法人税法 -/
theorem fail_407CO0000000029_809e30d2 : resolve T_340AC0000000034 ⟨[81,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第六十八条の四十」 → 租税特別措置法 -/
theorem fail_407CO0000000029_eaa6492f : resolve T_332AC0000000026 ⟨[68,40], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第六十八条の四十一」 → 租税特別措置法 -/
theorem fail_407CO0000000029_ce067acb : resolve T_332AC0000000026 ⟨[68,41], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第三十九条の六十九第三項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_546a7686 : resolve T_332CO0000000043 ⟨[39,69], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第四項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_4102a9c0 : resolve T_332CO0000000043 ⟨[39,69], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第三十九条の七十第一項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_2e7f1e04 : resolve T_332CO0000000043 ⟨[39,70], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第二項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_ad0f7429 : resolve T_332CO0000000043 ⟨[39,70], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「第三十九条の六十九第三項第一号」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_bb64e20d : resolve T_332CO0000000043 ⟨[39,69], some 3, some [1]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_2条3項: 「同項第五号」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_ea63c6cd : resolve T_332CO0000000043 ⟨[39,69], some 3, some [5]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_4条1項: 「第六十八条の七十四第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_79806fc3 : resolve T_332AC0000000026 ⟨[68,74], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_4条2項: 「第六十八条の七十八」 → 租税特別措置法 -/
theorem fail_407CO0000000029_30edb376 : resolve T_332AC0000000026 ⟨[68,78], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_4条2項: 「第六十八条の七十八第十五項第一号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_f4f00de7 : resolve T_332AC0000000026 ⟨[68,78], some 15, some [1]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条13項: 「第六十八条の七十八第十五項第三号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_e35f30df : resolve T_332AC0000000026 ⟨[68,78], some 15, some [3]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条18項: 「第六十八条の七十八第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_0b7a4e9b : resolve T_332AC0000000026 ⟨[68,78], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条18項: 「第九項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_e61c5661 : resolve T_332AC0000000026 ⟨[68,78], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条20項: 「第三十九条の百六第二十六項」 → 租税特別措置法施行令 -/
theorem fail_407CO0000000029_a76189e8 : resolve T_332CO0000000043 ⟨[39,106], some 26, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条23項: 「第六十八条の七十九第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_c3df4c2a : resolve T_332AC0000000026 ⟨[68,79], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条23項: 「同条第三項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_1e3bd9fc : resolve T_332AC0000000026 ⟨[68,79], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条23項: 「第六十八条の七十九第八項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_1aec8d13 : resolve T_332AC0000000026 ⟨[68,79], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条23項: 「第六十八条の七十九第九項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_6080adda : resolve T_332AC0000000026 ⟨[68,79], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条25項: 「第六十八条の七十八第十五項第四号」 → 租税特別措置法 -/
theorem fail_407CO0000000029_24a768f6 : resolve T_332AC0000000026 ⟨[68,78], some 15, some [4]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条38項: 「第八十一条の十八第一項」 → 法人税法 -/
theorem fail_407CO0000000029_8c0b6176 : resolve T_340AC0000000034 ⟨[81,18], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条42項: 「第六十八条の六十八第九項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_2ce2bdb4 : resolve T_332AC0000000026 ⟨[68,68], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条42項: 「第六十八条の六十九第四項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_e71841a7 : resolve T_332AC0000000026 ⟨[68,69], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条43項: 「第六十八条の八十一第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_e5697351 : resolve T_332AC0000000026 ⟨[68,81], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条43項: 「第六十八条の七十四」 → 租税特別措置法 -/
theorem fail_407CO0000000029_f47019d2 : resolve T_332AC0000000026 ⟨[68,74], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条43項: 「第六十八条の七十六」 → 租税特別措置法 -/
theorem fail_407CO0000000029_3b476d7e : resolve T_332AC0000000026 ⟨[68,76], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条43項: 「第六十八条の八十一」 → 租税特別措置法 -/
theorem fail_407CO0000000029_9fc36cc8 : resolve T_332AC0000000026 ⟨[68,81], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条43項: 「第六十八条の七十五第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_fc707da3 : resolve T_332AC0000000026 ⟨[68,75], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 21_5条43項: 「第六十八条の七十六第一項」 → 租税特別措置法 -/
theorem fail_407CO0000000029_cb3d9ad3 : resolve T_332AC0000000026 ⟨[68,76], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 被災市街地復興特別措置法施行令: 18 distinct references resolve -/
theorem refs_ok_407CO0000000036 : checkGroupsT [(T_329AC0000000119, "103|4|;39|2|;51.10|2|;55|13|;55|6|;71.3|10|;71.3|15|"), (T_330CO0000000047, "4|1|"), (T_407AC0000000014, "12|1|;13|1|;17|1|2;17|3|;2||5;7|1|1;7|1|3;7|2|1;7|2|2;8|1|")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律第二条第一項の特定被災地方公共団体である市町村を定める政令: 1 distinct references resolve -/
theorem refs_ok_407CO0000000040 : checkGroupsT [(T_407AC0000000016, "2|1|")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令: 19 distinct references resolve -/
theorem refs_ok_407CO0000000042 : checkGroupsT [(T_322AC0000000067, "252.19|1|"), (T_326AC0000000045, "2|2|7"), (T_332AC0000000177, "3|1|"), (T_338AC0000000133, "15||"), (T_345AC0000000137, "8|1|"), (T_346CO0000000300, "5|2|"), (T_407AC0000000016, "18|1|;18|2|2;21||;22||;23|2|;53||;53|1|;53|2|;54|1|;54|2|"), (T_407CO0000000042, "5||;5|2|1;5|2|3")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 3条1項: 「第二条第二項」 → 廃棄物の処理及び清掃に関する法律施行令 -/
theorem fail_407CO0000000042_cf9175b1 : resolve T_346CO0000000300 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 4条1項: 「第二十七条第四項」 → 身体障害者福祉法 -/
theorem fail_407CO0000000042_17f7c206 : resolve T_324AC1000000283 ⟨[27], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 4条1項: 「第十九条」 → 知的障害者福祉法 -/
theorem fail_407CO0000000042_580d8daa : resolve T_335AC0000000037 ⟨[19], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条1項: 「第百二十九条第一項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_150e800b : resolve T_329AC0000000115 ⟨[129], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条2項: 「第百十七条第三項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_8fd188e2 : resolve T_329AC0000000115 ⟨[117], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条2項: 「第百三十九条第一項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_354451b8 : resolve T_329AC0000000115 ⟨[139], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条2項: 「第二項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_2c13aaa5 : resolve T_329AC0000000115 ⟨[139], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条2項: 「第百三十八条第一項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_29c94efc : resolve T_329AC0000000115 ⟨[138], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条2項: 「第百二十九条第二項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_500aef31 : resolve T_329AC0000000115 ⟨[129], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条2項: 「第百三十八条第四項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_ad15cff6 : resolve T_329AC0000000115 ⟨[138], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条3項: 「第百四十条第一項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_639ba074 : resolve T_329AC0000000115 ⟨[140], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の厚生省関係規定の施行等に関する政令 5条3項: 「第四項」 → 厚生年金保険法 -/
theorem fail_407CO0000000042_aeb2d6c1 : resolve T_329AC0000000115 ⟨[140], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律の通商産業省関係規定の施行に関する政令: 16 distinct references resolve -/
theorem refs_ok_407CO0000000044 : checkGroupsT [(T_325AC0000000264, "12||;2|5|4;3.2|1|"), (T_325CO0000000350, "2|1|"), (T_337AC0000000150, "12|1|"), (T_407AC0000000016, "66||;67|1|;67|1|1;67|2|;67|4|;67|6|;69||;69||1;69||2"), (T_407CO0000000011, "1||;4||")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律による神戸港の特定用途港湾施設の災害復旧事業に対する補助の対象となる施設等を定める政令: 11 distinct references resolve -/
theorem refs_ok_407CO0000000045 : checkGroupsT [(T_325AC0000000218, "55.7|1|;55.7|3|;55.7|5|"), (T_326CO0000000004, "5||;5|1|5;6||;6||6;6||7;6||8"), (T_407AC0000000016, "71||;72||")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律第七十六条の都市施設を定める政令: 14 distinct references resolve -/
theorem refs_ok_407CO0000000046 : checkGroupsT [(T_327AC1000000180, "2|2|1;2|2|4;2|2|9"), (T_327CO0000000479, "34.3||1"), (T_331AC0000000079, "2|1|1"), (T_331CO0000000290, "25||"), (T_343AC0000000100, "11|1|2;20|1|;21|2|;5||"), (T_361AC0000000092, "12|3|;7|1|;8|1|"), (T_407AC0000000016, "76||")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律第七十六条の都市施設を定める政令 -条1項: 「第十八条第二項」 → 道路法施行令 -/
theorem fail_407CO0000000046_86c3397d : resolve T_327CO0000000479 ⟨[18], some 2, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律第七十九条の消防施設等を定める政令: 7 distinct references resolve -/
theorem refs_ok_407CO0000000048 : checkGroupsT [(T_322AC0000000067, "252.19|1|"), (T_322CO0000000016, "177||"), (T_323AC0000000109, "5|1|4"), (T_407AC0000000016, "79||;80|1|;80|1|1;80|1|2")] = true := by native_decide
/-- 主要食糧の需給及び価格の安定に関する法律施行令: 53 distinct references resolve -/
theorem refs_ok_407CO0000000098 : checkGroupsT [(T_143AC0000000054, "14||;14||2;14||9;15|1|;15|1|3.2;16|1|;19|1|;19.2|1|"), (T_327AC0000000112, "6||"), (T_329AC0000000061, "67||"), (T_329AC0000000149, "4||"), (T_329CO0000000129, "3||"), (T_335AC0000000036, "9.2|1|"), (T_335CO0000000069, "2|1|;2|2|"), (T_406AC0000000113, "17|1|;3|1|;30|1|;34|1|;34|1|3;35||;36||2;42|1|;45|1|;45|1|3;49|1|;5|1|;5|2|2;5|3|;5|3|3;52|1|;7.2||;7.3||;7.3|1|;7.3|2|"), (T_407CO0000000098, "13||2;16|1|1;16|1|2;17|1|;17|1|1;17|1|2;17|1|3;17|1|4;4|1|;4|3|3;7||2;7||3;7||4;8||;8|1|;8|2|;8|3|;8|4|")] = true := by native_decide
/-- 主要食糧の需給及び価格の安定に関する法律施行令 10条1項: 「第九条第四号」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う外国為替令等の臨時特例に関する政令 -/
theorem fail_407CO0000000098_20fced66 : resolve T_327CO0000000127 ⟨[9], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 主要食糧の需給及び価格の安定に関する法律施行令 10条1項: 「第六号」 → 日本国とアメリカ合衆国との間の相互協力及び安全保障条約第六条に基づく施設及び区域並びに日本国における合衆国軍隊の地位に関する協定の実施に伴う外国為替令等の臨時特例に関する政令 -/
theorem fail_407CO0000000098_f83ca48d : resolve T_327CO0000000127 ⟨[9], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法の年金の額の改定に関する政令: 2 distinct references resolve -/
theorem refs_ok_407CO0000000116 : checkGroupsT [(T_333AC0000000128, "89|2|"), (T_407CO0000000116, "1||")] = true := by native_decide
/-- 国家公務員共済組合法の年金の額の改定に関する政令 3条1項: 「第八十七条の四」 → 国家公務員共済組合法 -/
theorem fail_407CO0000000116_37b6e63e : resolve T_333AC0000000128 ⟨[87,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の年金の額の改定に関する政令 3条1項: 「第十一条の七の九第一項」 → 国家公務員共済組合法施行令 -/
theorem fail_407CO0000000116_3fb94c13 : resolve T_333CO0000000207 ⟨[11,7,9], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の年金の額の改定に関する政令 3条1項: 「同条第二項」 → 国家公務員共済組合法施行令 -/
theorem fail_407CO0000000116_3d7606ca : resolve T_333CO0000000207 ⟨[11,7,9], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の年金の額の改定に関する政令 3条2項: 「第九十三条の三」 → 国家公務員共済組合法 -/
theorem fail_407CO0000000116_5dbff88c : resolve T_333AC0000000128 ⟨[93,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法の年金の額の改定に関する政令 5条1項: 「第七十七条第二項第一号」 → 国家公務員共済組合法 -/
theorem fail_407CO0000000116_0ec27e1a : resolve T_333AC0000000128 ⟨[77], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法の年金の額の改定に関する政令 5条1項: 「第二号」 → 国家公務員共済組合法 -/
theorem fail_407CO0000000116_993b00d0 : resolve T_333AC0000000128 ⟨[77], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令: 6 distinct references resolve -/
theorem refs_ok_407CO0000000118 : checkGroupsT [(T_337AC0000000152, "151|1|;87|2|;90|2|;95||"), (T_407CO0000000118, "1||;5||")] = true := by native_decide
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「第八十四条第二項」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_8769f334 : resolve T_337AC0000000152 ⟨[84], some 2, none⟩ = .missingPara := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「第二十五条の十三第一項」 → 地方公務員等共済組合法施行令 -/
theorem fail_407CO0000000118_1ed8a2db : resolve T_337CO0000000352 ⟨[25,13], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 3条1項: 「同条第二項」 → 地方公務員等共済組合法施行令 -/
theorem fail_407CO0000000118_53fdb944 : resolve T_337CO0000000352 ⟨[25,13], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 3条2項: 「第九十九条の二第二項」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_892a09c4 : resolve T_337AC0000000152 ⟨[99,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 3条2項: 「第九十九条の八」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_89cd33e8 : resolve T_337AC0000000152 ⟨[99,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「第百六十一条第二項」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_2de6c644 : resolve T_337AC0000000152 ⟨[161], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 5条1項: 「第百六十二条第二項」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_15d208f4 : resolve T_337AC0000000152 ⟨[162], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 5条2項: 「同項第一号」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_1db433f8 : resolve T_337AC0000000152 ⟨[151], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 5条2項: 「同項第二号」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_b1b367f9 : resolve T_337AC0000000152 ⟨[151], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 平成七年度、平成十年度及び平成十一年度における地方公務員等共済組合法の年金の額の改定に関する政令 5条2項: 「同項第三号」 → 地方公務員等共済組合法 -/
theorem fail_407CO0000000118_6ceec5d2 : resolve T_337AC0000000152 ⟨[151], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に伴う建設工事紛争審査会による紛争処理に係る申請手数料の特例に関する政令: 2 distinct references resolve -/
theorem refs_ok_407CO0000000136 : checkGroupsT [(T_324AC0000000100, "25.11||1"), (T_331CO0000000273, "26||")] = true := by native_decide
/-- 私立学校教職員共済法の年金の額の改定に関する政令: 7 distinct references resolve -/
theorem refs_ok_407CO0000000149 : checkGroupsT [(T_328AC0000000245, "25||"), (T_328CO0000000425, "6||"), (T_333AC0000000128, "77|1|;81|2|;82|2|;85|2|;89|2|")] = true := by native_decide
/-- 私立学校教職員共済法の年金の額の改定に関する政令 2条1項: 「第八十七条の四」 → 国家公務員共済組合法 -/
theorem fail_407CO0000000149_37b6e63e : resolve T_333AC0000000128 ⟨[87,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 私立学校教職員共済法の年金の額の改定に関する政令 2条1項: 「第十一条の七の九第一項」 → 国家公務員共済組合法施行令 -/
theorem fail_407CO0000000149_3fb94c13 : resolve T_333CO0000000207 ⟨[11,7,9], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 私立学校教職員共済法の年金の額の改定に関する政令 2条1項: 「同条第二項」 → 国家公務員共済組合法施行令 -/
theorem fail_407CO0000000149_3d7606ca : resolve T_333CO0000000207 ⟨[11,7,9], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 私立学校教職員共済法の年金の額の改定に関する政令 2条2項: 「第九十三条の三」 → 国家公務員共済組合法 -/
theorem fail_407CO0000000149_5dbff88c : resolve T_333AC0000000128 ⟨[93,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 化学兵器の禁止及び特定物質の規制等に関する法律施行令: 16 distinct references resolve -/
theorem refs_ok_407CO0000000192 : checkGroupsT [(T_407AC0000000065, "17|1|;17|2|;2|1|;2|2|;2|3|;2|4|;2|5|;29|1|;29|2|;30|1|;34|1|"), (T_407CO0000000192, "3.2||;3.3||;3.4|1|3;4|1|1;4|1|2")] = true := by native_decide
/-- 平成七年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令: 29 distinct references resolve -/
theorem refs_ok_407CO0000000209 : checkGroupsT [(T_327AC0000000127, "24||;25|1|;8|2|"), (T_337AC0000000153, "3.3|4|"), (T_359AC0000000085, "1.2|1|"), (T_407CO0000000209, "2||;2|1|;2|2|;2|2|1;2|2|2;2|3|;2|4|;2|5|;2|6|;2|6|1;2|9|;3|1|;3|2|;3|3|1;3|3|2;3|3|3;3|5|;3|7|1;3|7|2;3|8|;4||;5||;5|1|;5|2|")] = true := by native_decide
/-- 平成七年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_407CO0000000209_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成七年度における私立学校教職員共済組合からの旧法の規定による年金等の額の改定に関する政令: 8 distinct references resolve -/
theorem refs_ok_407CO0000000219 : checkGroupsT [(T_344AC0000000094, "5|1|"), (T_402CO0000000205, "2|7|"), (T_406CO0000000232, "1|1|"), (T_407CO0000000219, "1|1|;1|2|1;1|2|2;2|1|2;3|1|")] = true := by native_decide
/-- 沖縄県における駐留軍用地跡地の有効かつ適切な利用の推進に関する特別措置法施行令: 13 distinct references resolve -/
theorem refs_ok_407CO0000000252 : checkGroupsT [(T_407AC1000000102, "10|1|;12|1|;14|2|6;15|1|;18|2|;18.3|1|;2||2;24||;27|1|;29|1|;29|2|"), (T_407CO0000000252, "2|2|;2|4|")] = true := by native_decide
/-- 電線共同溝の整備等に関する特別措置法施行令: 17 distinct references resolve -/
theorem refs_ok_407CO0000000256 : checkGroupsT [(T_327AC1000000180, "58||;62||;7|3|"), (T_345AC0000000082, "29||"), (T_359AC0000000086, "120|1|"), (T_407AC0000000039, "11|1|;12|1|;13|1|;19||;22|1|;22|2|;3|2|;7|1|;7|2|;8|3|"), (T_407CO0000000256, "11|1|;14||")] = true := by native_decide
/-- 地震防災対策特別措置法施行令: 8 distinct references resolve -/
theorem refs_ok_407CO0000000295 : checkGroupsT [(T_323AC0000000205, "7.2|1|"), (T_333AC0000000081, "12|1|"), (T_407AC1000000111, "3|1|7;4|1|;4|2|;4|3|"), (T_415AC0000000112, "2|1|"), (T_415AC0000000120, "11|1|")] = true := by native_decide
/-- 地震調査研究推進本部令: 2 distinct references resolve -/
theorem refs_ok_407CO0000000296 : checkGroupsT [(T_407AC1000000111, "8|4|"), (T_407CO0000000296, "3|1|")] = true := by native_decide
/-- サリン等による人身被害の防止に関する法律の規定による規制等に係る物質を定める政令: 1 distinct references resolve -/
theorem refs_ok_407CO0000000317 : checkGroupsT [(T_407AC0000000078, "2||")] = true := by native_decide
/-- 古物営業法施行令: 6 distinct references resolve -/
theorem refs_ok_407CO0000000326 : checkGroupsT [(T_324AC0000000108, "2|1|;2|2|3;24|1|;3||;6|1|;6|2|")] = true := by native_decide
/-- 平成七年六月二日から七月二十三日までの間の豪雨についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令: 1 distinct references resolve -/
theorem refs_ok_407CO0000000327 : checkGroupsT [(T_337AC0000000150, "2|1|")] = true := by native_decide
/-- 平成七年六月二日から七月二十三日までの間の豪雨についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 2条1項: 「第十五条第一項」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_407CO0000000327_71ef3740 : resolve T_337AC0000000150 ⟨[15], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 農産物検査法施行令: 45 distinct references resolve -/
theorem refs_ok_407CO0000000357 : checkGroupsT [(T_326AC1000000144, "10||;13|1|;16||;17|1|;17|2|;17|3|1;17|3|3;17|6|;17|7|;17|8|;17|9|;18|1|;18|3|;18|4|;19|2|;19|3|;2|2|;20||;20|3|;21|1|;21|2|;22||;23||;24|1|;24|2|;24|3|;24|4|;27|1|;27|2|;30|1|;30|2|;31|1|;31|2|;32|1|;33|1|;33|2|"), (T_407CO0000000357, "5|1|;5|1|1;5|1|11;5|1|12;5|1|13;5|1|15;5|1|16;5|1|7;5|1|9")] = true := by native_decide
/-- 農産物検査法施行令: 1 references resolve only under an alternative reading -/
theorem alt_ok_407CO0000000357 : checkGroupsT [(T_407CO0000000357, "5|1|12")] = true := by native_decide
/-- 地方公共団体の物品等又は特定役務の調達手続の特例を定める政令: 50 distinct references resolve -/
theorem refs_ok_407CO0000000372 : checkGroupsT [(T_322AC0000000067, "234|2|;252.19|1|;252.22|1|"), (T_322CO0000000016, "167.10|2|;167.11|3|;167.12|2|;167.12|3|;167.13||;167.2|1|;167.2|1|2;167.2|1|5;167.2|1|8;167.2|1|9;167.2|2|;167.2|3|;167.2|4|;167.4||;167.5|1|;167.5|2|;167.5.2||;167.6|1|;167.6|2|;167.9||"), (T_327CO0000000403, "21.13|1|;21.13|1|2;21.13|1|5;21.13|1|8;21.13|1|9;21.13|2|;21.13|3|;21.13|4|"), (T_345AC0000000048, "2|1|10.2"), (T_407CO0000000372, "10|1|;10|10|;10|11|;10|2|;10|9|;11|1|;2||4;4||;5|2|;6||;6||1;6||3;6||4;7|1|;7|2|;8||;9||"), (T_411AC1000000117, "2|2|")] = true := by native_decide
/-- 地方公共団体の物品等又は特定役務の調達手続の特例を定める政令 -条3項: 「第十条第一項第六号」 → 地方公共団体の物品等又は特定役務の調達手続の特例を定める政令 -/
theorem fail_407CO0000000372_ba3ba2df : resolve T_407CO0000000372 ⟨[10], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 細菌兵器（生物兵器）及び毒素兵器の開発、生産及び貯蔵の禁止並びに廃棄に関する条約等の実施に関する法律施行令: 2 distinct references resolve -/
theorem refs_ok_407CO0000000396 : checkGroupsT [(T_357AC0000000061, "3|2|;5|1|")] = true := by native_decide
/-- 地方自治法第二百五十二条の二十二第一項の中核市の指定に関する政令: 1 distinct references resolve -/
theorem refs_ok_407CO0000000408 : checkGroupsT [(T_322AC0000000067, "252.22|1|")] = true := by native_decide
/-- 中小企業退職金共済法の一部を改正する法律の一部の施行に伴う経過措置に関する政令: 8 distinct references resolve -/
theorem refs_ok_407CO0000000409 : checkGroupsT [(T_334AC0000000160, "10|2|3;10|3|;14||"), (T_407CO0000000409, "2||;3||;4||;5||;8||")] = true := by native_decide
/-- 中小企業退職金共済法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 6条1項: 「第二十一条の二第一項」 → 中小企業退職金共済法 -/
theorem fail_407CO0000000409_08f1fcfb : resolve T_334AC0000000160 ⟨[21,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業退職金共済法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 12条1項: 「第二十一条の四第一項」 → 中小企業退職金共済法 -/
theorem fail_407CO0000000409_1ce80430 : resolve T_334AC0000000160 ⟨[21,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業退職金共済法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 12条1項: 「同項第一号」 → 中小企業退職金共済法 -/
theorem fail_407CO0000000409_148f8c38 : resolve T_334AC0000000160 ⟨[21,4], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 中小企業退職金共済法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 12条1項: 「同条第三項第二号」 → 中小企業退職金共済法 -/
theorem fail_407CO0000000409_0724d4d6 : resolve T_334AC0000000160 ⟨[21,4], some 3, some [2]⟩ = .missingArticle := by decide +kernel
/-- 容器包装に係る分別収集及び再商品化の促進等に関する法律施行令: 24 distinct references resolve -/
theorem refs_ok_407CO0000000411 : checkGroupsT [(T_140AC0000000045, "204||;206||;208||;208.2||;222||;247||"), (T_324AC0000000270, "152|5|"), (T_345AC0000000137, "14.3.2||;14.6||;7.4||"), (T_358AC1000000043, "41|2|"), (T_405AC0000000088, "15||"), (T_407AC0000000112, "2|11|4;2|8|1;21|1|;23|1|;37|1|;37|2|;39||;40||;40|1|;7.4|1|;7.6||;7.7|3|")] = true := by native_decide
/-- 容器包装に係る分別収集及び再商品化の促進等に関する法律施行令 9条1項: 「第三十二条の三第七項」 → 容器包装に係る分別収集及び再商品化の促進等に関する法律施行令 -/
theorem fail_407CO0000000411_cbc8887d : resolve T_407CO0000000411 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 容器包装に係る分別収集及び再商品化の促進等に関する法律施行令 9条1項: 「第三十二条の十一第一項」 → 容器包装に係る分別収集及び再商品化の促進等に関する法律施行令 -/
theorem fail_407CO0000000411_0ef55d47 : resolve T_407CO0000000411 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- ゴラン高原国際平和協力隊の設置等に関する政令: 8 distinct references resolve -/
theorem refs_ok_407CO0000000421 : checkGroupsT [(T_404AC0000000079, "16|1|;3||3;4|2|3;9|5|"), (T_407CO0000000421, "2||1;2||2;2||3;2||4")] = true := by native_decide
/-- 保険業法施行令: 1032 distinct references resolve -/
theorem refs_ok_407CO0000000425 : checkGroupsT [(T_306AC0000000042, "35.2|1|"), (T_318AC0000000043, "12.2|1|"), (T_322AC0000000026, "1||;124||;134|1|"), (T_322AC0000000132, "10|1|10;10|1|3;92.6|1|"), (T_322AC0000000181, "1|1|"), (T_322IO0000000165, "100.3||1;100.3||2;77||1"), (T_323AC0000000025, "156.39|1|;2|14|;2|8|;2|9|;27.28|3|;34||;34.2|4|;37.3|1|;37.3|1|2;37.3|1|6;63|5|;63.9|4|;79.21||"), (T_323AC0000000193, "10|1|;2|1|4;2|2|;3|1|;3|2|;6||;7||"), (T_323AC0000000242, "11|1|4;118|1|;87|1|4;93|1|2;97|1|2"), (T_323AC1000000186, "33||"), (T_324AC0000000181, "69.2|1|;9.9|1|1"), (T_324AC0000000183, "6.5.12|1|"), (T_324AC0000000228, "6|1|6"), (T_325AC0000000073, "59|1|1;59|2|"), (T_325AC0000000132, "2||23"), (T_325AC0000000177, "8||"), (T_325AC0000000226, "314.2|1|5;314.2|7|;34|1|5;34|7|"), (T_325CO0000000071, "1.2|1|1;1.2|2|1"), (T_325CO0000000280, "23||6;28||9;51||10"), (T_325CO0000000350, "1.3||10"), (T_326AC0000000126, "4|2|;52|2|4"), (T_326AC1000000237, "5|1|1"), (T_326AC1000000238, "85.12|1|"), (T_327AC0000000187, "16.8|1|;2||"), (T_327AC1000000028, "112|7|"), (T_327AC1000000176, "41|1|;41|1|2"), (T_327CO0000000068, "24||"), (T_327CO0000000343, "2|1|2"), (T_328AC0100000227, "89.13|1|"), (T_328CO0000000141, "18||"), (T_329CO0000000150, "62.21|1|;62.7|1|"), (T_330AC0000000063, "2||3"), (T_330CO0000000316, "1||"), (T_332AC0000000026, "4.2|1|;4.2|2|;4.2|9|;4.3|1|;4.3|10|;4.3|2|"), (T_332AC0000000135, "2|1|7"), (T_333AC0000000106, "4|1|"), (T_333AC0000000128, "3|1|;3|2|"), (T_334AC0000000141, "128|5|;137.15|6|"), (T_336AC0000000147, "8||"), (T_336AC0000000148, "19|1|"), (T_336CO0000000341, "7||"), (T_337AC0000000152, "3|1|"), (T_338AC0000000125, "15||;71|3|;73|2|;73|3|;74|1|;75||;76||;78|3|;89||;89||1;89||4;90||"), (T_340AC0000000033, "161|1|14;174||8;225|1|4;225|1|5;76|5|1;76|6|4;77|2|1;9|1|18"), (T_340CO0000000096, "183|3|1;184|2|;209|1|;225.10||;225.3|1|3;280|1|3;298|6|1;298|6|2;30||1;320|2|;326|2|1;76|2|1"), (T_340CO0000000097, "145.3|1|3;145.9||;177|1|3;84||"), (S_340CO0000000097, "16|1|;17||;18||"), (T_340CO0000000321, "15.13||;1.9||2"), (T_341CO0000000164, "3||"), (T_342CO0000000108, "22||2"), (T_344CO0000000195, "1||3"), (T_346AC0000000092, "12||;6||;6|2|2;6|2|3;6|4|2;6|4|3;6.2||"), (T_350AC0000000095, "14|2|;42|2|;50|2|"), (T_351CO0000000011, "3|1|;3|1|3;3|2|;3|2|1;3|3|;3|3|1"), (T_352CO0000000199, "4||"), (T_353CO0000000025, "4||"), (T_356AC0000000059, "2|1|;2|2|;52.62|1|"), (T_358AC1000000032, "41.39|1|"), (T_363AC0000000091, "1|1|"), (T_401AC0000000091, "56||"), (T_405CO0000000019, "2||"), (T_405CO0000000031, "5||"), (T_407AC0000000105, "100.2.2|3|;100.2.2|4|;100.3||;105.2||;110|1|;110|2|;111|1|;111|3|;111|6|;112||;114||;114|1|;115|1|;115|2|;118||;118|1|;120||;120|3|;121|2|;121|3|;122||;123||;123|1|;124||;124||1;125||;127|1|8;128|1|;128|2|;129|1|;129|2|;133||;134||;135|1|;135|2|;136.2|1|;137|1|;139|1|;142||;144|1|;145|1|;149|2|;152|1|;152|2|;153|1|;153|3|;158||;159|1|;16|1|;16|2|;16|2|4;162|3|;164|1|;164|3|;165|1|;165|6|;165.12||;165.13|1|;165.14|3|;165.17|1|;165.17|2|;165.17|4|;165.20||;165.21|1|;165.22|3|;165.24|2|;165.24|5|;165.24|6|;165.24|7|;165.4|1|;165.5|1|;165.5|2|;165.6|1|;165.6|2|;165.7|1|;165.7|2|;165.7|4|;167|1|;17|1|;17|2|;17|4|;17|5|;17|6|;170|3|;171||;173.4|12|;173.4|2|;173.4|5|;173.4|7|;173.6|1|;174|1|;174|11|;174|12|;174|4|;174|8|;174|9|;175|2|;176||;178||;179|1|;179|2|;17.2|3|;17.2|4|;17.4||;17.6|1|;17.6|2|;180.14|9|;180.15||;180.17||;180.5|1|;180.5|4|;180.9|5|;181.2||;182|6|;183|2|;184||;185|1|;186|1|;187|1|;187|1|4;187|3|;187|3|2;187|5|;188|1|;188|2|;189||;190|1|;190|10|;190|2|;190|3|;190|4|;190|6|;190|8|;190|9|;192|5|;192|6|;193.2|2|;193.2|3|;194||;195||;196||;197||;198|1|;199||;2||;2|1|2;2|1|3;2|11|;2|17|;200|1|;200|2|;201|1|;201|2|;203||;204|1|;205||;206||;207||;209||9;21|1|;210|1|;212|4|;213||;215||;216||;217|3|;219|1|;219|4|;219|5|;220|1|5;222||;223|1|;223|10|;223|11|;223|2|;223|3|;223|4|;223|6|;223|9|;226|1|;226|2|;227|1|;227|2|;231||;232||;234||8;235|4|;236||;237||;237||2;24|1|;24|2|;240|1|;240|1|1;240|2|;240.2|4|;240.4|2|;241|1|;241|3|;242|2|;242|3|;242|4|;242|5|;244|1|;245||;245||1;246||;246.2||;247|1|;247|2|;247|4|;247|5|;247.5|1|;248|1|;248|2|;250|5|;254|4|;255|2|;255.2|3|;265.2|1|;265.3|2|;265.37|1|;265.37|2|;265.40||;265.42||;265.47||;265.9|2|;270.3.6|1|1;270.3.7||;270.3.9||;270.4|9|;270.5|4|;270.6|3|;270.6.8|1|;271|2|;271|3|;271.10|1|;271.10|1|3;271.10|2|;271.10|3|;271.12||;271.13|1|;271.14||;271.16|1|;271.17||;271.18|1|;271.18|1|3;271.18|2|;271.18|3|;271.20||;271.21.3|2|;271.21.3|3|;271.24|1|;271.27||;271.27|1|;271.28|1|;271.28|2|;271.29|1|;271.29|2|;271.3|1|;271.3|1|1;271.30|1|;271.30|4|;271.31|2|;271.31|3|;271.32|1|3;271.33|1|1;271.33|2|1;271.4|1|;271.4|2|;271.4|3|;271.4|4|;271.5|1|;271.5|2|;271.6||;271.7||;271.8||;271.9|1|;272|1|;272|2|;272.10|1|;272.11|2|;272.13|1|;272.13|2|;272.14|2|;272.16|1|;272.16|2|;272.16|3|;272.18||;272.19|1|;272.2|1|;272.20|2|;272.20|3|;272.20|4|;272.21|1|;272.21|1|6;272.22|1|;272.22|2|;272.23|1|;272.23|2|;272.24|1|;272.24|2|;272.25|1|;272.26|1|;272.26|2|;272.27||;272.29||;272.3|1|;272.3|2|;272.30|1|;272.30|2|;272.31|1|;272.31|1|3;272.31|2|;272.31|3|;272.31|4|;272.32|1|;272.34|1|;272.35|1|;272.35|1|3;272.35|2|;272.35|3|;272.35|4|;272.35|5|;272.36|1|;272.37|2|;272.38.2|2|;272.39|1|;272.39|2|;272.39|4|;272.4|1|;272.4|1|1;272.4|1|2;272.40|1|;272.40|2|;272.41||;272.42|1|;272.42|2|;272.43||;272.5|1|;272.5|10|;272.5|2|;272.5|3|;272.5|4|;272.5|5|;272.5|6|;272.5|8|;272.5|9|;272.6|1|;272.6|2|;272.7|1|;272.7|2|;273||;273|1|5;274||;274||2;274||6;275|1|1;275|1|4;276||;277|1|;278|1|;278|2|;279|1|;279|2|;279|4|;28|3|;280|1|;280|2|;281||;282|3|;286||;287|1|;288|1|;288|2|;288|3|;289|1|;289|2|;289|4|;290|1|;290|2|;291|1|;291|10|;291|11|;291|2|;291|3|;291|4|;291|5|;291|6|;291|8|;291|9|;292|1|;292|2|;294|5|;294.3|1|;294.4||;2.2|1|;2.2|1|2;2.2|1|6;3|1|;3|4|;3|4|2;3|5|;3|5|1;30||;300.2||;302||;304||;305|1|;305|2|;306||;307|1|;307|2|;308|1|;308|2|;308.17||;308.2|1|2;308.2|1|4;308.2|1|8;308.23|3|;308.6||;309|1|;309|1|6;309|2|;30.11|1|;30.11|2|;30.14||;30.3|1|;30.3|5|;30.7|3|;30.8|6|;311.3|1|;311.3|1|1;311.3|1|2;311.3|1|4;311.3|1|5;313|1|;33|3|;38|1|;38|2|;38|3|;39|1|;41|1|;41|2|;44.2|1|;44.2|3|;45|2|;45|3|;47|1|;47|2|;47|3|;49|1|;49|2|;5|1|;5|1|3;50|1|;53.11||;53.17||;53.20||;53.36||;53.37||;53.6|2|;54.10|6|;54.5||;54.6|1|;55.2|5|;57|1|;57|4|;57|5|;6|1|;60|1|;60.2|4|;61||;61.2|3|;61.5||;61.8|2|;61.9||;63.2||;67||;67.2||;70|2|;70|4|;70|5|;70|6|;70|7|;70|8|;71||;74|1|;74|3|;74|4|;74|6|;77|6|;78|1|;78|3|;80|1|;82|2|;82|3|;84|1|;84|3|;84.2|4|;88|2|;88|4|;88|5|;88|6|;88|7|;88|9|;90|3|;92||3;93|3|;96.10|1|;96.14|1|;96.14|2|;96.14|6|;96.15||;96.16|4|;96.4||;96.4.2||;96.5|3|;96.9|1|9;96.9|5|;96.9.4|3|;96.9.9||;97|2|;97.2|1|;97.2|2|;98|1|;98|1|15;98|1|2;98|3|;98|9|;99||;99|2|1;99|2|2;99|2|5;99|3|;99|6|;99|8|"), (T_407CO0000000425, "13.4|2|;13.4|4|;13.4|5|;13.5.2|1|;13.5.2|1|7;13.5.2|1|8;13.5.2|2|;13.5.2|2|7;13.5.2|2|8;13.5.2|3|;13.5.2|4|;13.5.2|5|;13.5.2|6|;13.5.5||;13.7||;13.7|1|7;13.7|1|8;13.8|2|;13.8|2|1;13.8|2|10;13.8|2|13;13.8|2|3;13.8|2|4;13.8|2|6;13.8|2|7;13.8|3|;13.8|3|1;13.8|3|2;14|1|1;14|1|2;14|1|3;19||1;19||3;1.3||;1.3||2;1.3||3;1.3|1|8;1.6||;1.6||5;1.6|1|1;1.6|1|4;1.6|1|5;1.6|1|6;20||;24||;26|2|;26|4|;26|5|;26|6|;27||;27|1|;27|3|;28||;28.2|3|;28.2|3|1;28.2|3|2;29|1|1;29|1|2;3||;33|1|;33|2|;33|4|;33|5|;33|6|;34|1|;34|3|;35||;36.4||4;36.4|1|1;36.4|1|2;37.2|1|1;37.3||3;37.3|1|1;37.4||;37.4.2|1|1;37.4.2|1|2;37.4.6||4;37.4.6||5;37.4.6|1|1;37.4.6|1|2;37.5.7|1|2;37.6|1|1;37.6|1|2;37.9|1|4;37.9|3|;37.9|3|1;37.9|3|2;38.10|1|1;38.10|1|2;38.10|1|3;38.15||;38.4||2;38.5||3;38.6||;38.6|2|;38.6|4|;38.6|5|;38.6|6|;38.7||;38.7|1|;38.7|3|;38.7|5|;38.8||;38.8|1|3;38.9||;39||2;43|2|;43|4|;43|5|;44||;44|1|;44.5||;44.5|2|;44.9||;45||1;45||5;45|1|5;45.2||;46||;47|1|;47|11|3;47|12|;47|13|;47|3|;47|4|;47|4|1;47|4|2;47|4|3;47|4|4;47|6|;48|1|;48|1|13;48|1|15;48|1|16;48|10|;48|12|;48|12|3;48|12|4;48|13|;48|14|;48|3|;48|3|17;48|3|18;48|3|20;48|3|22;48|7|;48|7|2;48|7|3;48|8|;48|9|;49|1|;49|1|1;49|1|7;49|2|;49|2|10;49|3|"), (T_412AC0000000101, "11|3|;11|6|;51|1|"), (T_412CO0000000484, "27||;29||"), (T_413AC0000000050, "91.18|7|;93||"), (T_413AC0000000075, "278|1|"), (T_413AC0000000093, "95.6|1|"), (T_414AC0000000156, "3||"), (T_416AC0000000154, "11|1|;11|2|;11|3|;11|4|;11|6|;22|1|;23|2|;24.2||;29|2|1;42|1|;42|2|;5|2|9;5|5|;85.2|1|"), (T_416CO0000000427, "10||"), (T_417AC0000000086, "10||;107|2|2;12|1|;13||;17|1|;207|8|;209|1|1;21||;212||;212|1|1;213|1|;213|1|1;213|1|3;213.2|1|;23.2||;299|3|;309|2|;310|3|;310|4|;310|6|;310|7|;310|8|;312|1|;33|1|;33|11|;336|4|;336|4|2;342.2|3|;345|5|;349|4|;351|3|;352||;364||;365||;366||;368||;369|1|;369|3|;369|5|;370||;371|4|;371|6|;372|1|;374|1|;383|1|;388||;425|1|;425|1|2;428|1|;463|2|;471||6;496|1|;500|2|;52|2|;52|2|2;521||;522|2|;536|3|;542|1|;549|2|;549|4|;55||;555|3|;557|1|;68|3|;697|1|;720|2|;721|4|;725|3|;727|1|;739|2|;74|3|;758||1;76|1|;777|3|;785|5|;785|8|;786|1|;787|5|;787|9|;788|1|;791|1|;791|1|1;791|4|;797|1|;797|2|;797|5|;797|8|;806|3|;808|3|;808|3|1;808|3|2;810|2|;811|1|;811|1|1;811|4|;822|3|;824|1|3;835|1|;836|1|;840|1|;840|2|;849|3|;849|8|;850|4|;851|1|;851|1|1;851|3|;854|1|;854|1|1;854|1|2;868|1|;870|1|;870|1|1;870|1|3;915|1|;925||;925||2;925||4;926||;928|1|;928|3|;929||;929||1;93|3|;933|1|;933|1|1;933|2|;933|2|7;933|3|;933|4|;934|2|;935|2|;936|2|;937|1|;937|1|1;937|1|2;937|3|;937|3|1;937|3|2;937|3|3;938|2|;940|1|;946|3|"), (T_418AC0000000077, "2|7|"), (T_419AC0000000022, "2|2|17;2|2|18"), (T_419AC0000000074, "60.35|1|"), (T_421AC0000000059, "99|1|"), (T_422CO0000000019, "16|2|1;8|2|1"), (T_423AC0000000017, "13||"), (T_423CO0000000221, "1||"), (T_428AC0000000076, "2||9"), (T_506AC0000000052, "55|1|")] = true := by native_decide
/-- 保険業法施行令: 4 references resolve only under an alternative reading -/
theorem alt_ok_407CO0000000425 : checkGroupsT [(T_407AC0000000105, "128||;129|3|;130|1|"), (T_419AC0000000022, "2|2|7")] = true := by native_decide
/-- 保険業法施行令 10条1項: 「第十二条の二第五項」 → 保険業法施行令 -/
theorem fail_407CO0000000425_9a5c444e : resolve T_407CO0000000425 ⟨[12,2], some 5, none⟩ = .missingPara := by decide +kernel
/-- 保険業法施行令 10条1項: 「第四十四条第二項第二号」 → 保険業法施行令 -/
theorem fail_407CO0000000425_38501e6a : resolve T_407CO0000000425 ⟨[44], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 保険業法施行令 30_3条1項: 「第十二条第一項第一号」 → 保険業法施行令 -/
theorem fail_407CO0000000425_dbc7ee85 : resolve T_407CO0000000425 ⟨[12], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 保険業法施行令 30_3条1項: 「第百二十九条第一項第二号」 → 保険業法施行令 -/
theorem fail_407CO0000000425_ebb1a059 : resolve T_407CO0000000425 ⟨[129], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 建築物の耐震改修の促進に関する法律施行令: 70 distinct references resolve -/
theorem refs_ok_407CO0000000429 : checkGroupsT [(T_210AC0000000076, "1|1|"), (T_322AC0000000067, "252.17.2|1|"), (T_323AC1000000186, "2|7|"), (T_325AC0000000132, "2||2"), (T_325AC0000000201, "18|22|;18|26|;51||;7|5|;7.2|5|;86.8|1|;87|2|;87|3|;97.2|1|;97.2|2|;97.3|1|;97.3|2|"), (T_325AC0000000218, "2|5|"), (T_325AC0000000303, "2|1|;2|2|"), (T_325CO0000000338, "137.12|1|;137.14||1;137.2||3;148|1|1;148|1|2;2|1|4"), (T_326AC0000000183, "3||1"), (T_329AC0000000051, "2|11|"), (T_331AC0000000080, "2||"), (T_332AC0000000177, "3|2|;3|4|"), (T_333AC0000000079, "2||3;2||4"), (T_333AC0000000084, "2|4|"), (T_334AC0000000136, "2|8|"), (T_336AC0000000223, "2||10"), (T_339AC0000000170, "2|1|16"), (T_342AC0000000149, "2|3|"), (T_346CO0000000300, "5|1|"), (T_347AC0000000088, "2|2|"), (T_359AC0000000086, "2||4"), (T_361AC0000000092, "2|1|"), (T_401AC0000000083, "2|2|"), (T_407AC0000000123, "2|3|"), (T_407CO0000000429, "1|2|2;3||;5||;5|1|;6|1|1;6|1|10;6|1|18;6|1|7;6|1|8;6|1|9;7|1|6;7|2|6;7|2|7;7|2|8;8|1|;8|1|1;8|1|16;8|1|18;8|1|19;8|1|7;8|1|8;8|1|9;8|2|;8|2|1;8|2|3"), (T_415AC0000000100, "11|3|2;11|3|4")] = true := by native_decide
/-- 国際機関等に派遣される防衛省の職員の処遇等に関する法律施行令: 25 distinct references resolve -/
theorem refs_ok_407CO0000000438 : checkGroupsT [(T_326AC0000000191, "8||"), (T_327AC0000000266, "27|1|;27|2|"), (T_329AC0000000164, "15|1|;16|1|;16|1|3"), (T_329AC0000000165, "25|5|;44.2|1|;44.5|1|;44.5|4|;44.7|1|;45|3|;45|4|"), (T_404AC0000000079, "27|1|"), (T_407AC0000000122, "2|1|;2|1|2;2|1|3;2|2|;2|2|7;6|2|"), (T_407CO0000000438, "2|3|1;5|1|;6|2|"), (T_411AC0000000224, "24|1|;7|1|")] = true := by native_decide
/-- 沖縄県における駐留軍用地跡地の有効かつ適切な利用の推進に関する特別措置法に基づく給付金及び特定給付金の支給に関する省令: 6 distinct references resolve -/
theorem refs_ok_407M50000002031 : checkGroupsT [(T_407AC1000000102, "10|1|;2||2;29|1|"), (T_407CO0000000252, "2|2|;2|3|"), (T_407M50000002031, "1||")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための地方公務員等共済組合法の特例に関する省令: 25 distinct references resolve -/
theorem refs_ok_407M50000008003 : checkGroupsT [(T_337AC0000000152, "3|1|;57|1|2;57|1|3;61|1|;61|2|"), (T_337M5000008A001, "107||;108|2|;110|2|;110.2|2|;93|2|;95||;96||;96|1|;98|2|;99||"), (T_407AC0000000016, "2|2|;25|1|;81|1|;86|1|"), (T_407M50000008003, "1|1|;1|2|;3|1|3;3|1|4;3|2|;4|1|")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための地方公務員等共済組合法の特例に関する省令 3条1項: 「第百五条第二項」 → 地方公務員等共済組合法施行規程 -/
theorem fail_407M50000008003_4715c1c1 : resolve T_337M5000008A001 ⟨[105], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための地方公務員等共済組合法の特例に関する省令 4条1項: 「第五十七条の三第一項第一号」 → 地方公務員等共済組合法 -/
theorem fail_407M50000008003_0414aadc : resolve T_337AC0000000152 ⟨[57,3], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための地方公務員等共済組合法の特例に関する省令 4条1項: 「第百条第二項」 → 地方公務員等共済組合法施行規程 -/
theorem fail_407M50000008003_eb08d9ee : resolve T_337M5000008A001 ⟨[100], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律第八十条第一項の徴収金等の範囲を定める省令: 10 distinct references resolve -/
theorem refs_ok_407M50000008004 : checkGroupsT [(T_323AC0000000109, "6||"), (T_325AC0000000226, "4|2|;4|3|;5|2|;5|3|;5|5|;5|6|1;701.31||1"), (T_407AC0000000016, "80|1|1;80|1|2")] = true := by native_decide
/-- 特定農山村地域における農林業等の活性化のための基盤整備の促進に関する法律第十六条の地方税の不均一課税に伴う措置が適用される場合等を定める省令: 8 distinct references resolve -/
theorem refs_ok_407M50000008012 : checkGroupsT [(T_325AC0000000211, "11||;14||"), (T_405AC0000000072, "16||;2|1|;2|3|1;7||"), (T_405M5000460A001, "1||1"), (T_407M50000008012, "2||")] = true := by native_decide
/-- 水源地域対策特別措置法第十三条の固定資産税の不均一課税に伴う措置が適用される場合等を定める省令: 13 distinct references resolve -/
theorem refs_ok_407M50000008013 : checkGroupsT [(T_323AC0000000122, "2|6|"), (T_323AC0000000138, "2||;3|2|"), (T_325AC0000000211, "11||;14||"), (T_340CO0000000096, "6||1;6||3"), (T_340CO0000000097, "13||1;13||3"), (T_348AC0000000118, "13||;2|1|;3||;3|1|")] = true := by native_decide
/-- 半島振興法第十七条の地方税の不均一課税に伴う措置が適用される場合等を定める省令: 20 distinct references resolve -/
theorem refs_ok_407M50000008016 : checkGroupsT [(T_325AC0000000226, "72.48|11|;72.48|12|;72.48|4|;72.48|6|;72.54|2|"), (T_332AC0000000026, "12|4|"), (T_332CO0000000043, "28.9|10|1"), (T_339AC0000000170, "2|1|2"), (T_360AC1000000063, "17||;17||1;17||2;17||4;17||5;2|1|;9.2|2|1;9.2|2|4;9.5|1|;9.7|1|"), (T_407M50000008016, "1||1;2|1|")] = true := by native_decide
/-- 半島振興法第十七条の地方税の不均一課税に伴う措置が適用される場合等を定める省令: 2 references resolve only under an alternative reading -/
theorem alt_ok_407M50000008016 : checkGroupsT [(T_332AC0000000026, "12|4|;45|3|")] = true := by native_decide
/-- 平成七年度における地方財政法第三十三条の二第二項の額の算定に関する省令 -条1項: 「第三十三条の二第二項」 → 地方財政法 -/
theorem fail_407M50000008023_7a8e3113 : resolve T_323AC0000000109 ⟨[33,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 大阪湾臨海地域開発整備法第十四条の地方税の不均一課税に伴う措置が適用される場合等を定める省令: 14 distinct references resolve -/
theorem refs_ok_407M50000008033 : checkGroupsT [(T_323AC0000000122, "2|1|;2|5|"), (T_325AC0000000211, "11||;14||"), (T_340CO0000000096, "6||1;6||2"), (T_340CO0000000097, "13||1;13||2"), (T_404AC1000000110, "14||;2|1|;2|2|;7||;7|1|"), (T_407M50000008033, "2|1|")] = true := by native_decide
/-- 外務省聴聞規則: 17 distinct references resolve -/
theorem refs_ok_407M50000020004 : checkGroupsT [(T_405AC0000000088, "15|1|;15|3|;17|1|;18|1|;19|1|;19|2|;20|3|;20|6|;21|1|;22|1|;22|2|;24|1|;24|3|;24|4|;25||"), (T_407M50000020004, "10|1|4;10|3|1")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための国家公務員等共済組合法の特例に関する省令: 32 distinct references resolve -/
theorem refs_ok_407M50000040004 : checkGroupsT [(T_333AC0000000128, "3|1|;55|1|2;55|1|3;56|1|;56|2|;56.2|1|;57|7|;59|1|;59|2|"), (T_333M50000040054, "102||;105|2|;125|1|;126.2|1|;89||;90||;91||;91|1|;93|2|;94||;95|2|"), (T_407AC0000000016, "11|1|;11|3|;2|2|;25|1|;6|1|;9||"), (T_407M50000040004, "1|1|;1|2|;3|1|3;3|1|4;3|2|;4|1|")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための国家公務員等共済組合法の特例に関する省令 3条1項: 「第百条第二項」 → 国家公務員共済組合法施行規則 -/
theorem fail_407M50000040004_5776b399 : resolve T_333M50000040054 ⟨[100], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための国家公務員等共済組合法の特例に関する省令 4条1項: 「第五十五条の三第一項第一号」 → 国家公務員共済組合法 -/
theorem fail_407M50000040004_4e8b653e : resolve T_333AC0000000128 ⟨[55,3], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則: 249 distinct references resolve -/
theorem refs_ok_407M50000040012 : checkGroupsT [(T_322AC0000000118, "23|1|1"), (T_329AC0000000119, "87|1|"), (T_332AC0000000026, "31.2||;31.2|2|;31.2|2|10;31.2|2|11;31.2|2|12;31.2|2|7;31.2|2|9;31.2|3|;33||;33|1|;33|5|;33.2||;33.4||;34||;34|4|;34.2||;34.2|4|;36.2|1|;37|1|;37|6|;41||;41|1|;41|17|;4.2|1|;4.2|4|;4.3|1|;4.3|4|;62.3|4|;62.3|4|10;62.3|4|11;62.3|4|12;62.3|4|7;62.3|4|9;62.3|5|;64||;64|4|;64.2||;64.2|1|;64.2|12|;64.2|4|1;65.2||;65.3||;65.3|4|;65.4||;65.4|4|;65.7|11|;65.7|5|;65.8|1|;65.8|4|1"), (T_332CO0000000043, "20.2|15|;20.2|16|;20.2|17|;26.3|4|;38.4|25|;38.4|26|;38.4|27|"), (T_332M50000040015, "13.3|1|;13.3|1|12;13.3|1|7;13.3|7|;14|5|;15|2|;15|2|3;17|1|;18.21|12|;21.19|1|;21.19|2|;21.19|7|;21.19|7|3;22.2|4|;22.3|3|;22.3|3|3;22.4|1|"), (T_340AC0000000034, "2||12.2"), (T_340M50000040012, "34|1|4"), (T_344AC0000000038, "51|1|;58|1|"), (T_403AC0000000069, "16||;2||7"), (T_407AC0000000011, "12|1|;12|2|;13|1|;13|1|1;13|1|2;13|2|;13|3|;13|3|1;13|3|2;13|5|;13.2|2|;14|1|;14|4|;14|5|;15|1|;15|2|;16|1|;17|1|;19|1|;19|1|1;19|1|2;19|2|;19|3|;19|3|1;19|3|2;19|5|;2|1|2;2|2|;2|3|;20|1|;20|10|;20|5|;20|7|;20|9|;21|1|;21|14|;21|15|;21|2|;21|3|;21|4|;21|4|1;21|4|2;21|4|3;21|5|;21|7|;21|8|;23|1|;23|4|;25|1|;25|2|;26.2|1|;26.4|1|;26.4|2|;26.4|4|;26.5|1|;26.5|10|;26.5|5|;26.5|7|;26.5|9|;26.6|1|;26.6|15|;26.6|16|;26.6|3|;26.6|4|;26.6|5|;26.6|5|1;26.6|5|2;26.6|5|3;26.6|6|;26.6|8|;26.6|9|;32|1|;32|2|;33|1|;33|2|;34|1|;34|2|;34|3|;35|1|;35|2|;36|1|;36|2|;36|3|;37|1|;38||;7|1|;7|2|;9|1|"), (T_407AC0000000014, "17|1|;8|3|"), (T_407CO0000000029, "14|1|;14|2|;14|3|;14|3|1;14|3|2;14|3|3;14.2|3|;15|1|;15|1|4;15|2|3;15|2|4;15|3|;18|10|;18|10|1;18|15|;18|16|;18|17|;18|3|;18|36|;18|37|;18|39|;18|7|;18|7|1;21|1|;21|2|;21|3|;21.2|1|;21.5|10|;21.5|10|1;21.5|15|;21.5|16|;21.5|17|;21.5|3|;21.5|35|;21.5|36|;21.5|39|;21.5|7|;21.5|7|1;22|2|1;22|2|2;29|1|;29|2|;29|2|2;29|2|4;29|3|1;29|3|2;9|1|;9|1|4;9|2|3;9|2|4;9|3|"), (T_407M50000040012, "10|1|3;10|4|3;10|5|5;10|8|1;10|8|3;13|2|1;13|2|2;13|3|3;13.4|1|3;13.4|4|3;13.4|5|5;13.4|8|1;13.4|8|3;2|1|3;2|2|3;20|1|;5|2|1;7|2|1;7|2|2;7.2|1|1;7.2|2|;7.2|4|;8|3|1;9|1|;9|2|;9|2|1;9|5|")] = true := by native_decide
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則: 1 references resolve only under an alternative reading -/
theorem alt_ok_407M50000040012 : checkGroupsT [(T_332AC0000000026, "10|2|3")] = true := by native_decide
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 7条2項: 「同条第七項第三号」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_5ac3e34a : resolve T_332M50000040015 ⟨[13,3], some 7, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 7条3項: 「第三十六条の六第一項」 → 租税特別措置法 -/
theorem fail_407M50000040012_c28a8455 : resolve T_332AC0000000026 ⟨[36,6], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 12条1項: 「第八十一条第五項」 → 法人税法 -/
theorem fail_407M50000040012_6bd02307 : resolve T_340AC0000000034 ⟨[81], some 5, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13条2項: 「第二十一条の十九第一項第七号」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_520fb9c0 : resolve T_332M50000040015 ⟨[21,19], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13条2項: 「第十二号」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_ac8dd914 : resolve T_332M50000040015 ⟨[21,19], some 1, some [12]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条1項: 「第六十八条の七十」 → 租税特別措置法 -/
theorem fail_407M50000040012_545fdb7a : resolve T_332AC0000000026 ⟨[68,70], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条1項: 「第六十八条の七十一」 → 租税特別措置法 -/
theorem fail_407M50000040012_4e6b8192 : resolve T_332AC0000000026 ⟨[68,71], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条1項: 「第六十八条の七十第三項」 → 租税特別措置法 -/
theorem fail_407M50000040012_41ea0f9a : resolve T_332AC0000000026 ⟨[68,70], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条1項: 「第六十八条の七十一第十三項」 → 租税特別措置法 -/
theorem fail_407M50000040012_858ff893 : resolve T_332AC0000000026 ⟨[68,71], some 13, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条1項: 「第二十二条の六十四第三項」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_4b3f95e6 : resolve T_332M50000040015 ⟨[22,64], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条3項: 「第二十二条の六十五第三項」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_8d32866d : resolve T_332M50000040015 ⟨[22,65], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条3項: 「同項第三号」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_99ae3cf8 : resolve T_332M50000040015 ⟨[22,65], some 3, some [3]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条4項: 「第六十八条の七十五」 → 租税特別措置法 -/
theorem fail_407M50000040012_4038adae : resolve T_332AC0000000026 ⟨[68,75], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条4項: 「同条第四項」 → 租税特別措置法 -/
theorem fail_407M50000040012_ddd1a1c5 : resolve T_332AC0000000026 ⟨[68,75], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条4項: 「第六十八条の七十四第四項」 → 租税特別措置法 -/
theorem fail_407M50000040012_96a4ab71 : resolve T_332AC0000000026 ⟨[68,74], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条5項: 「第六十八条の六十八第四項」 → 租税特別措置法 -/
theorem fail_407M50000040012_40aeb1ee : resolve T_332AC0000000026 ⟨[68,68], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_3条5項: 「第二十二条の六十二第一項」 → 租税特別措置法施行規則 -/
theorem fail_407M50000040012_3f48360f : resolve T_332M50000040015 ⟨[22,62], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_4条2項: 「第六十八条の七十八第五項」 → 租税特別措置法 -/
theorem fail_407M50000040012_3c3cc349 : resolve T_332AC0000000026 ⟨[68,78], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_4条2項: 「第三号」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 -/
theorem fail_407M50000040012_eac4fe6c : resolve T_407M50000040012 ⟨[13,4], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_4条3項: 「第二十六条の五第十五項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407M50000040012_c2317d67 : resolve T_407AC0000000011 ⟨[26,5], some 15, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13_4条3項: 「第六十八条の七十八第十一項」 → 租税特別措置法 -/
theorem fail_407M50000040012_8f643466 : resolve T_332AC0000000026 ⟨[68,78], some 11, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 19条1項: 「第二十六条第二項」 → 災害救助法 -/
theorem fail_407M50000040012_d4204372 : resolve T_322AC0000000118 ⟨[26], some 2, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 19条1項: 「第二十三条の二第二項」 → 災害救助法 -/
theorem fail_407M50000040012_a8733920 : resolve T_322AC0000000118 ⟨[23,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 特別葬祭給付金国庫債券の発行交付等に関する省令: 7 distinct references resolve -/
theorem refs_ok_407M50000040041 : checkGroupsT [(T_406AC0000000117, "33|1|;34|2|"), (T_407CO0000000026, "19|1|"), (T_407M50000040041, "11||;9|1|;9|2|"), (T_407M50000100033, "73||")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための私立学校教職員共済組合法の特例に関する省令: 8 distinct references resolve -/
theorem refs_ok_407M50000080002 : checkGroupsT [(T_328M50000080028, "3|2|;4.2||;4.3||;5||"), (T_407AC0000000016, "15||;2|2|"), (T_407M50000080002, "1|1|;1|2|")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令: 98 distinct references resolve -/
theorem refs_ok_407M50000100007 : checkGroupsT [(T_211AC0000000070, "20||;55||"), (T_215M10000008036, "23.3|2|;4||;45||;5||;50||;53||;80||;81|1|;82||;82|1|"), (T_314AC0000000073, "10||"), (T_315M10000100005, "103||;18||"), (T_325AC0000000218, "2|3|"), (T_329AC0000000115, "6|1|3"), (T_329M50000100037, "19|1|;25|1|;29||;29.2||"), (T_407AC0000000016, "24|1|;24|2|;25|1|;30|1|;34|1|;34|1|2;34|2|;35||;36|1|;41|1|;43|1|;43|1|2;43|2|;44|1|;44|2|;44|7|;53|1|;53|2|;54|1|;54|1|2;54|2|"), (T_407CO0000000042, "5|1|;5|2|;5|3|;5|4|"), (T_407M50000100007, "1||;1|1|;11||;11|1|;11|1|1;11|1|2;12||;12|1|;13|1|;14||;14|11|;14|2|;15||;16||;19||;2||;2|1|;2|2|;20||;20|1|7;21|1|;22|3|;22|4|;23||;23|3|;26||;27||;28||;29||;3||;3|1|;4||;4|1|;4|1|3;4|1|4;4|2|;4|3|;4|3|1;4|3|2;4|3|3;4|3|4;4|4|;4|7|;4|8|;5||;5|1|;5|2|;5|3|;6||;6|1|;7||;8||")] = true := by native_decide
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 4条5項: 「第五十九条ノ二第七項」 → 健康保険法 -/
theorem fail_407M50000100007_63b36d03 : resolve T_211AC0000000070 ⟨[59,2], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 4条5項: 「第五十九条ノ二ノ二第三項」 → 健康保険法 -/
theorem fail_407M50000100007_07a8f1fd : resolve T_211AC0000000070 ⟨[59,2,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 4条6項: 「第二十三条第二項」 → 健康保険法施行規則 -/
theorem fail_407M50000100007_80d2d180 : resolve T_215M10000008036 ⟨[23], some 2, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 4条6項: 「第七項」 → 健康保険法施行規則 -/
theorem fail_407M50000100007_d21b0999 : resolve T_215M10000008036 ⟨[23], some 7, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 4条6項: 「第四項」 → 健康保険法施行規則 -/
theorem fail_407M50000100007_43b4a09e : resolve T_215M10000008036 ⟨[23,3], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 4条6項: 「第二十三条第四項」 → 健康保険法施行規則 -/
theorem fail_407M50000100007_70dd77a1 : resolve T_215M10000008036 ⟨[23], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 5条3項: 「第四十七条ノ五」 → 健康保険法施行規則 -/
theorem fail_407M50000100007_0258b2a6 : resolve T_215M10000008036 ⟨[47,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 10条1項: 「第八条ノ二」 → 健康保険法施行規則 -/
theorem fail_407M50000100007_3e811cf0 : resolve T_215M10000008036 ⟨[8,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 11条2項: 「第四条ノ二第一項第五号」 → 船員保険法 -/
theorem fail_407M50000100007_546ca04b : resolve T_314AC0000000073 ⟨[4,2], some 1, some [5]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条3項: 「第十九条ノ三」 → 船員保険法 -/
theorem fail_407M50000100007_1154a875 : resolve T_314AC0000000073 ⟨[19,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条9項: 「第二十八条第四項」 → 船員保険法 -/
theorem fail_407M50000100007_71f860ea : resolve T_314AC0000000073 ⟨[28], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条9項: 「第二十九条第八項」 → 船員保険法 -/
theorem fail_407M50000100007_19a57ab5 : resolve T_314AC0000000073 ⟨[29], some 8, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条9項: 「第九項」 → 船員保険法 -/
theorem fail_407M50000100007_a317f7e8 : resolve T_314AC0000000073 ⟨[29], some 9, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条9項: 「第二十九条ノ四第十二項」 → 船員保険法 -/
theorem fail_407M50000100007_a60a299c : resolve T_314AC0000000073 ⟨[29,4], some 12, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条9項: 「第三十一条ノ五」 → 船員保険法 -/
theorem fail_407M50000100007_9804af0e : resolve T_314AC0000000073 ⟨[31,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条10項: 「第十七条ノ七第二項」 → 船員保険法施行規則 -/
theorem fail_407M50000100007_f96297ee : resolve T_315M10000100005 ⟨[17,7], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 14条10項: 「第五項」 → 船員保険法施行規則 -/
theorem fail_407M50000100007_208fef34 : resolve T_315M10000100005 ⟨[17,7], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 21条1項: 「第四十八条ノ二第一項」 → 船員保険法施行規則 -/
theorem fail_407M50000100007_4d473c98 : resolve T_315M10000100005 ⟨[48,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 22条1項: 「第三十三条ノ三第一項」 → 船員保険法 -/
theorem fail_407M50000100007_7a4eb94f : resolve T_314AC0000000073 ⟨[33,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 22条1項: 「第三十三条ノ四第一項」 → 船員保険法 -/
theorem fail_407M50000100007_9109daa9 : resolve T_314AC0000000073 ⟨[33,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 23条1項: 「第二十七条ノ二」 → 船員保険法 -/
theorem fail_407M50000100007_0d2df82e : resolve T_314AC0000000073 ⟨[27,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 23条1項: 「第三十三条ノ八ノ二」 → 船員保険法 -/
theorem fail_407M50000100007_6f686804 : resolve T_314AC0000000073 ⟨[33,8,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 23条2項: 「第四十八条ノ七ノ二」 → 船員保険法施行規則 -/
theorem fail_407M50000100007_ce0f9b03 : resolve T_315M10000100005 ⟨[48,7,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 25条1項: 「第三十三条ノ十四」 → 船員保険法 -/
theorem fail_407M50000100007_4dcc4814 : resolve T_314AC0000000073 ⟨[33,14], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 26条1項: 「第三十三条ノ十六ノ二第一項」 → 船員保険法 -/
theorem fail_407M50000100007_ca066ae4 : resolve T_314AC0000000073 ⟨[33,16,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための厚生省関係の特例に関する省令 26条1項: 「第三十三条ノ十六ノ三第一項」 → 船員保険法 -/
theorem fail_407M50000100007_40b9f5b0 : resolve T_314AC0000000073 ⟨[33,16,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 原子爆弾被爆者に対する援護に関する法律施行規則: 140 distinct references resolve -/
theorem refs_ok_407M50000100033 : checkGroupsT [(T_211AC0000000070, "88|1|;95||"), (T_323AC0000000205, "24||;28||;29||"), (T_335AC0000000145, "72|4|;75|1|;75.2|1|"), (T_342AC0000000081, "30.10||;30.15|1|;30.6|1|"), (T_406AC0000000117, "1||;11|1|;11|2|;12|1|;16|1|;17||;17|3|;18|1|;18|3|;19|1|;2|1|;2|2|;21||;24|1|;24|2|;25|1|;25|2|;26|1|;26|2|;27|1|;27|2|;28|1|;28|2|;28|3|;28|3|1;28|3|2;31||;33|1|;33|3|;51.3|1|;7||;8||"), (T_407CO0000000026, "11|1|;11|2|;12||;15||;18|2|1;18|2|2;1.2|1|;2||;24|1|;3|1|;3|2|;4||;5|1|;5|2|;8|1|;8|2|"), (T_407M50000100033, "12|1|;12|1|1;12|1|4;14|1|;14|1|1;14|1|2;14|1|4;14|1|8;14|2|;16||;17||;17||1;22|1|;22|2|;29|1|;29|2|;29|3|;31||;32||;32|1|;32|2|;32|4|;33|2|;34||;35||;35|1|;35|2|;35|3|;35|4|;35.2||;35.3||;35.3|1|;35.3|2|;37|1|;37|2|;38||;39||;4||;40||;41||;41.2||;42||;43||;46||;50||;52|1|;52|2|;52|3|;54||;56|1|;56|2|;56|4|;58|1|;58|2|;59|1|;60|1|;61|2|;63||;63|1|;65|1|;65|1|1;65|2|;66||;67|1|;69||;7|1|;7|2|;7|4|;71||;71|1|;71|3|;79||;7.2|1|;9|3|7;9|3|8"), (T_409AC0000000123, "115.9|1|;41|1|;53|1|;77|1|;8|4|;8.2|3|")] = true := by native_decide
/-- 消除予定添加物名簿に関する内閣府令: 1 distinct references resolve -/
theorem refs_ok_407M50000100050 : checkGroupsT [(T_407M50000100050, "2|1|")] = true := by native_decide
/-- 医師法、歯科医師法、保健師助産師看護師法及び薬剤師法意見の聴取等手続規則: 49 distinct references resolve -/
theorem refs_ok_407M50000100060 : checkGroupsT [(T_323AC0000000201, "7|10|;7|11|;7|12|;7|14|;7|4|;7.2|1|;7.2|5|"), (T_323AC0000000202, "7|10|;7|11|;7|12|;7|14|;7|4|;7.2|1|;7.2|5|"), (T_323AC0000000203, "15|10|;15|11|;15|13|;15|3|;15|9|;15.2|1|;15.2|7|"), (T_335AC0000000146, "8|11|;8|12|;8|13|;8|15|;8|5|;8.2|1|;8.2|5|"), (T_407M50000100060, "6||;6|1|3;6|1|4;6|1|5"), (T_412M50002100002, "10||;11||;12|1|4;12|1|6;13||;13|1|;3||;4||;4|1|;4|3|;5|1|;6||;6|1|;6|3|;7|1|;7|2|;8|1|")] = true := by native_decide
/-- 容器包装廃棄物の分別収集に関する省令: 5 distinct references resolve -/
theorem refs_ok_407M50000100061 : checkGroupsT [(T_407AC0000000112, "2|5|;2|6|;8||;8|1|;9|1|")] = true := by native_decide
/-- 牛及び豚のうち純粋種の繁殖用のもの並びに無税を適用する馬の証明書の発給に関する省令: 5 distinct references resolve -/
theorem refs_ok_407M50000200013 : checkGroupsT [(T_325AC0000000209, "32.9|3|"), (T_326AC1000000166, "44||"), (T_329CO0000000155, "63|1|"), (T_407M50000200013, "1||;2|1|")] = true := by native_decide
/-- 牛及び豚のうち純粋種の繁殖用のもの並びに無税を適用する馬の証明書の発給に関する省令: 1 references resolve only under an alternative reading -/
theorem alt_ok_407M50000200013 : checkGroupsT [(T_329CO0000000155, "64|1|")] = true := by native_decide

end JpLaw