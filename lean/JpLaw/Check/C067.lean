import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D009
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D015
import JpLaw.Data.D016
import JpLaw.Data.D018
import JpLaw.Data.D022
import JpLaw.Data.D028
import JpLaw.Data.D032
import JpLaw.Data.D033
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 政党助成法施行規則 -条3項: 「第二十六条第三項」 → 政党助成法施行規則 -/
theorem fail_406M50000008045_19dda8de : resolve T_406M50000008045 ⟨[26], some 3, none⟩ = .missingPara := by decide +kernel
/-- 政党助成法施行規則 -条4項: 「第二十七条第三項」 → 政党助成法施行規則 -/
theorem fail_406M50000008045_7c330769 : resolve T_406M50000008045 ⟨[27], some 3, none⟩ = .missingPara := by decide +kernel
/-- 平成六年度における地方財政法第三十三条の二第二項の額の算定に関する省令 -条1項: 「第三十三条の二第二項」 → 地方財政法 -/
theorem fail_406M50000008048_7a8e3113 : resolve T_323AC0000000109 ⟨[33,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 信用金庫及び信用金庫連合会の優先出資に関する内閣府令 11条1項: 「第七十七条第二号」 → 信用金庫法施行規則 -/
theorem fail_406M50000040016_66a72a02 : resolve T_357M50000040015 ⟨[77], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 信用金庫及び信用金庫連合会の優先出資に関する内閣府令 11条1項: 「第三号」 → 信用金庫法施行規則 -/
theorem fail_406M50000040016_da814281 : resolve T_357M50000040015 ⟨[77], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 農水産業協同組合の優先出資に関する命令 4条1項: 「第三十一条第二号」 → 協同組織金融機関の優先出資に関する法律 -/
theorem fail_406M50000240001_164abfb3 : resolve T_405AC0000000044 ⟨[31], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 航空法の一部を改正する法律の一部の施行に伴う経過措置を定める省令 2条2項: 「第六項」 → 航空法施行規則 -/
theorem fail_406M50000800050_d622d0d6 : resolve T_327M50000800056 ⟨[42], some 6, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 2条2項: 「第二条第十八号の四」 → 法人税法 -/
theorem fail_407AC0000000011_5d6c40cb : resolve T_340AC0000000034 ⟨[2], none, some [18,4]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「第二百九十三条ノ二」 → 商法 -/
theorem fail_407AC0000000011_e124af54 : resolve T_132AC0000000048 ⟨[293,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「第二百九十三条ノ三」 → 商法 -/
theorem fail_407AC0000000011_b4290d0d : resolve T_132AC0000000048 ⟨[293,3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13_2条1項: 「第三十六条の六第一項第四号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_9d015b6c : resolve T_332AC0000000026 ⟨[36,6], some 1, some [4]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13_2条1項: 「第三十六条の六」 → 租税特別措置法 -/
theorem fail_407AC0000000011_847baaa6 : resolve T_332AC0000000026 ⟨[36,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 16条3項: 「第四十一条の三の二第一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_c2366534 : resolve T_332AC0000000026 ⟨[41,3,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 16条3項: 「第四項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_d964a1bb : resolve T_332AC0000000026 ⟨[41,3,2], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 17条5項: 「第六十八条の四十一」 → 租税特別措置法 -/
theorem fail_407AC0000000011_ce067acb : resolve T_332AC0000000026 ⟨[68,41], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 20条13項: 「第二号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_f6f00bc5 : resolve T_332AC0000000026 ⟨[65,7], some 15, some [2]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 20条13項: 「同項第三号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_d022301d : resolve T_332AC0000000026 ⟨[65,7], some 15, some [3]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 20条13項: 「同項第四号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_9fca59a8 : resolve T_332AC0000000026 ⟨[65,7], some 15, some [4]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 21条10項: 「第六十一条の十二第一項」 → 法人税法 -/
theorem fail_407AC0000000011_fb33aa7c : resolve T_340AC0000000034 ⟨[61,12], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 23条1項: 「第八十一条第四項」 → 法人税法 -/
theorem fail_407AC0000000011_ff31ff1d : resolve T_340AC0000000034 ⟨[81], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 23条1項: 「第四十二条の七第六項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_99dc9f6d : resolve T_332AC0000000026 ⟨[42,7], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 23条1項: 「第六十三条の二第一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_8ffbe781 : resolve T_332AC0000000026 ⟨[63,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 23条4項: 「第八十一条第五項」 → 法人税法 -/
theorem fail_407AC0000000011_6bd02307 : resolve T_340AC0000000034 ⟨[81], some 5, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 23条4項: 「同条第六項」 → 法人税法 -/
theorem fail_407AC0000000011_ddc8045d : resolve T_340AC0000000034 ⟨[81], some 6, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 23条4項: 「同条第七項」 → 法人税法 -/
theorem fail_407AC0000000011_4acd0497 : resolve T_340AC0000000034 ⟨[81], some 7, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 24条1項: 「第六十八条の二第四項第三号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_389104dc : resolve T_332AC0000000026 ⟨[68,2], some 4, some [3]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 24条3項: 「第六十八条の二第四項第四号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_54b1e4e4 : resolve T_332AC0000000026 ⟨[68,2], some 4, some [4]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26条1項: 「第百二条」 → 法人税法 -/
theorem fail_407AC0000000011_7e2f2b7d : resolve T_340AC0000000034 ⟨[102], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条1項: 「第八十一条の三第一項」 → 法人税法 -/
theorem fail_407AC0000000011_809e30d2 : resolve T_340AC0000000034 ⟨[81,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条1項: 「第六十八条の四十」 → 租税特別措置法 -/
theorem fail_407AC0000000011_eaa6492f : resolve T_332AC0000000026 ⟨[68,40], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条1項: 「同条第一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_f943407c : resolve T_332AC0000000026 ⟨[68,40], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条1項: 「第四項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_e10cd107 : resolve T_332AC0000000026 ⟨[68,40], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条3項: 「同条第二項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_df1595e1 : resolve T_332AC0000000026 ⟨[68,40], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条3項: 「同条第五項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_0c76a731 : resolve T_332AC0000000026 ⟨[68,40], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条4項: 「第八十一条の二十第一項」 → 法人税法 -/
theorem fail_407AC0000000011_581f15b6 : resolve T_340AC0000000034 ⟨[81,20], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条5項: 「第六十八条の四十一第一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_58cdcd12 : resolve T_332AC0000000026 ⟨[68,41], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_2条6項: 「第六十八条の四十二第一項第二号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_8788dd3e : resolve T_332AC0000000026 ⟨[68,42], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_3条1項: 「第六十八条の九第七項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_51aa0dfc : resolve T_332AC0000000026 ⟨[68,9], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条1項: 「第六十八条の七十」 → 租税特別措置法 -/
theorem fail_407AC0000000011_545fdb7a : resolve T_332AC0000000026 ⟨[68,70], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条1項: 「第六十八条の七十一」 → 租税特別措置法 -/
theorem fail_407AC0000000011_4e6b8192 : resolve T_332AC0000000026 ⟨[68,71], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条1項: 「第六十八条の七十三」 → 租税特別措置法 -/
theorem fail_407AC0000000011_7d39d159 : resolve T_332AC0000000026 ⟨[68,73], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条2項: 「第六十八条の七十五」 → 租税特別措置法 -/
theorem fail_407AC0000000011_4038adae : resolve T_332AC0000000026 ⟨[68,75], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条3項: 「第六十八条の七十二第一項」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407AC0000000011_8489ed77 : resolve T_407AC0000000011 ⟨[68,72], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条3項: 「第二項第一号」 → 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_407AC0000000011_17e12c76 : resolve T_407AC0000000011 ⟨[68,72], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_4条4項: 「第六十八条の六十八」 → 租税特別措置法 -/
theorem fail_407AC0000000011_19889203 : resolve T_332AC0000000026 ⟨[68,68], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条1項: 「第八十一条の二十第一項第一号」 → 法人税法 -/
theorem fail_407AC0000000011_05f6ce09 : resolve T_340AC0000000034 ⟨[81,20], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条5項: 「第六十八条の七十八第五項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_3c3cc349 : resolve T_332AC0000000026 ⟨[68,78], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条5項: 「第六項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_3100e2dc : resolve T_332AC0000000026 ⟨[68,78], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条6項: 「第六十八条の七十八第七項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_d88ca729 : resolve T_332AC0000000026 ⟨[68,78], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条6項: 「第八項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_d51045f6 : resolve T_332AC0000000026 ⟨[68,78], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条11項: 「第六十八条の七十八第十三項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_bb6b5b4f : resolve T_332AC0000000026 ⟨[68,78], some 13, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条12項: 「第六十八条の七十八第一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_0b7a4e9b : resolve T_332AC0000000026 ⟨[68,78], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条12項: 「第八十一条の十八第一項」 → 法人税法 -/
theorem fail_407AC0000000011_8c0b6176 : resolve T_340AC0000000034 ⟨[81,18], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条13項: 「第六十八条の七十八第十五項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_8128b06f : resolve T_332AC0000000026 ⟨[68,78], some 15, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条13項: 「第二号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_462ecae7 : resolve T_332AC0000000026 ⟨[68,78], some 15, some [2]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条13項: 「同項第三号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_e35f30df : resolve T_332AC0000000026 ⟨[68,78], some 15, some [3]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_5条13項: 「同項第四号」 → 租税特別措置法 -/
theorem fail_407AC0000000011_24a768f6 : resolve T_332AC0000000026 ⟨[68,78], some 15, some [4]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_6条16項: 「同条第十一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_8f643466 : resolve T_332AC0000000026 ⟨[68,78], some 11, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 26_6条18項: 「第六十八条の七十九第一項」 → 租税特別措置法 -/
theorem fail_407AC0000000011_c3df4c2a : resolve T_332AC0000000026 ⟨[68,79], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 29条2項: 「第九百五十八条の三第一項」 → 民法 -/
theorem fail_407AC0000000011_822f124d : resolve T_129AC0000000089 ⟨[958,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する法律 44条1項: 「第百条第四号」 → 関税法 -/
theorem fail_407AC0000000011_e3b57e32 : resolve T_329AC0000000061 ⟨[100], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 14条1項: 「第八十二条の二」 → 学校教育法 -/
theorem fail_407AC0000000016_8440a3c4 : resolve T_322AC0000000026 ⟨[82,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 23条1項: 「第十九条第二項」 → 知的障害者福祉法 -/
theorem fail_407AC0000000016_5949a747 : resolve T_335AC0000000037 ⟨[19], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 23条2項: 「第二十七条第四項」 → 身体障害者福祉法 -/
theorem fail_407AC0000000016_17f7c206 : resolve T_324AC1000000283 ⟨[27], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 23条3項: 「第十九条」 → 知的障害者福祉法 -/
theorem fail_407AC0000000016_580d8daa : resolve T_335AC0000000037 ⟨[19], none, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 25条1項: 「第四十三条第三項第一号」 → 健康保険法 -/
theorem fail_407AC0000000016_f756023f : resolve T_211AC0000000070 ⟨[43], some 3, some [1]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 25条1項: 「第四十三条ノ八第一項」 → 健康保険法 -/
theorem fail_407AC0000000016_f06c186b : resolve T_211AC0000000070 ⟨[43,8], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 25条2項: 「第四十三条ノ八」 → 健康保険法 -/
theorem fail_407AC0000000016_6373052e : resolve T_211AC0000000070 ⟨[43,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 25条3項: 「第四十三条ノ十六第二項」 → 健康保険法 -/
theorem fail_407AC0000000016_9268519c : resolve T_211AC0000000070 ⟨[43,16], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 25条3項: 「第四十三条第三項第二号」 → 健康保険法 -/
theorem fail_407AC0000000016_bdf61fd0 : resolve T_211AC0000000070 ⟨[43], some 3, some [2]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 25条4項: 「第四十三条ノ八第二項」 → 健康保険法 -/
theorem fail_407AC0000000016_fb5fde97 : resolve T_211AC0000000070 ⟨[43,8], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 27条1項: 「第四十四条第二項第一号」 → 健康保険法 -/
theorem fail_407AC0000000016_8a38fcbc : resolve T_211AC0000000070 ⟨[44], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 27条1項: 「第四十三条ノ十七第二項」 → 健康保険法 -/
theorem fail_407AC0000000016_06762c21 : resolve T_211AC0000000070 ⟨[43,17], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 28条1項: 「第四十四条ノ二」 → 健康保険法 -/
theorem fail_407AC0000000016_9d77ce08 : resolve T_211AC0000000070 ⟨[44,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 28条1項: 「第四十四条ノ三第一項」 → 健康保険法 -/
theorem fail_407AC0000000016_121a4cd1 : resolve T_211AC0000000070 ⟨[44,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 28条2項: 「第四十三条ノ九第二項」 → 健康保険法 -/
theorem fail_407AC0000000016_efdf7351 : resolve T_211AC0000000070 ⟨[43,9], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 29条1項: 「第四十四条ノ四第一項」 → 健康保険法 -/
theorem fail_407AC0000000016_d68ac739 : resolve T_211AC0000000070 ⟨[44,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 29条1項: 「第四十四条ノ四第四項」 → 健康保険法 -/
theorem fail_407AC0000000016_8e0a4bb1 : resolve T_211AC0000000070 ⟨[44,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 30条1項: 「第五十九条ノ二第七項」 → 健康保険法 -/
theorem fail_407AC0000000016_63b36d03 : resolve T_211AC0000000070 ⟨[59,2], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 30条1項: 「第五十九条ノ二ノ二第三項」 → 健康保険法 -/
theorem fail_407AC0000000016_07a8f1fd : resolve T_211AC0000000070 ⟨[59,2,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 30条1項: 「第五十九条ノ二第一項」 → 健康保険法 -/
theorem fail_407AC0000000016_e976da68 : resolve T_211AC0000000070 ⟨[59,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 30条1項: 「第四十四条第一項第二号」 → 健康保険法 -/
theorem fail_407AC0000000016_89a33f83 : resolve T_211AC0000000070 ⟨[44], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 30条1項: 「第四十四条第一項第一号」 → 健康保険法 -/
theorem fail_407AC0000000016_57b92e16 : resolve T_211AC0000000070 ⟨[44], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 30条1項: 「第四十三条第一項第五号」 → 健康保険法 -/
theorem fail_407AC0000000016_f0a07a89 : resolve T_211AC0000000070 ⟨[43], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 31条1項: 「第五十九条ノ二ノ二第一項」 → 健康保険法 -/
theorem fail_407AC0000000016_4fd87adb : resolve T_211AC0000000070 ⟨[59,2,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 31条1項: 「第五十九条ノ二ノ二第二項」 → 健康保険法 -/
theorem fail_407AC0000000016_fc910937 : resolve T_211AC0000000070 ⟨[59,2,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 32条1項: 「第六十九条の三十一」 → 健康保険法 -/
theorem fail_407AC0000000016_0a2bdb88 : resolve T_211AC0000000070 ⟨[69,31], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 33条1項: 「第六十九条の二十六第一項」 → 健康保険法 -/
theorem fail_407AC0000000016_8d34ba4e : resolve T_211AC0000000070 ⟨[69,26], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 33条1項: 「同条第二項」 → 健康保険法 -/
theorem fail_407AC0000000016_65da13bc : resolve T_211AC0000000070 ⟨[69,26], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 35条2項: 「第四条第三項」 → 船員保険法 -/
theorem fail_407AC0000000016_5711c889 : resolve T_314AC0000000073 ⟨[4], some 3, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 35条2項: 「第四項」 → 船員保険法 -/
theorem fail_407AC0000000016_2e05c89c : resolve T_314AC0000000073 ⟨[4], some 4, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 36条1項: 「第二十八条ノ三第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_28b396d3 : resolve T_314AC0000000073 ⟨[28,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 36条3項: 「第二十八条ノ六第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_7d9c317b : resolve T_314AC0000000073 ⟨[28,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 36条3項: 「第二十八条第五項第二号」 → 船員保険法 -/
theorem fail_407AC0000000016_ac452439 : resolve T_314AC0000000073 ⟨[28], some 5, some [2]⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 36条4項: 「第二十八条ノ三第三項」 → 船員保険法 -/
theorem fail_407AC0000000016_48f495fd : resolve T_314AC0000000073 ⟨[28,3], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 37条1項: 「第二十八条第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_a3410e78 : resolve T_314AC0000000073 ⟨[28], some 2, none⟩ = .missingPara := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 37条1項: 「第二十八条ノ三第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_c23a1db1 : resolve T_314AC0000000073 ⟨[28,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 37条1項: 「第二十八条ノ七第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_e41fd8f9 : resolve T_314AC0000000073 ⟨[28,7], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 39条1項: 「第二十九条ノ二」 → 船員保険法 -/
theorem fail_407AC0000000016_4e175e41 : resolve T_314AC0000000073 ⟨[29,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 39条1項: 「第二十九条ノ三第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_8e49e808 : resolve T_314AC0000000073 ⟨[29,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 39条2項: 「第二十八条ノ四第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_6668a4de : resolve T_314AC0000000073 ⟨[28,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 40条1項: 「第二十九条ノ四第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_f911f5b1 : resolve T_314AC0000000073 ⟨[29,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 40条1項: 「第二十九条ノ四第四項」 → 船員保険法 -/
theorem fail_407AC0000000016_2f14420a : resolve T_314AC0000000073 ⟨[29,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条1項: 「第三十一条ノ五」 → 船員保険法 -/
theorem fail_407AC0000000016_9804af0e : resolve T_314AC0000000073 ⟨[31,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条1項: 「第三十一条ノ二第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_1230c7d4 : resolve T_314AC0000000073 ⟨[31,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条1項: 「第三十一条ノ五第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_89fc54fd : resolve T_314AC0000000073 ⟨[31,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条1項: 「第三十一条ノ二第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_850eda33 : resolve T_314AC0000000073 ⟨[31,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条1項: 「第二十八条第一項第一号」 → 船員保険法 -/
theorem fail_407AC0000000016_ff3b857b : resolve T_314AC0000000073 ⟨[28], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条1項: 「第五号」 → 船員保険法 -/
theorem fail_407AC0000000016_0aeef6b7 : resolve T_314AC0000000073 ⟨[28], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 41条3項: 「第三十一条ノ二第六項」 → 船員保険法 -/
theorem fail_407AC0000000016_5b54814d : resolve T_314AC0000000073 ⟨[31,2], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 42条1項: 「第三十一条ノ三第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_6862032a : resolve T_314AC0000000073 ⟨[31,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 42条1項: 「第三十一条ノ三第二項」 → 船員保険法 -/
theorem fail_407AC0000000016_27381829 : resolve T_314AC0000000073 ⟨[31,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 43条1項: 「第十九条ノ三」 → 船員保険法 -/
theorem fail_407AC0000000016_1154a875 : resolve T_314AC0000000073 ⟨[19,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条1項: 「第三十三条ノ十六ノ二第一項」 → 船員保険法 -/
theorem fail_407AC0000000016_ca066ae4 : resolve T_314AC0000000073 ⟨[33,16,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条4項: 「第三十三条ノ四」 → 船員保険法 -/
theorem fail_407AC0000000016_bc58aa6a : resolve T_314AC0000000073 ⟨[33,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条4項: 「第三十三条ノ八ノ二」 → 船員保険法 -/
theorem fail_407AC0000000016_6f686804 : resolve T_314AC0000000073 ⟨[33,8,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条4項: 「第三十三条ノ九」 → 船員保険法 -/
theorem fail_407AC0000000016_4f83e653 : resolve T_314AC0000000073 ⟨[33,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条4項: 「第三十三条ノ十一」 → 船員保険法 -/
theorem fail_407AC0000000016_9ce9117c : resolve T_314AC0000000073 ⟨[33,11], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条4項: 「第三十三条ノ十四」 → 船員保険法 -/
theorem fail_407AC0000000016_4dcc4814 : resolve T_314AC0000000073 ⟨[33,14], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条5項: 「第三十三条ノ十二第一項第一号」 → 船員保険法 -/
theorem fail_407AC0000000016_504f3c8c : resolve T_314AC0000000073 ⟨[33,12], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 44条8項: 「第九条ノ四」 → 船員保険法 -/
theorem fail_407AC0000000016_8738a744 : resolve T_314AC0000000073 ⟨[9,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 54条3項: 「第百三十八条第一項」 → 厚生年金保険法 -/
theorem fail_407AC0000000016_29c94efc : resolve T_329AC0000000115 ⟨[138], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 54条3項: 「第百四十条第一項」 → 厚生年金保険法 -/
theorem fail_407AC0000000016_639ba074 : resolve T_329AC0000000115 ⟨[140], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 55条1項: 「附則第六条第二項」 → 児童手当法 -/
theorem fail_407AC0000000016_ab17c3de : resolve S_346AC0000000073 ⟨[6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 57条1項: 「第七十二条第一項」 → 卸売市場法 -/
theorem fail_407AC0000000016_31a50a10 : resolve T_346AC0000000035 ⟨[72], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 70条2項: 「第十五条第一項」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_407AC0000000016_71ef3740 : resolve T_337AC0000000150 ⟨[15], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 70条2項: 「同条第二項」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_407AC0000000016_1b867a1e : resolve T_337AC0000000150 ⟨[15], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 阪神・淡路大震災に対処するための特別の財政援助及び助成に関する法律 70条2項: 「同条第一項第二号」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_407AC0000000016_feabc397 : resolve T_337AC0000000150 ⟨[15], some 1, some [2]⟩ = .deletedArticle := by decide +kernel

end JpLaw