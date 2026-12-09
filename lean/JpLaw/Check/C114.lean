import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D005
import JpLaw.Data.D006
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D016
import JpLaw.Data.D018
import JpLaw.Data.D022
import JpLaw.Data.D035
import JpLaw.Data.D048
import JpLaw.Data.D050
import JpLaw.Data.D057
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「同条第四項」 → 所得税法 -/
theorem fail_423AC0000000029_bd270c64 : resolve T_340AC0000000033 ⟨[78], some 4, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 10_3条1項: 「第十条の二の二」 → 租税特別措置法 -/
theorem fail_423AC0000000029_7020e57c : resolve T_332AC0000000026 ⟨[10,2,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 12条2項: 「第一号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_6b584614 : resolve T_423AC0000000029 ⟨[12], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 12条2項: 「第二号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_bcb66cc6 : resolve T_423AC0000000029 ⟨[12], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 12条2項: 「第四号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_962d685b : resolve T_423AC0000000029 ⟨[12], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 12条2項: 「第五号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_f78dfc3f : resolve T_423AC0000000029 ⟨[12], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13条2項: 「第四十一条の三の二第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000029_c2366534 : resolve T_332AC0000000026 ⟨[41,3,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13条2項: 「第五項」 → 租税特別措置法 -/
theorem fail_423AC0000000029_f800880d : resolve T_332AC0000000026 ⟨[41,3,2], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13条2項: 「同条第二十項」 → 租税特別措置法 -/
theorem fail_423AC0000000029_40a269a2 : resolve T_332AC0000000026 ⟨[41,3,2], some 20, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13条3項: 「第四十一条の三の二」 → 租税特別措置法 -/
theorem fail_423AC0000000029_2c46f042 : resolve T_332AC0000000026 ⟨[41,3,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 13条4項: 「同条第八項」 → 租税特別措置法 -/
theorem fail_423AC0000000029_87197dca : resolve T_332AC0000000026 ⟨[41,3,2], some 8, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 17_2条14項: 「第四十二条の五」 → 租税特別措置法 -/
theorem fail_423AC0000000029_d34e1f25 : resolve T_332AC0000000026 ⟨[42,5], none, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 34条2項: 「第九百五十八条の三第一項」 → 民法 -/
theorem fail_423AC0000000029_822f124d : resolve T_129AC0000000089 ⟨[958,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 38_3条1項: 「第五項第二号」 → 租税特別措置法 -/
theorem fail_423AC0000000029_be9529ae : resolve T_332AC0000000026 ⟨[70,7], some 5, some [2]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 7条1項: 「同項第三十三号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_3a0f5909 : resolve T_423AC0000000029 ⟨[2], some 3, some [33]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 7条1項: 「同項第二十九号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_11c17143 : resolve T_423AC0000000029 ⟨[2], some 3, some [29]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「第二十七条」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_fffc354f : resolve T_423AC0000000029 ⟨[27], none, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「同項第三十一号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_5eccb8f0 : resolve T_423AC0000000029 ⟨[2], some 3, some [31]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「同項第三十二号」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_7a257ff7 : resolve T_423AC0000000029 ⟨[2], some 3, some [32]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 8条1項: 「第二十七条第一項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000029_6728b433 : resolve T_423AC0000000029 ⟨[27], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災により甚大な被害を受けた市街地における建築制限の特例に関する法律 1条7項: 「第五十二条第二項」 → 環境影響評価法 -/
theorem fail_423AC0000000034_8a91d318 : resolve T_409AC0000000081 ⟨[52], some 2, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律 10条1項: 「第百四十三条」 → 地方税法 -/
theorem fail_423AC0000000040_bf2b4edb : resolve T_325AC0000000226 ⟨[143], none, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律 95条3項: 「第百三十八条第一項」 → 厚生年金保険法 -/
theorem fail_423AC0000000040_29c94efc : resolve T_329AC0000000115 ⟨[138], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律 95条3項: 「第百四十条第一項」 → 厚生年金保険法 -/
theorem fail_423AC0000000040_639ba074 : resolve T_329AC0000000115 ⟨[140], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律 106条1項: 「第七十二条第一項」 → 卸売市場法 -/
theorem fail_423AC0000000040_31a50a10 : resolve T_346AC0000000035 ⟨[72], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律 134条1項: 「第百二十九条」 → 東日本大震災に対処するための特別の財政援助及び助成に関する法律 -/
theorem fail_423AC0000000040_be993218 : resolve T_423AC0000000040 ⟨[129], none, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災に伴う海区漁業調整委員会及び農業委員会の委員の選挙の臨時特例に関する法律 2条1項: 「第二十三条第一項」 → 公職選挙法 -/
theorem fail_423AC0000000044_7d109817 : resolve T_325AC1000000100 ⟨[23], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災に伴う海区漁業調整委員会及び農業委員会の委員の選挙の臨時特例に関する法律 5条2項: 「第十条第五項」 → 農業委員会等に関する法律 -/
theorem fail_423AC0000000044_239666c3 : resolve T_326AC0000000088 ⟨[10], some 5, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災に伴う海区漁業調整委員会及び農業委員会の委員の選挙の臨時特例に関する法律 5条2項: 「第六項」 → 農業委員会等に関する法律 -/
theorem fail_423AC0000000044_fdb08bb0 : resolve T_326AC0000000088 ⟨[10], some 6, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災に伴う地上デジタル放送に係る電波法の特例に関する法律 1条1項: 「第百三条の二第四項第十号の二」 → 電波法 -/
theorem fail_423AC0000000068_e81f1aed : resolve T_325AC0000000131 ⟨[103,2], some 4, some [10,2]⟩ = .missingItem := by decide +kernel
/-- 総合特別区域法 2条4項: 「第四十三条」 → 総合特別区域法 -/
theorem fail_423AC0000000081_a6be7844 : resolve T_423AC0000000081 ⟨[43], none, none⟩ = .deletedArticle := by decide +kernel
/-- 再生可能エネルギー電気の利用の促進に関する特別措置法 39条2項: 「第三項」 → 再生可能エネルギー電気の利用の促進に関する特別措置法 -/
theorem fail_423AC0000000108_c319c507 : resolve T_423AC0000000108 ⟨[2,5], some 3, none⟩ = .missingPara := by decide +kernel
/-- 再生可能エネルギー電気の利用の促進に関する特別措置法 39条2項: 「第四項」 → 再生可能エネルギー電気の利用の促進に関する特別措置法 -/
theorem fail_423AC0000000108_73a986f3 : resolve T_423AC0000000108 ⟨[2,5], some 4, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 40条1項: 「第二条第十八号の四」 → 法人税法 -/
theorem fail_423AC0000000117_5d6c40cb : resolve T_340AC0000000034 ⟨[2], none, some [18,4]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 41条2項: 「第四条の六第一項」 → 法人税法 -/
theorem fail_423AC0000000117_c69ff733 : resolve T_340AC0000000034 ⟨[4,6], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 41条3項: 「第四条の六第二項」 → 法人税法 -/
theorem fail_423AC0000000117_7fd0eeda : resolve T_340AC0000000034 ⟨[4,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 41条3項: 「第四条の七」 → 法人税法 -/
theorem fail_423AC0000000117_611dccea : resolve T_340AC0000000034 ⟨[4,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 41条3項: 「第四条の八」 → 法人税法 -/
theorem fail_423AC0000000117_13bec062 : resolve T_340AC0000000034 ⟨[4,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 45条2項: 「第三号」 → 法人税法 -/
theorem fail_423AC0000000117_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 45条2項: 「同条第四号」 → 法人税法 -/
theorem fail_423AC0000000117_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 45条2項: 「第四条の五第一項」 → 法人税法 -/
theorem fail_423AC0000000117_8b8bef50 : resolve T_340AC0000000034 ⟨[4,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 45条2項: 「第二項」 → 法人税法 -/
theorem fail_423AC0000000117_9abbb15a : resolve T_340AC0000000034 ⟨[4,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 50条2項: 「第八十一条の十五第一項」 → 法人税法 -/
theorem fail_423AC0000000117_860ff516 : resolve T_340AC0000000034 ⟨[81,15], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 50条2項: 「第六十八条の九十一第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_18b0589e : resolve T_332AC0000000026 ⟨[68,91], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 50条2項: 「第六十八条の九十三の三第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_d308f31c : resolve T_332AC0000000026 ⟨[68,93,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第八十一条の十八第一項」 → 法人税法 -/
theorem fail_423AC0000000117_8c0b6176 : resolve T_340AC0000000034 ⟨[81,18], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十第五項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_33a8a302 : resolve T_332AC0000000026 ⟨[68,10], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十一第十二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_aa702aa8 : resolve T_332AC0000000026 ⟨[68,11], some 12, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十三第四項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_bba32a10 : resolve T_332AC0000000026 ⟨[68,13], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十四第五項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_b8a80d53 : resolve T_332AC0000000026 ⟨[68,14], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五第五項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_dcb6dfa1 : resolve T_332AC0000000026 ⟨[68,15], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の四第五項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_b57ea7f3 : resolve T_332AC0000000026 ⟨[68,15,4], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二十五条の二第二項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_49c693bb : resolve T_423AC0000000029 ⟨[25,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_0b9509df : resolve T_423AC0000000029 ⟨[25,2], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二十五条の二の二第二項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_e24fb500 : resolve T_423AC0000000029 ⟨[25,2,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_ba11fc50 : resolve T_423AC0000000029 ⟨[25,2,2], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二十五条の二の三第二項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_bce89c73 : resolve T_423AC0000000029 ⟨[25,2,3], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_4f6cc941 : resolve T_423AC0000000029 ⟨[25,2,3], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二十五条の三第一項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_80419949 : resolve T_423AC0000000029 ⟨[25,3], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二十五条の三の二第一項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_665ffd63 : resolve T_423AC0000000029 ⟨[25,3,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二十五条の三の三第一項」 → 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律 -/
theorem fail_423AC0000000117_42c160f2 : resolve T_423AC0000000029 ⟨[25,3,3], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の九第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_2b3c1329 : resolve T_332AC0000000026 ⟨[68,9], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第四項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_94b1adf7 : resolve T_332AC0000000026 ⟨[68,9], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_2d77485b : resolve T_332AC0000000026 ⟨[68,10], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_2327230e : resolve T_332AC0000000026 ⟨[68,10], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十一第七項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_c554b0de : resolve T_332AC0000000026 ⟨[68,11], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第九項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_842f046b : resolve T_332AC0000000026 ⟨[68,11], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十三第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_2d105338 : resolve T_332AC0000000026 ⟨[68,13], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_b520577d : resolve T_332AC0000000026 ⟨[68,13], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十四第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_4f605885 : resolve T_332AC0000000026 ⟨[68,14], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_a3bd9663 : resolve T_332AC0000000026 ⟨[68,14], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_e4af9946 : resolve T_332AC0000000026 ⟨[68,15], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_b12ee6a6 : resolve T_332AC0000000026 ⟨[68,15], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の二第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_5daad8d9 : resolve T_332AC0000000026 ⟨[68,15,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の三第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_fd7f1907 : resolve T_332AC0000000026 ⟨[68,15,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_547ec49e : resolve T_332AC0000000026 ⟨[68,15,3], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の四第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_0afbc0b0 : resolve T_332AC0000000026 ⟨[68,15,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第三項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_454aa6a6 : resolve T_332AC0000000026 ⟨[68,15,4], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の五第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_73792161 : resolve T_332AC0000000026 ⟨[68,15,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の六第七項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_897b5845 : resolve T_332AC0000000026 ⟨[68,15,6], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第八項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_b6e1af47 : resolve T_332AC0000000026 ⟨[68,15,6], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条2項: 「第六十八条の十五の七第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_40df8817 : resolve T_332AC0000000026 ⟨[68,15,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条3項: 「第八十一条の十二第二項」 → 法人税法 -/
theorem fail_423AC0000000117_4d80ae8d : resolve T_340AC0000000034 ⟨[81,12], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条3項: 「第六十八条の八第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_6073c834 : resolve T_332AC0000000026 ⟨[68,8], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条3項: 「第六十八条の百八第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_2d075334 : resolve T_332AC0000000026 ⟨[68,108], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条3項: 「第六十八条の八第二項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_53489819 : resolve T_332AC0000000026 ⟨[68,8], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条3項: 「第八十一条の十二」 → 法人税法 -/
theorem fail_423AC0000000117_5b98c2b1 : resolve T_340AC0000000034 ⟨[81,12], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 52条3項: 「第六十八条の百第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_88fcf456 : resolve T_332AC0000000026 ⟨[68,100], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 53条4項: 「第八十一条の二十三」 → 法人税法 -/
theorem fail_423AC0000000117_3b13c6a0 : resolve T_340AC0000000034 ⟨[81,23], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 53条4項: 「第八十一条の二十四」 → 法人税法 -/
theorem fail_423AC0000000117_0aea052d : resolve T_340AC0000000034 ⟨[81,24], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 53条4項: 「第八十一条の二十二第一項」 → 法人税法 -/
theorem fail_423AC0000000117_c4da2da0 : resolve T_340AC0000000034 ⟨[81,22], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 53条4項: 「第八十一条の二十三第二項」 → 法人税法 -/
theorem fail_423AC0000000117_f9e2a7b4 : resolve T_340AC0000000034 ⟨[81,23], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 53条4項: 「第八十一条の二十四第三項」 → 法人税法 -/
theorem fail_423AC0000000117_63cdb1f6 : resolve T_340AC0000000034 ⟨[81,24], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 53条4項: 「第六項」 → 法人税法 -/
theorem fail_423AC0000000117_16822a62 : resolve T_340AC0000000034 ⟨[81,24], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 57条1項: 「第八十条の二」 → 法人税法 -/
theorem fail_423AC0000000117_1d4e601f : resolve T_340AC0000000034 ⟨[80,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 57条1項: 「第八十一条の二十二第一項第一号」 → 法人税法 -/
theorem fail_423AC0000000117_eed21f2c : resolve T_340AC0000000034 ⟨[81,22], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 57条1項: 「第五号」 → 法人税法 -/
theorem fail_423AC0000000117_e653b683 : resolve T_340AC0000000034 ⟨[81,22], some 1, some [5]⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 61条1項: 「第八十一条の二十八」 → 法人税法 -/
theorem fail_423AC0000000117_c4ce6400 : resolve T_340AC0000000034 ⟨[81,28], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 63条3項: 「第八項」 → 国税通則法 -/
theorem fail_423AC0000000117_ed84d215 : resolve T_337AC0000000066 ⟨[70], some 8, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 63条8項: 「第六十八条の八十八第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_0c054f4b : resolve T_332AC0000000026 ⟨[68,88], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 63条12項: 「第五十二条第一項」 → 租税特別措置法 -/
theorem fail_423AC0000000117_670a90dd : resolve T_332AC0000000026 ⟨[52], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 63条12項: 「同条第十号」 → 租税特別措置法 -/
theorem fail_423AC0000000117_586053ae : resolve T_332AC0000000026 ⟨[52], none, some [10]⟩ = .deletedArticle := by decide +kernel
/-- 株式会社東日本大震災事業者再生支援機構法 10条1項: 「同条第二項第二号」 → 会社法 -/
theorem fail_423AC0100000113_278ae2ff : resolve T_417AC0000000086 ⟨[38], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 運輸事業の振興の助成に関する法律 2条1項: 「第三十八条」 → 一般社団法人及び一般財団法人に関する法律及び公益社団法人及び公益財団法人の認定等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_423AC1000000101_fd27d3ac : resolve T_418AC0000000050 ⟨[38], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災についての激甚災害及びこれに対し適用すべき措置の指定に関する政令 5条1項: 「第二十六条」 → 激甚災害に対処するための特別の財政援助等に関する法律施行令 -/
theorem fail_423CO0000000018_7d3e01d8 : resolve T_337CO0000000403 ⟨[26], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw