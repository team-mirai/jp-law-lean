import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D006
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D027
import JpLaw.Data.D031
import JpLaw.Data.D053
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 一般社団法人及び一般財団法人に関する法律施行規則 4条1項: 「第五十八条第二号」 → 一般社団法人及び一般財団法人に関する法律施行規則 -/
theorem fail_419M60000010028_818f6df5 : resolve T_419M60000010028 ⟨[58], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方財政法施行令附則第六条第一項に規定する総務省令・財務省令で定める数値及び事項を定める省令 1条1項: 「附則第六条第一項第一号」 → 地方財政法施行令 -/
theorem fail_419M60000048002_0a7ba8de : resolve S_323CO0000000267 ⟨[6], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方財政法施行令附則第六条第一項に規定する総務省令・財務省令で定める数値及び事項を定める省令 2条1項: 「同項第二号」 → 地方財政法施行令 -/
theorem fail_419M60000048002_0f943242 : resolve S_323CO0000000267 ⟨[6], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 高齢者の医療の確保に関する法律施行規則 5条5項: 「第一項第五号」 → 高齢者の医療の確保に関する法律 -/
theorem fail_419M60000100129_783db4ce : resolve T_357AC0000000080 ⟨[16], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 高齢者の医療の確保に関する法律施行規則 5_9_2条2項: 「同条第一項第八号」 → 高齢者の医療の確保に関する法律施行規則 -/
theorem fail_419M60000100129_cef428e7 : resolve T_419M60000100129 ⟨[5,7], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 高齢者の医療の確保に関する法律施行規則 5_9_2条2項: 「同項第十二号」 → 高齢者の医療の確保に関する法律施行規則 -/
theorem fail_419M60000100129_a535bad0 : resolve T_419M60000100129 ⟨[5,7], some 1, some [12]⟩ = .missingItem := by decide +kernel
/-- 高齢者の医療の確保に関する法律施行規則 94条1項: 「第七十四条の三」 → 国家公務員共済組合法 -/
theorem fail_419M60000100129_0b34e13f : resolve T_333AC0000000128 ⟨[74,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 高齢者の医療の確保に関する法律施行規則 94条1項: 「第七十六条の三」 → 地方公務員等共済組合法 -/
theorem fail_419M60000100129_71bd64db : resolve T_337AC0000000152 ⟨[76,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 高齢者の医療の確保に関する法律施行規則 114条1項: 「同条第五項」 → 高齢者の医療の確保に関する法律施行規則 -/
theorem fail_419M60000100129_9a42759b : resolve T_419M60000100129 ⟨[118,3], some 5, none⟩ = .missingPara := by decide +kernel
/-- 高齢者の医療の確保に関する法律による保険者の前期高齢者交付金等の額の算定等に関する省令 18条3項: 「同項第三号」 → 高齢者の医療の確保に関する法律による保険者の前期高齢者交付金等の額の算定等に関する省令 -/
theorem fail_419M60000100140_c1819691 : resolve T_419M60000100140 ⟨[18], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 特別会計に関する法律施行令第五十二条第一項第六号に規定する事務の区分を定める省令 -条1項: 「第五十一条第一項第二十四号」 → 特別会計に関する法律施行令第五十二条第一項第六号に規定する事務の区分を定める省令 -/
theorem fail_419M60000480001_d1cc1b81 : resolve T_419M60000480001 ⟨[51], some 1, some [24]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 2条1項: 「第二条第二号」 → 道路運送法 -/
theorem fail_419M60000800080_37cdde89 : resolve T_326AC0000000183 ⟨[2], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 2_2条1項: 「第二条第七号」 → 道路運送法 -/
theorem fail_419M60000800080_c1b9b27a : resolve T_326AC0000000183 ⟨[2], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 4条1項: 「第二条第八号」 → 道路運送法 -/
theorem fail_419M60000800080_d27cbffe : resolve T_326AC0000000183 ⟨[2], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 7条1項: 「第二条第九号」 → 道路運送法 -/
theorem fail_419M60000800080_e76925a2 : resolve T_326AC0000000183 ⟨[2], none, some [9]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9条1項: 「第二条第十号」 → 道路運送法 -/
theorem fail_419M60000800080_59c2828e : resolve T_326AC0000000183 ⟨[2], none, some [10]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9条1項: 「第二十九条の三第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_8e091b39 : resolve T_326AC0000000183 ⟨[29,3], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9_2条1項: 「第二条第十二号」 → 道路運送法 -/
theorem fail_419M60000800080_975cfb50 : resolve T_326AC0000000183 ⟨[2], none, some [12]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9_3条1項: 「第二条第十三号」 → 道路運送法 -/
theorem fail_419M60000800080_9318d32c : resolve T_326AC0000000183 ⟨[2], none, some [13]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9_4条1項: 「第二条第十四号」 → 道路運送法 -/
theorem fail_419M60000800080_f5c03b96 : resolve T_326AC0000000183 ⟨[2], none, some [14]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9_5条1項: 「第二条第十六号」 → 道路運送法 -/
theorem fail_419M60000800080_30eb1fa0 : resolve T_326AC0000000183 ⟨[2], none, some [16]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 9_6条1項: 「第三条第二項第八号」 → 道路運送法 -/
theorem fail_419M60000800080_13a192cd : resolve T_326AC0000000183 ⟨[3], some 2, some [8]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 10_2条1項: 「第五条第四項」 → 道路運送法 -/
theorem fail_419M60000800080_1a230899 : resolve T_326AC0000000183 ⟨[5], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 11条1項: 「第八条第二項第七号」 → 道路運送法 -/
theorem fail_419M60000800080_d27f103c : resolve T_326AC0000000183 ⟨[8], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 12条3項: 「第二項」 → 道路運送法 -/
theorem fail_419M60000800080_a1a00a90 : resolve T_326AC0000000183 ⟨[10], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 15条1項: 「第十三条第二項第七号」 → 道路運送法 -/
theorem fail_419M60000800080_5e2b1df6 : resolve T_326AC0000000183 ⟨[13], some 2, some [7]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 16条1項: 「第十三条第二項」 → 道路運送法 -/
theorem fail_419M60000800080_285dfc29 : resolve T_326AC0000000183 ⟨[13], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 17条1項: 「第十四条第七項」 → 道路運送法 -/
theorem fail_419M60000800080_240373bd : resolve T_326AC0000000183 ⟨[14], some 7, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 17_2条1項: 「第十三条第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_8ca035b9 : resolve T_326AC0000000183 ⟨[13], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 17_2条1項: 「第四号」 → 道路運送法 -/
theorem fail_419M60000800080_e554e46a : resolve T_326AC0000000183 ⟨[13], some 2, some [4]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 17_2条1項: 「第十三条第二項第三号」 → 道路運送法 -/
theorem fail_419M60000800080_6e03fd2c : resolve T_326AC0000000183 ⟨[13], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 17_2条2項: 「第十四条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_aaa213ca : resolve T_326AC0000000183 ⟨[14], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 17_3条1項: 「第十四条第四項」 → 道路運送法 -/
theorem fail_419M60000800080_4112aa91 : resolve T_326AC0000000183 ⟨[14], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 18条1項: 「第十四条第五項」 → 道路運送法 -/
theorem fail_419M60000800080_56db664d : resolve T_326AC0000000183 ⟨[14], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 20条1項: 「第十八条第二項第六号」 → 道路運送法 -/
theorem fail_419M60000800080_174b8483 : resolve T_326AC0000000183 ⟨[18], some 2, some [6]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 21条1項: 「第十八条第二項」 → 道路運送法 -/
theorem fail_419M60000800080_82393f25 : resolve T_326AC0000000183 ⟨[18], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 22条1項: 「第十九条第五項」 → 道路運送法 -/
theorem fail_419M60000800080_9eb4c5ea : resolve T_326AC0000000183 ⟨[19], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 22_2条1項: 「第十八条第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_28d6fb70 : resolve T_326AC0000000183 ⟨[18], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 22_2条1項: 「第二号」 → 道路運送法 -/
theorem fail_419M60000800080_a488c713 : resolve T_326AC0000000183 ⟨[18], some 2, some [2]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 22_2条1項: 「第四号」 → 道路運送法 -/
theorem fail_419M60000800080_12410888 : resolve T_326AC0000000183 ⟨[18], some 2, some [4]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 22_2条1項: 「第十八条第二項第三号」 → 道路運送法 -/
theorem fail_419M60000800080_c22f03e4 : resolve T_326AC0000000183 ⟨[18], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 22_2条2項: 「第十九条第六項」 → 道路運送法 -/
theorem fail_419M60000800080_08dfaeb2 : resolve T_326AC0000000183 ⟨[19], some 6, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 24条1項: 「第二十三条第二項第七号」 → 道路運送法 -/
theorem fail_419M60000800080_303029ee : resolve T_326AC0000000183 ⟨[23], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 25条1項: 「第二十四条第一項」 → 道路運送法 -/
theorem fail_419M60000800080_deea8035 : resolve T_326AC0000000183 ⟨[24], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 26条1項: 「第二十四条第五項」 → 道路運送法 -/
theorem fail_419M60000800080_7715e9ea : resolve T_326AC0000000183 ⟨[24], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 26_2条1項: 「第二十三条第二項第二号」 → 道路運送法 -/
theorem fail_419M60000800080_c41cb4d5 : resolve T_326AC0000000183 ⟨[23], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 26_2条1項: 「第三号」 → 道路運送法 -/
theorem fail_419M60000800080_99504ad5 : resolve T_326AC0000000183 ⟨[23], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 26_2条1項: 「第五号」 → 道路運送法 -/
theorem fail_419M60000800080_c7a2d23a : resolve T_326AC0000000183 ⟨[23], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 26_2条2項: 「第二十四条第六項」 → 道路運送法 -/
theorem fail_419M60000800080_5f33e650 : resolve T_326AC0000000183 ⟨[24], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 27条1項: 「第二十六条第一項」 → 道路運送法 -/
theorem fail_419M60000800080_56ccf7b5 : resolve T_326AC0000000183 ⟨[26], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 28条1項: 「第二十六条第二項第六号」 → 道路運送法 -/
theorem fail_419M60000800080_b43b7b05 : resolve T_326AC0000000183 ⟨[26], some 2, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 29条1項: 「第二十六条第三項」 → 道路運送法 -/
theorem fail_419M60000800080_9e895b61 : resolve T_326AC0000000183 ⟨[26], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 30条1項: 「第二十六条第四項」 → 道路運送法 -/
theorem fail_419M60000800080_ad139512 : resolve T_326AC0000000183 ⟨[26], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 30条1項: 「第二十六条第二項」 → 道路運送法 -/
theorem fail_419M60000800080_ee479ea9 : resolve T_326AC0000000183 ⟨[26], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32条1項: 「第二十六条の二第三項」 → 道路運送法 -/
theorem fail_419M60000800080_7d0fb441 : resolve T_326AC0000000183 ⟨[26,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32条1項: 「第五項」 → 道路運送法 -/
theorem fail_419M60000800080_ab7e2a1d : resolve T_326AC0000000183 ⟨[26,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_2条1項: 「第二十六条の三第二項第九号」 → 道路運送法 -/
theorem fail_419M60000800080_5f1bea8a : resolve T_326AC0000000183 ⟨[26,3], some 2, some [9]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_3条1項: 「第二十六条の三第四項」 → 道路運送法 -/
theorem fail_419M60000800080_15ed0ce0 : resolve T_326AC0000000183 ⟨[26,3], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_4条1項: 「第二十六条の四第一項」 → 道路運送法 -/
theorem fail_419M60000800080_58431a38 : resolve T_326AC0000000183 ⟨[26,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_4条1項: 「第二十六条の三第二項」 → 道路運送法 -/
theorem fail_419M60000800080_1d27448b : resolve T_326AC0000000183 ⟨[26,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_5条1項: 「第二十六条の四第五項」 → 道路運送法 -/
theorem fail_419M60000800080_8bc52d9e : resolve T_326AC0000000183 ⟨[26,4], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_6条1項: 「第二十六条の三第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_164f79e7 : resolve T_326AC0000000183 ⟨[26,3], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_6条1項: 「第三号」 → 道路運送法 -/
theorem fail_419M60000800080_fb586f97 : resolve T_326AC0000000183 ⟨[26,3], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_6条1項: 「第五号」 → 道路運送法 -/
theorem fail_419M60000800080_04ff1001 : resolve T_326AC0000000183 ⟨[26,3], some 2, some [5]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_6条1項: 「第二十六条の三第二項第四号」 → 道路運送法 -/
theorem fail_419M60000800080_457930b8 : resolve T_326AC0000000183 ⟨[26,3], some 2, some [4]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_6条2項: 「第二十六条の四第六項」 → 道路運送法 -/
theorem fail_419M60000800080_148866db : resolve T_326AC0000000183 ⟨[26,4], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_7条1項: 「第二十六条の四第二項」 → 道路運送法 -/
theorem fail_419M60000800080_3f31e912 : resolve T_326AC0000000183 ⟨[26,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_8条1項: 「第二十六条の四第四項」 → 道路運送法 -/
theorem fail_419M60000800080_55bde3ee : resolve T_326AC0000000183 ⟨[26,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_10条1項: 「第二十六条の七第二項第八号」 → 道路運送法 -/
theorem fail_419M60000800080_5f1d9dd4 : resolve T_326AC0000000183 ⟨[26,7], some 2, some [8]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_11条1項: 「第二十六条の七第四項」 → 道路運送法 -/
theorem fail_419M60000800080_ca48c196 : resolve T_326AC0000000183 ⟨[26,7], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_12条1項: 「第二十六条の八第一項」 → 道路運送法 -/
theorem fail_419M60000800080_6be5b44f : resolve T_326AC0000000183 ⟨[26,8], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_12条1項: 「第二十六条の七第二項」 → 道路運送法 -/
theorem fail_419M60000800080_cf466bfc : resolve T_326AC0000000183 ⟨[26,7], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_13条1項: 「第二十六条の八第四項」 → 道路運送法 -/
theorem fail_419M60000800080_59ffa1bb : resolve T_326AC0000000183 ⟨[26,8], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_14条1項: 「第二十六条の七第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_ed1710e5 : resolve T_326AC0000000183 ⟨[26,7], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_14条1項: 「第二号」 → 道路運送法 -/
theorem fail_419M60000800080_97b1e6d5 : resolve T_326AC0000000183 ⟨[26,7], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_14条1項: 「第四号」 → 道路運送法 -/
theorem fail_419M60000800080_8d144204 : resolve T_326AC0000000183 ⟨[26,7], some 2, some [4]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_14条1項: 「第二十六条の七第二項第三号」 → 道路運送法 -/
theorem fail_419M60000800080_7329af1e : resolve T_326AC0000000183 ⟨[26,7], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 32_14条2項: 「第二十六条の八第五項」 → 道路運送法 -/
theorem fail_419M60000800080_4b0a1a4c : resolve T_326AC0000000183 ⟨[26,8], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 33条1項: 「第二十七条の二第二項第八号」 → 道路運送法 -/
theorem fail_419M60000800080_d53bd41d : resolve T_326AC0000000183 ⟨[27,2], some 2, some [8]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 34条1項: 「第二十七条の二第四項」 → 道路運送法 -/
theorem fail_419M60000800080_f65b75c2 : resolve T_326AC0000000183 ⟨[27,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 35条1項: 「第二十七条の三第一項」 → 道路運送法 -/
theorem fail_419M60000800080_2e498ccb : resolve T_326AC0000000183 ⟨[27,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 35条1項: 「第二十七条の二第二項」 → 道路運送法 -/
theorem fail_419M60000800080_7bdd02d1 : resolve T_326AC0000000183 ⟨[27,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36条1項: 「第二十七条の三第五項」 → 道路運送法 -/
theorem fail_419M60000800080_4896994f : resolve T_326AC0000000183 ⟨[27,3], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_2条1項: 「第二十七条の二第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_34c56282 : resolve T_326AC0000000183 ⟨[27,2], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_2条1項: 「第三号」 → 道路運送法 -/
theorem fail_419M60000800080_7e764dbd : resolve T_326AC0000000183 ⟨[27,2], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_2条1項: 「第五号」 → 道路運送法 -/
theorem fail_419M60000800080_b8a5a994 : resolve T_326AC0000000183 ⟨[27,2], some 2, some [5]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_2条2項: 「第二十七条の三第六項」 → 道路運送法 -/
theorem fail_419M60000800080_dbb97712 : resolve T_326AC0000000183 ⟨[27,3], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_3条1項: 「第二十七条の三第二項」 → 道路運送法 -/
theorem fail_419M60000800080_0436e73d : resolve T_326AC0000000183 ⟨[27,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_4条1項: 「第二十七条の三第四項」 → 道路運送法 -/
theorem fail_419M60000800080_504b67d5 : resolve T_326AC0000000183 ⟨[27,3], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_6条1項: 「第二十七条の六第二項第六号」 → 道路運送法 -/
theorem fail_419M60000800080_9551e255 : resolve T_326AC0000000183 ⟨[27,6], some 2, some [6]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_7条1項: 「第二十七条の七第一項」 → 道路運送法 -/
theorem fail_419M60000800080_0f231af3 : resolve T_326AC0000000183 ⟨[27,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_7条1項: 「第二十七条の六第二項」 → 道路運送法 -/
theorem fail_419M60000800080_b8751419 : resolve T_326AC0000000183 ⟨[27,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_8条1項: 「第二十七条の七第八項」 → 道路運送法 -/
theorem fail_419M60000800080_94b53ed0 : resolve T_326AC0000000183 ⟨[27,7], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_8_2条1項: 「第二十七条の六第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_74f0da01 : resolve T_326AC0000000183 ⟨[27,6], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_8_2条1項: 「第二号」 → 道路運送法 -/
theorem fail_419M60000800080_a2f2df71 : resolve T_326AC0000000183 ⟨[27,6], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_8_2条1項: 「第四号」 → 道路運送法 -/
theorem fail_419M60000800080_9142d4a8 : resolve T_326AC0000000183 ⟨[27,6], some 2, some [4]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_8_2条2項: 「第二十七条の七第九項」 → 道路運送法 -/
theorem fail_419M60000800080_4c595f50 : resolve T_326AC0000000183 ⟨[27,7], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_9条1項: 「第二十七条の七第三項」 → 道路運送法 -/
theorem fail_419M60000800080_fe417108 : resolve T_326AC0000000183 ⟨[27,7], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_10条1項: 「第二十七条の七第六項」 → 道路運送法 -/
theorem fail_419M60000800080_a1924bca : resolve T_326AC0000000183 ⟨[27,7], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_13条1項: 「第二十七条の十四第二項第八号」 → 道路運送法 -/
theorem fail_419M60000800080_af73c8b0 : resolve T_326AC0000000183 ⟨[27,14], some 2, some [8]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_14条1項: 「第二十七条の十四第五項」 → 道路運送法 -/
theorem fail_419M60000800080_8e156e68 : resolve T_326AC0000000183 ⟨[27,14], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_15条1項: 「第二十七条の十四第七項」 → 道路運送法 -/
theorem fail_419M60000800080_8ca7ca5f : resolve T_326AC0000000183 ⟨[27,14], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_16条1項: 「第二十七条の十五第一項」 → 道路運送法 -/
theorem fail_419M60000800080_9c1aaa9f : resolve T_326AC0000000183 ⟨[27,15], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_16条1項: 「第二十七条の十四第二項」 → 道路運送法 -/
theorem fail_419M60000800080_8d7f0e8b : resolve T_326AC0000000183 ⟨[27,14], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_17条1項: 「第二十七条の十五第五項」 → 道路運送法 -/
theorem fail_419M60000800080_611f8885 : resolve T_326AC0000000183 ⟨[27,15], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_17_2条1項: 「第二十七条の十四第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_c316c0d0 : resolve T_326AC0000000183 ⟨[27,14], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_17_2条1項: 「第三号」 → 道路運送法 -/
theorem fail_419M60000800080_d2693305 : resolve T_326AC0000000183 ⟨[27,14], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_17_2条1項: 「第五号」 → 道路運送法 -/
theorem fail_419M60000800080_f3eefaec : resolve T_326AC0000000183 ⟨[27,14], some 2, some [5]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_17_2条2項: 「第二十七条の十五第六項」 → 道路運送法 -/
theorem fail_419M60000800080_c734e51e : resolve T_326AC0000000183 ⟨[27,15], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_18条1項: 「第二十七条の十五第二項」 → 道路運送法 -/
theorem fail_419M60000800080_d7ac412e : resolve T_326AC0000000183 ⟨[27,15], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_18条2項: 「第二十七条の十八第六項」 → 道路運送法 -/
theorem fail_419M60000800080_5a9e1226 : resolve T_326AC0000000183 ⟨[27,18], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_19条1項: 「第二十七条の十五第四項」 → 道路運送法 -/
theorem fail_419M60000800080_0416fa0e : resolve T_326AC0000000183 ⟨[27,15], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_23条1項: 「第二十七条の二十第一項」 → 道路運送法 -/
theorem fail_419M60000800080_2924cdb1 : resolve T_326AC0000000183 ⟨[27,20], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_24条1項: 「第二十九条の四第二項第六号」 → 道路運送法 -/
theorem fail_419M60000800080_8a229e1c : resolve T_326AC0000000183 ⟨[29,4], some 2, some [6]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_25条1項: 「第二十九条の四第四項」 → 道路運送法 -/
theorem fail_419M60000800080_8608524a : resolve T_326AC0000000183 ⟨[29,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_25条1項: 「同条第二項」 → 道路運送法 -/
theorem fail_419M60000800080_68fa2e63 : resolve T_326AC0000000183 ⟨[29,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_26条1項: 「第二十九条の四第七項」 → 道路運送法 -/
theorem fail_419M60000800080_eeb918ea : resolve T_326AC0000000183 ⟨[29,4], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_27条1項: 「第二十九条の九」 → 道路運送法 -/
theorem fail_419M60000800080_8a905be4 : resolve T_326AC0000000183 ⟨[29,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_27条1項: 「第二十七条の十七」 → 道路運送法 -/
theorem fail_419M60000800080_a91d8f28 : resolve T_326AC0000000183 ⟨[27,17], none, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 36_27条1項: 「第二十七条の十九」 → 道路運送法 -/
theorem fail_419M60000800080_4c4197bc : resolve T_326AC0000000183 ⟨[27,19], none, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 37条1項: 「第三十条第二項第六号」 → 道路運送法 -/
theorem fail_419M60000800080_8f643a3d : resolve T_326AC0000000183 ⟨[30], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 39条1項: 「第三十条第六項」 → 道路運送法 -/
theorem fail_419M60000800080_4de4b36a : resolve T_326AC0000000183 ⟨[30], some 6, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 39_2条1項: 「第三十条第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_c7923cf1 : resolve T_326AC0000000183 ⟨[30], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 39_2条1項: 「第三号」 → 道路運送法 -/
theorem fail_419M60000800080_30b35d83 : resolve T_326AC0000000183 ⟨[30], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 39_2条1項: 「第五号」 → 道路運送法 -/
theorem fail_419M60000800080_878d68a9 : resolve T_326AC0000000183 ⟨[30], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 39_2条1項: 「第三十条第二項第四号」 → 道路運送法 -/
theorem fail_419M60000800080_538c9953 : resolve T_326AC0000000183 ⟨[30], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 39_2条2項: 「第三十条第七項」 → 道路運送法 -/
theorem fail_419M60000800080_dfe5906a : resolve T_326AC0000000183 ⟨[30], some 7, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 40条1項: 「第三十条第五項」 → 道路運送法 -/
theorem fail_419M60000800080_f42984fa : resolve T_326AC0000000183 ⟨[30], some 5, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44条1項: 「第三十一条第三項」 → 道路運送法 -/
theorem fail_419M60000800080_b9429de6 : resolve T_326AC0000000183 ⟨[31], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_2条1項: 「第三十六条の二第二項第六号」 → 道路運送法 -/
theorem fail_419M60000800080_0e0fcfd5 : resolve T_326AC0000000183 ⟨[36,2], some 2, some [6]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_3条1項: 「第三十六条の二第一項」 → 道路運送法 -/
theorem fail_419M60000800080_10de739a : resolve T_326AC0000000183 ⟨[36,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_3条1項: 「第三十六条の二第二項」 → 道路運送法 -/
theorem fail_419M60000800080_7886df37 : resolve T_326AC0000000183 ⟨[36,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_4条1項: 「第三十六条の二第四項」 → 道路運送法 -/
theorem fail_419M60000800080_59411c5b : resolve T_326AC0000000183 ⟨[36,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_4_2条1項: 「第三十六条の二第二項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_498cfe21 : resolve T_326AC0000000183 ⟨[36,2], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_4_2条1項: 「第三号」 → 道路運送法 -/
theorem fail_419M60000800080_629d109f : resolve T_326AC0000000183 ⟨[36,2], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_4_2条1項: 「第五号」 → 道路運送法 -/
theorem fail_419M60000800080_48633375 : resolve T_326AC0000000183 ⟨[36,2], some 2, some [5]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_4_2条1項: 「第三十六条の二第二項第四号」 → 道路運送法 -/
theorem fail_419M60000800080_8d92f199 : resolve T_326AC0000000183 ⟨[36,2], some 2, some [4]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_4_2条2項: 「第三十六条の二第五項」 → 道路運送法 -/
theorem fail_419M60000800080_aa93a196 : resolve T_326AC0000000183 ⟨[36,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 44_5条1項: 「第三十六条の三第一項」 → 道路運送法 -/
theorem fail_419M60000800080_74276451 : resolve T_326AC0000000183 ⟨[36,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_1114133d : resolve T_326AC0000000183 ⟨[9], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第九項」 → 道路運送法 -/
theorem fail_419M60000800080_28caecaa : resolve T_326AC0000000183 ⟨[9], some 9, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第十四条第三項」 → 道路運送法 -/
theorem fail_419M60000800080_d7f921b0 : resolve T_326AC0000000183 ⟨[14], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第九項」 → 道路運送法 -/
theorem fail_419M60000800080_65bd4d90 : resolve T_326AC0000000183 ⟨[14], some 9, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第十項」 → 道路運送法 -/
theorem fail_419M60000800080_77575c2a : resolve T_326AC0000000183 ⟨[14], some 10, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十九条の二第一項第一号」 → 道路運送法 -/
theorem fail_419M60000800080_3ce5eea0 : resolve T_326AC0000000183 ⟨[29,2], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第十九条第三項」 → 道路運送法 -/
theorem fail_419M60000800080_de4f6f34 : resolve T_326AC0000000183 ⟨[19], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第七項」 → 道路運送法 -/
theorem fail_419M60000800080_7ef73100 : resolve T_326AC0000000183 ⟨[19], some 7, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_3f08a7b3 : resolve T_326AC0000000183 ⟨[19], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十四条第二項」 → 道路運送法 -/
theorem fail_419M60000800080_c47acdf7 : resolve T_326AC0000000183 ⟨[24], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十四条第七項」 → 道路運送法 -/
theorem fail_419M60000800080_20eb010e : resolve T_326AC0000000183 ⟨[24], some 7, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_1a181719 : resolve T_326AC0000000183 ⟨[24], some 8, none⟩ = .deletedArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第七項」 → 道路運送法 -/
theorem fail_419M60000800080_4c48e795 : resolve T_326AC0000000183 ⟨[26,4], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_6922a322 : resolve T_326AC0000000183 ⟨[26,4], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十六条の三第二項第八号」 → 道路運送法 -/
theorem fail_419M60000800080_7be51b2a : resolve T_326AC0000000183 ⟨[26,3], some 2, some [8]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第七項」 → 道路運送法 -/
theorem fail_419M60000800080_4aa75e7b : resolve T_326AC0000000183 ⟨[27,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_60c01ef4 : resolve T_326AC0000000183 ⟨[27,3], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十七条の二第二項第七号」 → 道路運送法 -/
theorem fail_419M60000800080_f7e4d99b : resolve T_326AC0000000183 ⟨[27,2], some 2, some [7]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第十項」 → 道路運送法 -/
theorem fail_419M60000800080_0ae5f6e0 : resolve T_326AC0000000183 ⟨[27,7], some 10, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第十一項」 → 道路運送法 -/
theorem fail_419M60000800080_3a1670fb : resolve T_326AC0000000183 ⟨[27,7], some 11, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十七条の十五第七項」 → 道路運送法 -/
theorem fail_419M60000800080_05f1fb61 : resolve T_326AC0000000183 ⟨[27,15], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_420091b7 : resolve T_326AC0000000183 ⟨[27,15], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十七条の十四第二項第七号」 → 道路運送法 -/
theorem fail_419M60000800080_dcbeacd8 : resolve T_326AC0000000183 ⟨[27,14], some 2, some [7]⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十七条の十四第三項」 → 道路運送法 -/
theorem fail_419M60000800080_ae30adef : resolve T_326AC0000000183 ⟨[27,14], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十七条の十八第五項」 → 道路運送法 -/
theorem fail_419M60000800080_eee435a7 : resolve T_326AC0000000183 ⟨[27,18], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十七条の十八第七項」 → 道路運送法 -/
theorem fail_419M60000800080_47588852 : resolve T_326AC0000000183 ⟨[27,18], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十九条の六第二項」 → 道路運送法 -/
theorem fail_419M60000800080_4d4765a8 : resolve T_326AC0000000183 ⟨[29,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第二十九条の七第二項」 → 道路運送法 -/
theorem fail_419M60000800080_90052832 : resolve T_326AC0000000183 ⟨[29,7], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第三十条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_11adac00 : resolve T_326AC0000000183 ⟨[30], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条1項: 「第三十条第九項」 → 道路運送法 -/
theorem fail_419M60000800080_2c7a46b1 : resolve T_326AC0000000183 ⟨[30], some 9, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条3項: 「第五条第十二項」 → 道路運送法 -/
theorem fail_419M60000800080_06af4c92 : resolve T_326AC0000000183 ⟨[5], some 12, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条3項: 「第六条第八項」 → 道路運送法 -/
theorem fail_419M60000800080_5e7dc6b3 : resolve T_326AC0000000183 ⟨[6], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条3項: 「第七条の二第三項」 → 道路運送法 -/
theorem fail_419M60000800080_eb9f7a3a : resolve T_326AC0000000183 ⟨[7,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条3項: 「第三十六条の四第七項」 → 道路運送法 -/
theorem fail_419M60000800080_7b0c3e02 : resolve T_326AC0000000183 ⟨[36,4], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条4項: 「第二十八条の二第三項」 → 道路運送法 -/
theorem fail_419M60000800080_2670b24a : resolve T_326AC0000000183 ⟨[28,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 45条4項: 「第二十八条の二第四項」 → 道路運送法 -/
theorem fail_419M60000800080_edb47ef3 : resolve T_326AC0000000183 ⟨[28,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 46条2項: 「第四十七条第一項第十三号」 → 貨物利用運送事業法施行規則 -/
theorem fail_419M60000800080_893a9bac : resolve T_402M50000800020 ⟨[47], some 1, some [13]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 46条3項: 「第四十七条第一項第三号」 → 貨物利用運送事業法施行規則 -/
theorem fail_419M60000800080_e1c33f63 : resolve T_402M50000800020 ⟨[47], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 地域公共交通の活性化及び再生に関する法律施行規則 46条5項: 「第四十七条第一項第一号」 → 貨物利用運送事業法施行規則 -/
theorem fail_419M60000800080_8ead1abd : resolve T_402M50000800020 ⟨[47], some 1, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw