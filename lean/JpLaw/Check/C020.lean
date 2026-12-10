import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D005
import JpLaw.Data.D006
import JpLaw.Data.D007
import JpLaw.Data.D008
import JpLaw.Data.D009
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D018
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 職業安定法施行令 1条1項: 「第百四十一条第三項」 → 労働基準法 -/
theorem fail_328CO0000000242_ef6625ad : resolve T_322AC0000000049 ⟨[141], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律施行令 10条1項: 「第四十二条第一項」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -/
theorem fail_328CO0000000322_541b209b : resolve T_328AC0000000156 ⟨[42], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律施行令 10条1項: 「第四十五条第一項」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -/
theorem fail_328CO0000000322_4886e792 : resolve T_328AC0000000156 ⟨[45], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律施行令 20_2条4項: 「第二十一条第一項」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -/
theorem fail_328CO0000000322_ea93bdb3 : resolve T_328AC0000000156 ⟨[21], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う自治省関係法令の適用の暫定措置等に関する政令 5条1項: 「前四条」に対応する条項が無い -/
theorem noante_328CO0000000402_9149f3f2 : (artsBefore T_328CO0000000402 [5]).any (fun n => decide (n < 4)) = true := by decide +kernel
/-- 奄美群島の復帰に伴うたばこ専売法等の適用の暫定措置等に関する政令 10条1項: 「第五条」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律 -/
theorem fail_328CO0000000406_554434de : resolve T_328AC0000000156 ⟨[5], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴うたばこ専売法等の適用の暫定措置等に関する政令 11条1項: 「第十三条第三号」 → 国家公務員共済組合法 -/
theorem fail_328CO0000000406_c65bdcb5 : resolve T_333AC0000000128 ⟨[13], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 奄美群島の復帰に伴うたばこ専売法等の適用の暫定措置等に関する政令 14条1項: 「第六十三条第一項」 → 公認会計士法 -/
theorem fail_328CO0000000406_8416925d : resolve T_323AC0000000103 ⟨[63], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴うたばこ専売法等の適用の暫定措置等に関する政令 14条1項: 「第二項」 → 公認会計士法 -/
theorem fail_328CO0000000406_41254735 : resolve T_323AC0000000103 ⟨[63], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴うたばこ専売法等の適用の暫定措置等に関する政令 21条6項: 「第十七条」 → 中小企業等協同組合法施行法 -/
theorem fail_328CO0000000406_213f1bcd : resolve T_324AC0000000182 ⟨[17], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 12条1項: 「第九条第三項」 → 国税徴収法 -/
theorem fail_328CO0000000407_33d1152c : resolve T_334AC0000000147 ⟨[9], some 3, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 12条3項: 「第三十一条ノ六」 → 国税徴収法 -/
theorem fail_328CO0000000407_962e1923 : resolve T_334AC0000000147 ⟨[31,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 20条2項: 「第一条第二項」 → 所得税法 -/
theorem fail_328CO0000000407_42df3dc5 : resolve T_340AC0000000033 ⟨[1], some 2, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 21条1項: 「第二十一条の二」 → 所得税法 -/
theorem fail_328CO0000000407_8a666803 : resolve T_340AC0000000033 ⟨[21,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 21条1項: 「第二十六条の三第四項」 → 所得税法 -/
theorem fail_328CO0000000407_ea904161 : resolve T_340AC0000000033 ⟨[26,3], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 21条1項: 「第九条の四第一項」 → 所得税法 -/
theorem fail_328CO0000000407_cf78b33a : resolve T_340AC0000000033 ⟨[9,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 21条3項: 「第二十条」 → 所得税法 -/
theorem fail_328CO0000000407_e7cfdeb0 : resolve T_340AC0000000033 ⟨[20], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条2項: 「第五条の四」 → 租税特別措置法 -/
theorem fail_328CO0000000407_421432d3 : resolve T_332AC0000000026 ⟨[5,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条2項: 「第五条の九」 → 租税特別措置法 -/
theorem fail_328CO0000000407_5da52114 : resolve T_332AC0000000026 ⟨[5,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条2項: 「第七条の三」 → 租税特別措置法 -/
theorem fail_328CO0000000407_09545859 : resolve T_332AC0000000026 ⟨[7,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条2項: 「第七条の六」 → 租税特別措置法 -/
theorem fail_328CO0000000407_aa192b82 : resolve T_332AC0000000026 ⟨[7,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条2項: 「第二十条の三」 → 租税特別措置法 -/
theorem fail_328CO0000000407_c8c58205 : resolve T_332AC0000000026 ⟨[20,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条3項: 「第五条の五」 → 租税特別措置法 -/
theorem fail_328CO0000000407_0255729b : resolve T_332AC0000000026 ⟨[5,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 22条3項: 「第五条の七」 → 租税特別措置法 -/
theorem fail_328CO0000000407_0be18deb : resolve T_332AC0000000026 ⟨[5,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 23条1項: 「第一条第一号」 → 法人税法 -/
theorem fail_328CO0000000407_5a6c7ff3 : resolve T_340AC0000000034 ⟨[1], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 25条5項: 「第九条第五項」 → 法人税法 -/
theorem fail_328CO0000000407_32382d0c : resolve T_340AC0000000034 ⟨[9], some 5, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条1項: 「第五条の十」 → 租税特別措置法 -/
theorem fail_328CO0000000407_2808673b : resolve T_332AC0000000026 ⟨[5,10], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条1項: 「第七条の四」 → 租税特別措置法 -/
theorem fail_328CO0000000407_c4a9ad68 : resolve T_332AC0000000026 ⟨[7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条1項: 「第七条の七」 → 租税特別措置法 -/
theorem fail_328CO0000000407_6e945db4 : resolve T_332AC0000000026 ⟨[7,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条2項: 「第五条の十一」 → 租税特別措置法 -/
theorem fail_328CO0000000407_8e7e310e : resolve T_332AC0000000026 ⟨[5,11], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条2項: 「第五条の十二」 → 租税特別措置法 -/
theorem fail_328CO0000000407_4c37e2ab : resolve T_332AC0000000026 ⟨[5,12], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条3項: 「第五条の六」 → 租税特別措置法 -/
theorem fail_328CO0000000407_9c6bc5d9 : resolve T_332AC0000000026 ⟨[5,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条3項: 「第五条の八」 → 租税特別措置法 -/
theorem fail_328CO0000000407_359983d0 : resolve T_332AC0000000026 ⟨[5,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条3項: 「第七条の二」 → 租税特別措置法 -/
theorem fail_328CO0000000407_46da2a1c : resolve T_332AC0000000026 ⟨[7,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条3項: 「第七条の五」 → 租税特別措置法 -/
theorem fail_328CO0000000407_c1420720 : resolve T_332AC0000000026 ⟨[7,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条4項: 「第七条の二第一項」 → 租税特別措置法 -/
theorem fail_328CO0000000407_6e85fd19 : resolve T_332AC0000000026 ⟨[7,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 26条4項: 「第二項」 → 租税特別措置法 -/
theorem fail_328CO0000000407_f259e159 : resolve T_332AC0000000026 ⟨[7,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 30条2項: 「第二十九条第五項」 → 酒税法 -/
theorem fail_328CO0000000407_9bfa5b84 : resolve T_328AC0000000006 ⟨[29], some 5, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 30条4項: 「第二十九条第三項」 → 酒税法 -/
theorem fail_328CO0000000407_53256238 : resolve T_328AC0000000006 ⟨[29], some 3, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 30条4項: 「第六項」 → 酒税法 -/
theorem fail_328CO0000000407_bce85c3d : resolve T_328AC0000000006 ⟨[29], some 6, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 32_2条1項: 「第四条第三項」 → 酒税法 -/
theorem fail_328CO0000000407_ca6f4b6f : resolve T_328AC0000000006 ⟨[4], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 39条2項: 「第百一条ノ十」 → 関税法 -/
theorem fail_328CO0000000407_91f6c51e : resolve T_329AC0000000061 ⟨[101,10], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う国税関係法令の適用の暫定措置等に関する政令 39条2項: 「第二十九条ノ八」 → 関税法 -/
theorem fail_328CO0000000407_62dee0a9 : resolve T_329AC0000000061 ⟨[29,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う厚生省関係法律の適用の経過措置に関する政令 14条3項: 「第十条第二項」 → 奄美群島の復帰に伴う厚生省関係法律の適用の経過措置に関する政令 -/
theorem fail_328CO0000000410_8999e737 : resolve T_328CO0000000410 ⟨[10], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う厚生省関係法律の適用の経過措置に関する政令 14条3項: 「第十一条第二項」 → 奄美群島の復帰に伴う厚生省関係法律の適用の経過措置に関する政令 -/
theorem fail_328CO0000000410_28868886 : resolve T_328CO0000000410 ⟨[11], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う厚生省関係法律の適用の経過措置に関する政令 28条1項: 「第十八条第一項」 → 未帰還者留守家族等援護法 -/
theorem fail_328CO0000000410_60bc277a : resolve T_328AC0000000161 ⟨[18], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 2条1項: 「第五十六条」 → 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 -/
theorem fail_328CO0000000411_7caab1e4 : resolve T_328CO0000000411 ⟨[56], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 2条1項: 「第六十六条」 → 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 -/
theorem fail_328CO0000000411_4d305a87 : resolve T_328CO0000000411 ⟨[66], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 3条2項: 「第百七十九条」 → 森林法 -/
theorem fail_328CO0000000411_d775e786 : resolve T_326AC1000000249 ⟨[179], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 3条2項: 「第百八十五条」 → 森林法 -/
theorem fail_328CO0000000411_3b45579d : resolve T_326AC1000000249 ⟨[185], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 4条2項: 「第八条第一項第二号」 → 農業委員会等に関する法律 -/
theorem fail_328CO0000000411_d8e56481 : resolve T_326AC0000000088 ⟨[8], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 4条2項: 「第十条第四項」 → 農業委員会等に関する法律 -/
theorem fail_328CO0000000411_547532c4 : resolve T_326AC0000000088 ⟨[10], some 4, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 4条3項: 「第四条第二項」 → 農業委員会等に関する法律施行令 -/
theorem fail_328CO0000000411_b4f18aca : resolve T_326CO0000000078 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 6条1項: 「第十四条の三」 → 農業改良助長法 -/
theorem fail_328CO0000000411_af82384e : resolve T_323AC0000000165 ⟨[14,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 9条3項: 「第二十一条第二項」 → 農地法 -/
theorem fail_328CO0000000411_11b95761 : resolve T_327AC0000000229 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 17条3項: 「第四項」 → 森林法 -/
theorem fail_328CO0000000411_5f222b2c : resolve T_326AC1000000249 ⟨[8], some 4, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 17条5項: 「第十六条第二項」 → 森林法 -/
theorem fail_328CO0000000411_1821b3a4 : resolve T_326AC1000000249 ⟨[16], some 2, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 17条5項: 「第八項」 → 森林法 -/
theorem fail_328CO0000000411_8e142e39 : resolve T_326AC1000000249 ⟨[16], some 8, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 18条2項: 「同条第五項」 → 漁業法 -/
theorem fail_328CO0000000411_8db5b4cf : resolve T_324AC0000000267 ⟨[65], some 5, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 18条2項: 「第七項」 → 漁業法 -/
theorem fail_328CO0000000411_93cba922 : resolve T_324AC0000000267 ⟨[65], some 7, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 20条1項: 「第三条の二第一項」 → 漁船法 -/
theorem fail_328CO0000000411_d443622d : resolve T_325AC1000000178 ⟨[3,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 20条2項: 「第三条の二第三項」 → 漁船法 -/
theorem fail_328CO0000000411_e2631ba4 : resolve T_325AC1000000178 ⟨[3,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 20条2項: 「同条第一項第一号」 → 漁船法 -/
theorem fail_328CO0000000411_32064339 : resolve T_325AC1000000178 ⟨[3,2], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 20条2項: 「第二号」 → 漁船法 -/
theorem fail_328CO0000000411_f22679c3 : resolve T_325AC1000000178 ⟨[3,2], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う農林省関係法令の適用の暫定措置等に関する政令 20条2項: 「同項第三号」 → 漁船法 -/
theorem fail_328CO0000000411_11881dda : resolve T_325AC1000000178 ⟨[3,2], some 1, some [3]⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う通商産業省関係の法律の適用の暫定措置等に関する政令 12条1項: 「第八十三条第二項」 → 中小企業等協同組合法 -/
theorem fail_328CO0000000412_60f9104f : resolve T_324AC0000000181 ⟨[83], some 2, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う通商産業省関係の法律の適用の暫定措置等に関する政令 12条2項: 「第八十三条第三項」 → 中小企業等協同組合法 -/
theorem fail_328CO0000000412_296ea458 : resolve T_324AC0000000181 ⟨[83], some 3, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う通商産業省関係の法律の適用の暫定措置等に関する政令 12条2項: 「第九十三条第一項」 → 中小企業等協同組合法 -/
theorem fail_328CO0000000412_031f7f9b : resolve T_324AC0000000181 ⟨[93], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う通商産業省関係の法律の適用の暫定措置等に関する政令 12条2項: 「第二項」 → 中小企業等協同組合法 -/
theorem fail_328CO0000000412_ed83e5c8 : resolve T_324AC0000000181 ⟨[93], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う通商産業省関係の法律の適用の暫定措置等に関する政令 12条2項: 「第九十四条」 → 中小企業等協同組合法 -/
theorem fail_328CO0000000412_01a9bf67 : resolve T_324AC0000000181 ⟨[94], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う通商産業省関係の法律の適用の暫定措置等に関する政令 17条1項: 「第四条第二項」 → 中小企業信用保険法 -/
theorem fail_328CO0000000412_5d3214c8 : resolve T_325AC0000000264 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う運輸省関係法令の適用の暫定措置等に関する政令 12条5項: 「第三条第二項第一号」 → 道路運送法 -/
theorem fail_328CO0000000414_b4926568 : resolve T_326AC0000000183 ⟨[3], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う運輸省関係法令の適用の暫定措置等に関する政令 12条5項: 「第三号」 → 道路運送法 -/
theorem fail_328CO0000000414_8b32a050 : resolve T_326AC0000000183 ⟨[3], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条3項: 「第四十二条第三号」 → 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 -/
theorem fail_328CO0000000416_d84546e0 : resolve T_328CO0000000416 ⟨[42], none, some [3]⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条3項: 「第六十三条第三項」 → 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 -/
theorem fail_328CO0000000416_9f9ee508 : resolve T_328CO0000000416 ⟨[63], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条5項: 「第四十六条第一項」 → 労働基準法 -/
theorem fail_328CO0000000416_6090bb17 : resolve T_322AC0000000049 ⟨[46], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条6項: 「第四十六条第二項」 → 労働基準法 -/
theorem fail_328CO0000000416_b2d9e714 : resolve T_322AC0000000049 ⟨[46], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条12項: 「第四十四条」 → 労働基準法 -/
theorem fail_328CO0000000416_b703bad8 : resolve T_322AC0000000049 ⟨[44], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条12項: 「第四十九条」 → 労働基準法 -/
theorem fail_328CO0000000416_3fbd5661 : resolve T_322AC0000000049 ⟨[49], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う労働省関係法令の適用の暫定措置等に関する政令 1条12項: 「第五十三条」 → 労働基準法 -/
theorem fail_328CO0000000416_23d3937b : resolve T_322AC0000000049 ⟨[53], none, none⟩ = .deletedArticle := by decide +kernel
/-- 私立学校教職員共済法施行令 6条1項: 「第六項」 → 私立学校教職員共済法施行令 -/
theorem fail_328CO0000000425_0eb9fc40 : resolve T_328CO0000000425 ⟨[6], some 6, none⟩ = .missingPara := by decide +kernel
/-- 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律施行規則 -条1項: 「第十四条」 → 元南西諸島官公署職員等の身分、恩給等の特別措置に関する法律施行規則 -/
theorem fail_328M50000002074_75d8feb9 : resolve T_328M50000002074 ⟨[14], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw