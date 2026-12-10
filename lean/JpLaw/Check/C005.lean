import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D002
import JpLaw.Data.D047
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 児童福祉法 34_22条6項: 「第二十一条の五の十八第四項」 → 児童福祉法 -/
theorem fail_322AC0000000164_5c6bdaf5 : resolve T_322AC0000000164 ⟨[21,5,18], some 4, none⟩ = .missingPara := by decide +kernel
/-- 農業保険法 10条1項: 「第九十八条第一項第一号」 → 農業保険法 -/
theorem fail_322AC0000000185_ca66da92 : resolve T_322AC0000000185 ⟨[98], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 農業保険法 20条1項: 「第九十八条第一項第七号」 → 農業保険法 -/
theorem fail_322AC0000000185_68d53ced : resolve T_322AC0000000185 ⟨[98], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 農業保険法 98条1項: 「第二号」 → 農業保険法 -/
theorem fail_322AC0000000185_37bca250 : resolve T_322AC0000000185 ⟨[98], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 農業保険法 98条1項: 「第三号」 → 農業保険法 -/
theorem fail_322AC0000000185_431706ae : resolve T_322AC0000000185 ⟨[98], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 農業保険法 98条1項: 「第四号」 → 農業保険法 -/
theorem fail_322AC0000000185_e9062bd0 : resolve T_322AC0000000185 ⟨[98], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 農業保険法 98条1項: 「第五号」 → 農業保険法 -/
theorem fail_322AC0000000185_535adea5 : resolve T_322AC0000000185 ⟨[98], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 農業保険法 98条1項: 「第六号」 → 農業保険法 -/
theorem fail_322AC0000000185_f197430e : resolve T_322AC0000000185 ⟨[98], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- あん摩マツサージ指圧師、はり師、きゆう師等に関する法律 12_2条1項: 「第十九条第一項」 → あん摩マツサージ指圧師、はり師、きゆう師等に関する法律 -/
theorem fail_322AC0000000217_df69b65f : resolve T_322AC0000000217 ⟨[19], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第二百三十一号（国が施行する内国貿易設備に関する港湾工事に因り生ずる土地又は工作物の譲与又は貸付及び使用料の徴収に関する法律） 1344条1項: 「第七十一条」 → 昭和二十二年法律第二百三十一号（国が施行する内国貿易設備に関する港湾工事に因り生ずる土地又は工作物の譲与又は貸付及び使用料の徴収に関する法律） -/
theorem fail_322AC0000000231_dea136bf : resolve T_322AC0000000231 ⟨[71], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第二百三十一号（国が施行する内国貿易設備に関する港湾工事に因り生ずる土地又は工作物の譲与又は貸付及び使用料の徴収に関する法律） 1344条1項: 「第七十六条」 → 昭和二十二年法律第二百三十一号（国が施行する内国貿易設備に関する港湾工事に因り生ずる土地又は工作物の譲与又は貸付及び使用料の徴収に関する法律） -/
theorem fail_322AC0000000231_a94dba58 : resolve T_322AC0000000231 ⟨[76], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年法律第二百三十一号（国が施行する内国貿易設備に関する港湾工事に因り生ずる土地又は工作物の譲与又は貸付及び使用料の徴収に関する法律） 1344条1項: 「第千三百一条」 → 昭和二十二年法律第二百三十一号（国が施行する内国貿易設備に関する港湾工事に因り生ずる土地又は工作物の譲与又は貸付及び使用料の徴収に関する法律） -/
theorem fail_322AC0000000231_37ff7f44 : resolve T_322AC0000000231 ⟨[1301], none, none⟩ = .missingArticle := by decide +kernel
/-- 理容師法 19条2項: 「第六条第二項」 → 理容師法 -/
theorem fail_322AC0000000234_90a25db3 : resolve T_322AC0000000234 ⟨[6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 国会職員法 -条5項: 「第十五条の二第二項第三号」 → 国会職員法 -/
theorem fail_322AC1000000085_7bf9d276 : resolve T_322AC1000000085 ⟨[15,2], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_f5abf9be : resolve T_322AC0000000067 ⟨[5,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五条の十」 → 地方自治法 -/
theorem fail_322CO0000000016_cd645ea2 : resolve T_322AC0000000067 ⟨[5,10], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第十一条第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_93d64c32 : resolve T_322AC0000000067 ⟨[11], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第十一条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_c451431e : resolve T_322AC0000000067 ⟨[11,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_7740b608 : resolve T_322AC0000000067 ⟨[12], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二十条」 → 地方自治法 -/
theorem fail_322CO0000000016_a86ac257 : resolve T_322AC0000000067 ⟨[20], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三十五条」 → 地方自治法 -/
theorem fail_322CO0000000016_01ab0000 : resolve T_322AC0000000067 ⟨[35], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三十七条第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_26ea5973 : resolve T_322AC0000000067 ⟨[37], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_11c76b9d : resolve T_322AC0000000067 ⟨[37], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十一条の二第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_84d150b0 : resolve T_322AC0000000067 ⟨[41,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五項」 → 地方自治法 -/
theorem fail_322CO0000000016_a5221379 : resolve T_322AC0000000067 ⟨[41,2], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十六条第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_0f295e6e : resolve T_322AC0000000067 ⟨[46], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_e22f3ed2 : resolve T_322AC0000000067 ⟨[46], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百一条の十二第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_afcb4d4a : resolve T_322AC0000000067 ⟨[201,12], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十二条」 → 地方自治法 -/
theorem fail_322CO0000000016_3da450c6 : resolve T_322AC0000000067 ⟨[42], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十四条第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_6fe01d4f : resolve T_322AC0000000067 ⟨[44], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十六条の二第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_78aab236 : resolve T_322AC0000000067 ⟨[46,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六十八条第一項第二号」 → 地方自治法 -/
theorem fail_322CO0000000016_58cb29b0 : resolve T_322AC0000000067 ⟨[68], some 1, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五号」 → 地方自治法 -/
theorem fail_322CO0000000016_0ff86096 : resolve T_322AC0000000067 ⟨[68], some 1, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第八十六条の四」 → 地方自治法 -/
theorem fail_322CO0000000016_2b5b31e7 : resolve T_322AC0000000067 ⟨[86,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_127f03d1 : resolve T_322AC0000000067 ⟨[46,2], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十八条の二第五項」 → 地方自治法 -/
theorem fail_322CO0000000016_b97cb6e7 : resolve T_322AC0000000067 ⟨[48,2], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十九条第七項」 → 地方自治法 -/
theorem fail_322CO0000000016_24d6aa5f : resolve T_322AC0000000067 ⟨[49], some 7, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第九項」 → 地方自治法 -/
theorem fail_322CO0000000016_9c6d3879 : resolve T_322AC0000000067 ⟨[49], some 9, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四十九条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_9c234293 : resolve T_322AC0000000067 ⟨[49,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五十五条」 → 地方自治法 -/
theorem fail_322CO0000000016_3b7f3ec3 : resolve T_322AC0000000067 ⟨[55], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五十六条」 → 地方自治法 -/
theorem fail_322CO0000000016_d308657e : resolve T_322AC0000000067 ⟨[56], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六十一条第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_39f8a55d : resolve T_322AC0000000067 ⟨[61], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_3b090073 : resolve T_322AC0000000067 ⟨[61], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六十二条第二項第二号」 → 地方自治法 -/
theorem fail_322CO0000000016_a68860b4 : resolve T_322AC0000000067 ⟨[62], some 2, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四号」 → 地方自治法 -/
theorem fail_322CO0000000016_5b9e62ff : resolve T_322AC0000000067 ⟨[62], some 2, some [4]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_9975f937 : resolve T_322AC0000000067 ⟨[62], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五項」 → 地方自治法 -/
theorem fail_322CO0000000016_f35ad0f6 : resolve T_322AC0000000067 ⟨[62], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第八項」 → 地方自治法 -/
theorem fail_322CO0000000016_2e3315d6 : resolve T_322AC0000000067 ⟨[62], some 8, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第九項」 → 地方自治法 -/
theorem fail_322CO0000000016_16d4d947 : resolve T_322AC0000000067 ⟨[62], some 9, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三号」 → 地方自治法 -/
theorem fail_322CO0000000016_408f1fd5 : resolve T_322AC0000000067 ⟨[68], some 1, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六号」 → 地方自治法 -/
theorem fail_322CO0000000016_59d38538 : resolve T_322AC0000000067 ⟨[68], some 1, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_44a0202b : resolve T_322AC0000000067 ⟨[68], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_64e01cae : resolve T_322AC0000000067 ⟨[68], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六十八条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_209eedab : resolve T_322AC0000000067 ⟨[68,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六十八条の三」 → 地方自治法 -/
theorem fail_322CO0000000016_26721a60 : resolve T_322AC0000000067 ⟨[68,3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第七十七条第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_2c092fb0 : resolve T_322AC0000000067 ⟨[77], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第九十九条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_cadf8936 : resolve T_322AC0000000067 ⟨[99,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百三十条第一項第一号」 → 地方自治法 -/
theorem fail_322CO0000000016_630eb3ea : resolve T_322AC0000000067 ⟨[130], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三号」 → 地方自治法 -/
theorem fail_322CO0000000016_24cb9713 : resolve T_322AC0000000067 ⟨[130], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百三十一条第一項第一号」 → 地方自治法 -/
theorem fail_322CO0000000016_0265ec7e : resolve T_322AC0000000067 ⟨[131], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三号」 → 地方自治法 -/
theorem fail_322CO0000000016_0829941e : resolve T_322AC0000000067 ⟨[131], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_e3c6462f : resolve T_322AC0000000067 ⟨[131], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百三十六条の二第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_2ba80692 : resolve T_322AC0000000067 ⟨[136,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百四十七条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_2b0a2eb0 : resolve T_322AC0000000067 ⟨[147,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百四十八条第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_4cd290db : resolve T_322AC0000000067 ⟨[148], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_bcf9febb : resolve T_322AC0000000067 ⟨[148], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百四十八条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_093db0ce : resolve T_322AC0000000067 ⟨[148,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百五十一条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_5c56ce1c : resolve T_322AC0000000067 ⟨[151,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百五十一条の五」 → 地方自治法 -/
theorem fail_322CO0000000016_a5c8140a : resolve T_322AC0000000067 ⟨[151,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百六十四条の五」 → 地方自治法 -/
theorem fail_322CO0000000016_b0e9ec56 : resolve T_322AC0000000067 ⟨[164,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百六十四条の七」 → 地方自治法 -/
theorem fail_322CO0000000016_cd19177c : resolve T_322AC0000000067 ⟨[164,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百七十二条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_2126b28d : resolve T_322AC0000000067 ⟨[172,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五項」 → 地方自治法 -/
theorem fail_322CO0000000016_af25cfd3 : resolve T_322AC0000000067 ⟨[197,2], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第百九十九条の五」 → 地方自治法 -/
theorem fail_322CO0000000016_fbeb8403 : resolve T_322AC0000000067 ⟨[199,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百五条第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_a271a7a4 : resolve T_322AC0000000067 ⟨[205], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五項」 → 地方自治法 -/
theorem fail_322CO0000000016_4bf2b5f8 : resolve T_322AC0000000067 ⟨[205], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百九条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_6735f165 : resolve T_322AC0000000067 ⟨[209,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百二十一条第三項第三号」 → 地方自治法 -/
theorem fail_322CO0000000016_407840de : resolve T_322AC0000000067 ⟨[221], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第四号」 → 地方自治法 -/
theorem fail_322CO0000000016_08fce391 : resolve T_322AC0000000067 ⟨[221], some 3, some [4]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百二十三条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_7c97205a : resolve T_322AC0000000067 ⟨[223,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百二十四条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_8c19c132 : resolve T_322AC0000000067 ⟨[224,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百二十四条の三」 → 地方自治法 -/
theorem fail_322CO0000000016_8f0a130f : resolve T_322AC0000000067 ⟨[224,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百三十五条の二第二号」 → 地方自治法 -/
theorem fail_322CO0000000016_88cc6ef4 : resolve T_322AC0000000067 ⟨[235,2], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第三号」 → 地方自治法 -/
theorem fail_322CO0000000016_8765a526 : resolve T_322AC0000000067 ⟨[235,2], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百三十五条の四第二号」 → 地方自治法 -/
theorem fail_322CO0000000016_182185c8 : resolve T_322AC0000000067 ⟨[235,4], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百三十五条の六」 → 地方自治法 -/
theorem fail_322CO0000000016_542f45d7 : resolve T_322AC0000000067 ⟨[235,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百三十六条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_ec5d93ac : resolve T_322AC0000000067 ⟨[236,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百三十九条の二第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_5097b20a : resolve T_322AC0000000067 ⟨[239,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百四十三条第一項第二号」 → 地方自治法 -/
theorem fail_322CO0000000016_8edd5772 : resolve T_322AC0000000067 ⟨[243], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第九号」 → 地方自治法 -/
theorem fail_322CO0000000016_9e139444 : resolve T_322AC0000000067 ⟨[243], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_4e96f40f : resolve T_322AC0000000067 ⟨[243], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百四十四条第一項第二号」 → 地方自治法 -/
theorem fail_322CO0000000016_52d133fc : resolve T_322AC0000000067 ⟨[244], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第五号の二」 → 地方自治法 -/
theorem fail_322CO0000000016_f9c8eea1 : resolve T_322AC0000000067 ⟨[244], some 1, some [5,2]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第七号」 → 地方自治法 -/
theorem fail_322CO0000000016_8f654e21 : resolve T_322AC0000000067 ⟨[244], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第八号」 → 地方自治法 -/
theorem fail_322CO0000000016_221f8de2 : resolve T_322AC0000000067 ⟨[244], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百四十九条の二第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_f4334781 : resolve T_322AC0000000067 ⟨[249,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六項」 → 地方自治法 -/
theorem fail_322CO0000000016_b4ad3819 : resolve T_322AC0000000067 ⟨[249,2], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百四十九条の五」 → 地方自治法 -/
theorem fail_322CO0000000016_4795a228 : resolve T_322AC0000000067 ⟨[249,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百五十四条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_207dab3c : resolve T_322AC0000000067 ⟨[254,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百五十五条第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_326d0d03 : resolve T_322AC0000000067 ⟨[255], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第六項」 → 地方自治法 -/
theorem fail_322CO0000000016_df97cd0c : resolve T_322AC0000000067 ⟨[255], some 6, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 109条1項: 「第二百六十四条第一項第一号」 → 地方自治法 -/
theorem fail_322CO0000000016_0f38c47a : resolve T_322AC0000000067 ⟨[264], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第二十三条」 → 地方自治法 -/
theorem fail_322CO0000000016_c665b4a6 : resolve T_322AC0000000067 ⟨[23], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第四十四条第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_ba8a19c2 : resolve T_322AC0000000067 ⟨[44], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第四十五条第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_1833cd34 : resolve T_322AC0000000067 ⟨[45], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第四十八条第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_64bfa5bb : resolve T_322AC0000000067 ⟨[48], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第六十四条」 → 地方自治法 -/
theorem fail_322CO0000000016_af3b734b : resolve T_322AC0000000067 ⟨[64], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第八十一条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_108162ed : resolve T_322AC0000000067 ⟨[81,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_29条1項: 「第八十一条の三」 → 地方自治法 -/
theorem fail_322CO0000000016_f4b5b2e1 : resolve T_322AC0000000067 ⟨[81,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_34条1項: 「第四十八条第六項第三号」 → 地方自治法 -/
theorem fail_322CO0000000016_59d268a3 : resolve T_322AC0000000067 ⟨[48], some 6, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_37条1項: 「第五十三条の二第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_c97b9248 : resolve T_322AC0000000067 ⟨[53,2], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_37条1項: 「第五十八条第十七号」 → 地方自治法 -/
theorem fail_322CO0000000016_6bae10e1 : resolve T_322AC0000000067 ⟨[58], none, some [17]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_38条1項: 「第三十二条第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_d01861c4 : resolve T_322AC0000000067 ⟨[32], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第三条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_aa969264 : resolve T_322AC0000000067 ⟨[3,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第三条の三」 → 地方自治法 -/
theorem fail_322CO0000000016_250a3fef : resolve T_322AC0000000067 ⟨[3,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第四十一条第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_cde21208 : resolve T_322AC0000000067 ⟨[41], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第七十八条第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_713a4ff6 : resolve T_322AC0000000067 ⟨[78], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第百十条第七項」 → 地方自治法 -/
theorem fail_322CO0000000016_fe3394d0 : resolve T_322AC0000000067 ⟨[110], some 7, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第五十二条」 → 地方自治法 -/
theorem fail_322CO0000000016_3930f01f : resolve T_322AC0000000067 ⟨[52], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第五十五条第十二項」 → 地方自治法 -/
theorem fail_322CO0000000016_8e1c033b : resolve T_322AC0000000067 ⟨[55], some 12, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第五十五条第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_e08bed35 : resolve T_322AC0000000067 ⟨[55], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「同条第十三項」 → 地方自治法 -/
theorem fail_322CO0000000016_b97785d4 : resolve T_322AC0000000067 ⟨[55], some 13, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_39条1項: 「第百二十七条の二第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_5764f0d7 : resolve T_322AC0000000067 ⟨[127,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_49_4条1項: 「第十一条の二第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_375cc5d7 : resolve T_322AC0000000067 ⟨[11,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_49_4条1項: 「第十二条第五号」 → 地方自治法 -/
theorem fail_322CO0000000016_51cf1333 : resolve T_322AC0000000067 ⟨[12], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 174_49_4条1項: 「第十二条の三第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_d3e2a5be : resolve T_322AC0000000067 ⟨[12,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_49_4条1項: 「第三十九条」 → 地方自治法 -/
theorem fail_322CO0000000016_5ce16f43 : resolve T_322AC0000000067 ⟨[39], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_49_4条1項: 「第四十条」 → 地方自治法 -/
theorem fail_322CO0000000016_ca12e475 : resolve T_322AC0000000067 ⟨[40], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_49_4条1項: 「第四十一条」 → 地方自治法 -/
theorem fail_322CO0000000016_19504d0d : resolve T_322AC0000000067 ⟨[41], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_49_8条1項: 「第十四条第五号」 → 地方自治法 -/
theorem fail_322CO0000000016_92205668 : resolve T_322AC0000000067 ⟨[14], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 174_49_8条1項: 「第十五条の二第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_f6332282 : resolve T_322AC0000000067 ⟨[15,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 174_49_9条1項: 「第二十二条」 → 地方自治法 -/
theorem fail_322CO0000000016_59d2dc20 : resolve T_322AC0000000067 ⟨[22], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_49_9条1項: 「第三十一条の七第四項」 → 地方自治法 -/
theorem fail_322CO0000000016_8df5b703 : resolve T_322AC0000000067 ⟨[31,7], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_49_9条1項: 「第三十三条第五項」 → 地方自治法 -/
theorem fail_322CO0000000016_ef8c55bd : resolve T_322AC0000000067 ⟨[33], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 174_49_14条1項: 「同項第四号」 → 地方自治法 -/
theorem fail_322CO0000000016_2ff23fa4 : resolve T_322AC0000000067 ⟨[48], some 6, some [4]⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第三十八条第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_7c4c44eb : resolve T_322AC0000000067 ⟨[38], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第六十二条第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_567c61b7 : resolve T_322AC0000000067 ⟨[62], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第十項」 → 地方自治法 -/
theorem fail_322CO0000000016_2f1891dc : resolve T_322AC0000000067 ⟨[62], some 10, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第十一項」 → 地方自治法 -/
theorem fail_322CO0000000016_7f92064d : resolve T_322AC0000000067 ⟨[62], some 11, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第百三十七条の三」 → 地方自治法 -/
theorem fail_322CO0000000016_7e13f13c : resolve T_322AC0000000067 ⟨[137,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百四十一条第一号」 → 地方自治法 -/
theorem fail_322CO0000000016_1aea3d1b : resolve T_322AC0000000067 ⟨[241], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百四十九条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_749c102c : resolve T_322AC0000000067 ⟨[249,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百五十三条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_fadeb7b7 : resolve T_322AC0000000067 ⟨[253,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百六十四条第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_52352fcc : resolve T_322AC0000000067 ⟨[264], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第三項」 → 地方自治法 -/
theorem fail_322CO0000000016_2195579a : resolve T_322AC0000000067 ⟨[264], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百六十六条」 → 地方自治法 -/
theorem fail_322CO0000000016_5980076f : resolve T_322AC0000000067 ⟨[266], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百六十八条」 → 地方自治法 -/
theorem fail_322CO0000000016_20e64717 : resolve T_322AC0000000067 ⟨[268], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百六十九条の二」 → 地方自治法 -/
theorem fail_322CO0000000016_4f1ffcd2 : resolve T_322AC0000000067 ⟨[269,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「第二百七十条第一項」 → 地方自治法 -/
theorem fail_322CO0000000016_6a5d427f : resolve T_322AC0000000067 ⟨[270], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 187条1項: 「同条第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_bb23e1be : resolve T_322AC0000000067 ⟨[270], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地方自治法施行令 213_7条1項: 「第五号」 → 地方自治法 -/
theorem fail_322CO0000000016_854e52d4 : resolve T_322AC0000000067 ⟨[131], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 地方自治法施行令 213_7条1項: 「第二百二条第二項」 → 地方自治法 -/
theorem fail_322CO0000000016_06e3a9f9 : resolve T_322AC0000000067 ⟨[202], some 2, none⟩ = .missingPara := by decide +kernel
/-- 合名会社等再建整備令 6条1項: 「第三十七条」 → 合名会社等再建整備令 -/
theorem fail_322CO0000000075_321ece88 : resolve T_322CO0000000075 ⟨[37], none, none⟩ = .missingArticle := by decide +kernel
/-- 合名会社等再建整備令 6条1項: 「第四十二条」 → 合名会社等再建整備令 -/
theorem fail_322CO0000000075_7af19701 : resolve T_322CO0000000075 ⟨[42], none, none⟩ = .missingArticle := by decide +kernel
/-- 合名会社等再建整備令 6条1項: 「第五十四条」 → 合名会社等再建整備令 -/
theorem fail_322CO0000000075_546bc74f : resolve T_322CO0000000075 ⟨[54], none, none⟩ = .missingArticle := by decide +kernel
/-- 合名会社等再建整備令 6条1項: 「第六十条第四号」 → 合名会社等再建整備令 -/
theorem fail_322CO0000000075_5cbcaa74 : resolve T_322CO0000000075 ⟨[60], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年政令第百九号（財産税法等による物納に因る不動産登記の特例に関する政令） 2条2項: 「第四十六条ノ二」 → 不動産登記法 -/
theorem fail_322CO0000000109_aed710ae : resolve T_416AC0000000123 ⟨[46,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年政令第百九号（財産税法等による物納に因る不動産登記の特例に関する政令） 2条2項: 「第五十条第三項」 → 不動産登記法 -/
theorem fail_322CO0000000109_9e4ff637 : resolve T_416AC0000000123 ⟨[50], some 3, none⟩ = .missingPara := by decide +kernel
/-- 昭和二十二年政令第百九号（財産税法等による物納に因る不動産登記の特例に関する政令） 2条2項: 「第六十条ノ二」 → 不動産登記法 -/
theorem fail_322CO0000000109_75a0b137 : resolve T_416AC0000000123 ⟨[60,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年政令第百九号（財産税法等による物納に因る不動産登記の特例に関する政令） 2条2項: 「第六十三条ノ三」 → 不動産登記法 -/
theorem fail_322CO0000000109_dfd9a2aa : resolve T_416AC0000000123 ⟨[63,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 閉鎖機関令 20_8条1項: 「第三百四十三条」 → 商法 -/
theorem fail_322IO0000000074_849e552d : resolve T_132AC0000000048 ⟨[343], none, none⟩ = .deletedArticle := by decide +kernel
/-- 予算決算及び会計令 125条1項: 「第百二十三条」 → 予算決算及び会計令 -/
theorem fail_322IO0000000165_25f507db : resolve T_322IO0000000165 ⟨[123], none, none⟩ = .deletedArticle := by decide +kernel
/-- 社寺等に無償で貸し付けてある国有財産の処分に関する法律施行令 5条1項: 「第十三条」 → 昭和二十二年法律第五十三号（社寺等に無償で貸し付けてある国有財産の処分に関する法律） -/
theorem fail_322IO0000000190_48167b24 : resolve T_322AC0000000053 ⟨[13], none, none⟩ = .missingArticle := by decide +kernel
/-- 社寺等に無償で貸し付けてある国有財産の処分に関する法律施行令 5条1項: 「第十二条」 → 昭和二十二年法律第五十三号（社寺等に無償で貸し付けてある国有財産の処分に関する法律） -/
theorem fail_322IO0000000190_c0d281e6 : resolve T_322AC0000000053 ⟨[12], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和二十二年大蔵省令第四十六号（社寺等に無償で貸し付けてある国有財産の処分に関する法律施行規則） 3条1項: 「前項」に対応する条項が無い -/
theorem noante_322M30000040046_9dd69292 : (parasBefore T_322M30000040046 [3] 1).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 日本銀行国庫金取扱規程 35_2条1項: 「第七十九条第三項第三号」 → 日本銀行国庫金取扱規程 -/
theorem fail_322M40000040093_2f3b9741 : resolve T_322M40000040093 ⟨[79], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 出納官吏事務規程 32条2項: 「第一号の二」 → 出納官吏事務規程 -/
theorem fail_322M40000040095_96553a18 : resolve T_322M40000040095 ⟨[32], some 2, some [1,2]⟩ = .missingItem := by decide +kernel

end JpLaw