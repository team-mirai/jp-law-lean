import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D005
import JpLaw.Data.D010
import JpLaw.Data.D040
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 旧令による共済組合等からの年金受給者のための特別措置法 -条9項: 「第二十四条」 → 旧令による共済組合等からの年金受給者のための特別措置法 -/
theorem fail_325AC0000000256_e73863ea : resolve T_325AC0000000256 ⟨[24], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員法 -条12項: 「第五十四条第一項」 → 地方公務員法 -/
theorem fail_325AC0000000261_a9ffccc4 : resolve T_325AC0000000261 ⟨[54], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 鉱業法施行法 7条3項: 「第百八十九条」 → 鉱業法 -/
theorem fail_325AC0000000290_784aedd4 : resolve T_325AC0000000289 ⟨[189], none, none⟩ = .missingArticle := by decide +kernel
/-- 文化財保護法 3条3項: 「第六条」 → 文化財保護法 -/
theorem fail_325AC0100000214_cf8e14da : resolve T_325AC0100000214 ⟨[6], none, none⟩ = .deletedArticle := by decide +kernel
/-- 文化財保護法 3条3項: 「第二十三条」 → 文化財保護法 -/
theorem fail_325AC0100000214_551f2159 : resolve T_325AC0100000214 ⟨[23], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税法施行令 7_15_8条1項: 「第百七条第一項」 → 確定給付企業年金法 -/
theorem fail_325CO0000000245_713298f2 : resolve T_413AC0000000050 ⟨[107], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税法施行令 7_15_8条1項: 「第百十条の二第三項」 → 確定給付企業年金法 -/
theorem fail_325CO0000000245_2e297484 : resolve T_413AC0000000050 ⟨[110,2], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税法施行令 7_15_8条1項: 「第百十一条第二項」 → 確定給付企業年金法 -/
theorem fail_325CO0000000245_07b4cb5f : resolve T_413AC0000000050 ⟨[111], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税法施行令 7_15_8条2項: 「第百十二条第一項」 → 確定給付企業年金法 -/
theorem fail_325CO0000000245_bcf5d5ce : resolve T_413AC0000000050 ⟨[112], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税法施行令 37_5_2条4項: 「第五十二条の十の十第三号」 → 地方税法施行令 -/
theorem fail_325CO0000000245_96549c5a : resolve T_325CO0000000245 ⟨[52,10,10], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行令 54_16条1項: 「第百三十条第四項」 → 厚生年金保険法 -/
theorem fail_325CO0000000245_5144699c : resolve T_329AC0000000115 ⟨[130], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 54_16条1項: 「第百五十九条第五項」 → 厚生年金保険法 -/
theorem fail_325CO0000000245_8e198d43 : resolve T_329AC0000000115 ⟨[159], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 54_51条1項: 「同項第十号」 → 地方税法施行令 -/
theorem fail_325CO0000000245_dd0e4c15 : resolve T_325CO0000000245 ⟨[54,34], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 地方税法施行令 61条1項: 「第八条の二」 → 地方税法施行令 -/
theorem fail_325CO0000000245_9e5ad81e : resolve S_325CO0000000245 ⟨[8,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第八条の三」 → 地方税法施行令 -/
theorem fail_325CO0000000245_20433101 : resolve S_325CO0000000245 ⟨[8,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第八条の四」 → 地方税法施行令 -/
theorem fail_325CO0000000245_50984169 : resolve S_325CO0000000245 ⟨[8,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第九条第十一項」 → 地方税法施行令 -/
theorem fail_325CO0000000245_a7b3b79e : resolve S_325CO0000000245 ⟨[9], some 11, none⟩ = .missingPara := by decide +kernel
/-- 地方税法施行令 61条1項: 「第十一条の六」 → 地方税法施行令 -/
theorem fail_325CO0000000245_34e6de4e : resolve S_325CO0000000245 ⟨[11,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第十二条の二の六」 → 地方税法施行令 -/
theorem fail_325CO0000000245_bfc35d79 : resolve S_325CO0000000245 ⟨[12,2,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第十二条の二の七第九項」 → 地方税法施行令 -/
theorem fail_325CO0000000245_2fc0baed : resolve S_325CO0000000245 ⟨[12,2,7], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第十二条の二の八」 → 地方税法施行令 -/
theorem fail_325CO0000000245_50d3f310 : resolve S_325CO0000000245 ⟨[12,2,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第十五条の三の二」 → 地方税法施行令 -/
theorem fail_325CO0000000245_f6402b13 : resolve S_325CO0000000245 ⟨[15,3,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第十五条の十二」 → 地方税法施行令 -/
theorem fail_325CO0000000245_3bc5816b : resolve S_325CO0000000245 ⟨[15,12], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第二十九条の八」 → 地方税法施行令 -/
theorem fail_325CO0000000245_fcca1b82 : resolve S_325CO0000000245 ⟨[29,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第三十条の二」 → 地方税法施行令 -/
theorem fail_325CO0000000245_9e2995dc : resolve S_325CO0000000245 ⟨[30,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第三十一条の四」 → 地方税法施行令 -/
theorem fail_325CO0000000245_11911519 : resolve S_325CO0000000245 ⟨[31,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第三十二条の三」 → 地方税法施行令 -/
theorem fail_325CO0000000245_60a45e1b : resolve S_325CO0000000245 ⟨[32,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第三十二条の四」 → 地方税法施行令 -/
theorem fail_325CO0000000245_e78a6779 : resolve S_325CO0000000245 ⟨[32,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第三十三条の二」 → 地方税法施行令 -/
theorem fail_325CO0000000245_cad9168d : resolve S_325CO0000000245 ⟨[33,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方税法施行令 61条1項: 「第七十八条」 → 地方税法施行令 -/
theorem fail_325CO0000000245_17dcb6bb : resolve S_325CO0000000245 ⟨[78], none, none⟩ = .missingArticle := by decide +kernel
/-- ドイツ財産管理令 2条14項: 「第二百九十三条ノ二第一項」 → 商法 -/
theorem fail_325CO0000000252_d5b1b63c : resolve T_132AC0000000048 ⟨[293,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 2条14項: 「第二百九十三条ノ三第一項」 → 商法 -/
theorem fail_325CO0000000252_3eca174e : resolve T_132AC0000000048 ⟨[293,3], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16条1項: 「第五十六条」 → 民法 -/
theorem fail_325CO0000000252_fd04adf2 : resolve T_129AC0000000089 ⟨[56], none, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16条2項: 「第三十八条第一項」 → 民法 -/
theorem fail_325CO0000000252_90f06e64 : resolve T_129AC0000000089 ⟨[38], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16条2項: 「同条第二項」 → 民法 -/
theorem fail_325CO0000000252_d4082279 : resolve T_129AC0000000089 ⟨[38], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_8条5項: 「第七十二条」 → 民法 -/
theorem fail_325CO0000000252_757aad90 : resolve T_129AC0000000089 ⟨[72], none, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_8条5項: 「第四百二十五条」 → 商法 -/
theorem fail_325CO0000000252_f88ca36b : resolve T_132AC0000000048 ⟨[425], none, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_18条1項: 「第百二十五条第二項」 → 商法 -/
theorem fail_325CO0000000252_6639a6fe : resolve T_132AC0000000048 ⟨[125], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_18条1項: 「第四項」 → 商法 -/
theorem fail_325CO0000000252_39575169 : resolve T_132AC0000000048 ⟨[125], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_19条1項: 「第八十条第一項」 → 商法 -/
theorem fail_325CO0000000252_b91ecaae : resolve T_132AC0000000048 ⟨[80], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_19条1項: 「第百四十七条」 → 商法 -/
theorem fail_325CO0000000252_52a2f566 : resolve T_132AC0000000048 ⟨[147], none, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_19条2項: 「第百四十五条第一項」 → 商法 -/
theorem fail_325CO0000000252_71d98335 : resolve T_132AC0000000048 ⟨[145], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_20条1項: 「同条第二項」 → 民法 -/
theorem fail_325CO0000000252_0238c327 : resolve T_129AC0000000089 ⟨[72], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 16_23条1項: 「第八十三条」 → 民法 -/
theorem fail_325CO0000000252_89177df9 : resolve T_129AC0000000089 ⟨[83], none, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 18条1項: 「第十七条第三項」 → ドイツ財産管理令 -/
theorem fail_325CO0000000252_97da3a3a : resolve T_325CO0000000252 ⟨[17], some 3, none⟩ = .missingPara := by decide +kernel
/-- ドイツ財産管理令 18条1項: 「同条第六項」 → ドイツ財産管理令 -/
theorem fail_325CO0000000252_59bdb48a : resolve T_325CO0000000252 ⟨[17], some 6, none⟩ = .missingPara := by decide +kernel
/-- ドイツ財産管理令 19条3項: 「同条第二項」 → 商法 -/
theorem fail_325CO0000000252_cabcdb54 : resolve T_132AC0000000048 ⟨[293,3], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- ドイツ財産管理令 22_2条1項: 「第二百九十三条ノ三」 → 商法 -/
theorem fail_325CO0000000252_b4290d0d : resolve T_132AC0000000048 ⟨[293,3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 建築基準法施行令 112条4項: 「第二項」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_99dd4ade : resolve T_325CO0000000338 ⟨[109,3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 建築基準法施行令 121条4項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_dc943643 : resolve T_325CO0000000338 ⟨[121], some 4, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130条1項: 「第十五項」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_14e125b3 : resolve T_325CO0000000338 ⟨[130], some 15, none⟩ = .missingPara := by decide +kernel
/-- 建築基準法施行令 130条1項: 「第十七項」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_56c57718 : resolve T_325CO0000000338 ⟨[130], some 17, none⟩ = .missingPara := by decide +kernel
/-- 建築基準法施行令 130条2項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_ea1eba77 : resolve T_325CO0000000338 ⟨[130], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_2_3条2項: 「前項第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_cb140f03 : resolve T_325CO0000000338 ⟨[130,2,3], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_2_3条2項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_b3ac4232 : resolve T_325CO0000000338 ⟨[130,2,3], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_4条1項: 「第九号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_9d1d4265 : resolve T_325CO0000000338 ⟨[130,4], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_5条1項: 「第十号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_76c8c706 : resolve T_325CO0000000338 ⟨[130,5], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_5条1項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_98992737 : resolve T_325CO0000000338 ⟨[130,5], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_5_3条1項: 「第五号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_f65fb1f5 : resolve T_325CO0000000338 ⟨[130,5,3], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_5_4条1項: 「第七号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_da85f277 : resolve T_325CO0000000338 ⟨[130,5,4], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_5_4条1項: 「第九号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_97cf877a : resolve T_325CO0000000338 ⟨[130,5,4], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_5_5条1項: 「第八号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_7087e35c : resolve T_325CO0000000338 ⟨[130,5,5], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_6条1項: 「第二号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_9fc78a3a : resolve T_325CO0000000338 ⟨[130,6], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_6条1項: 「第三号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_7a17a300 : resolve T_325CO0000000338 ⟨[130,6], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_6_2条1項: 「第三号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_c826d537 : resolve T_325CO0000000338 ⟨[130,6,2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_6_2条1項: 「第七号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_c7f85d5d : resolve T_325CO0000000338 ⟨[130,6,2], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_7条1項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_c5553d56 : resolve T_325CO0000000338 ⟨[130,7], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_7_3条1項: 「第三号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_841e8fd0 : resolve T_325CO0000000338 ⟨[130,7,3], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_7_3条1項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_982f25c1 : resolve T_325CO0000000338 ⟨[130,7,3], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_8条1項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_3f2299e7 : resolve T_325CO0000000338 ⟨[130,8], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_8_2条1項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_b9a4ff3b : resolve T_325CO0000000338 ⟨[130,8,2], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_8_2条1項: 「第七号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_3091c239 : resolve T_325CO0000000338 ⟨[130,8,2], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_8_2条2項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_adcf19ec : resolve T_325CO0000000338 ⟨[130,8,2], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_8_3条1項: 「第三号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_0ba1ba90 : resolve T_325CO0000000338 ⟨[130,8,3], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9条1項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_8ab3c443 : resolve T_325CO0000000338 ⟨[130,9], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9条1項: 「第二号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_3afb284f : resolve T_325CO0000000338 ⟨[130,9], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9_2条1項: 「第五号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_328dcbcc : resolve T_325CO0000000338 ⟨[130,9,2], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9_2条1項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_ba454be6 : resolve T_325CO0000000338 ⟨[130,9,2], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9_3条1項: 「第二号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_8f472612 : resolve T_325CO0000000338 ⟨[130,9,3], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9_4条1項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_3283842a : resolve T_325CO0000000338 ⟨[130,9,4], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9_5条1項: 「第三号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_3ea3f39c : resolve T_325CO0000000338 ⟨[130,9,5], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 130_9_6条1項: 「第三号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_3a0ee4c9 : resolve T_325CO0000000338 ⟨[130,9,6], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 137_19条2項: 「第六号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_6f442f5b : resolve T_325CO0000000338 ⟨[137,19], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 137_19条2項: 「第四号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_4b0847ac : resolve T_325CO0000000338 ⟨[137,19], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 137_19条2項: 「第五号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_e89ad9f2 : resolve T_325CO0000000338 ⟨[137,19], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 建築基準法施行令 144_2_3条1項: 「第一項第一号」 → 建築基準法施行令 -/
theorem fail_325CO0000000338_aae3311b : resolve T_325CO0000000338 ⟨[130,2,3], some 1, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw