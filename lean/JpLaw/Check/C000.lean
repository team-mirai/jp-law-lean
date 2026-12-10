import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D027
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 砂防法施行規程 3条1項: 「第二項」 → 砂防法施行規程 -/
theorem fail_130IO0000000382_43f5538e : resolve T_130IO0000000382 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 民法施行法 80条2項: 「第九百十七条第二項」 → 民法 -/
theorem fail_131AC0000000011_852a107f : resolve T_129AC0000000089 ⟨[917], some 2, none⟩ = .missingPara := by decide +kernel
/-- 民法施行法 80条2項: 「第三項」 → 民法 -/
theorem fail_131AC0000000011_e678bc37 : resolve T_129AC0000000089 ⟨[917], some 3, none⟩ = .missingPara := by decide +kernel
/-- 民法施行法 93条1項: 「第千五十七条」 → 民法 -/
theorem fail_131AC0000000011_ee428abc : resolve T_129AC0000000089 ⟨[1057], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 93条1項: 「第千五十八条」 → 民法 -/
theorem fail_131AC0000000011_d0426d6a : resolve T_129AC0000000089 ⟨[1058], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百三十二条」 → 民法 -/
theorem fail_131AC0000000011_7eb2442f : resolve T_129AC0000000089 ⟨[1132], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百三十六条」 → 民法 -/
theorem fail_131AC0000000011_eb258c22 : resolve T_129AC0000000089 ⟨[1136], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百三十八条」 → 民法 -/
theorem fail_131AC0000000011_2fc3ae1d : resolve T_129AC0000000089 ⟨[1138], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百四十五条」 → 民法 -/
theorem fail_131AC0000000011_ab3c9536 : resolve T_129AC0000000089 ⟨[1145], none, none⟩ = .missingArticle := by decide +kernel
/-- 商法施行法 6条1項: 「第七条第二項」 → 商法 -/
theorem fail_132AC0000000049_3d7cb754 : resolve T_132AC0000000048 ⟨[7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 商法施行法 20条1項: 「第三十二条第三項」 → 商法 -/
theorem fail_132AC0000000049_58a645f5 : resolve T_132AC0000000048 ⟨[32], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 23条1項: 「第四十七条」 → 商法 -/
theorem fail_132AC0000000049_f995e094 : resolve T_132AC0000000048 ⟨[47], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 26条1項: 「第五十一条第二項」 → 商法 -/
theorem fail_132AC0000000049_a42cee16 : resolve T_132AC0000000048 ⟨[51], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 26条1項: 「第三項」 → 商法 -/
theorem fail_132AC0000000049_42987381 : resolve T_132AC0000000048 ⟨[51], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 28条1項: 「第六十条第二項」 → 商法 -/
theorem fail_132AC0000000049_26dd304a : resolve T_132AC0000000048 ⟨[60], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 28条1項: 「第三項」 → 商法 -/
theorem fail_132AC0000000049_5cd3554e : resolve T_132AC0000000048 ⟨[60], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 29条1項: 「第七十一条」 → 商法 -/
theorem fail_132AC0000000049_83bea95a : resolve T_132AC0000000048 ⟨[71], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 31条1項: 「第七十六条」 → 商法 -/
theorem fail_132AC0000000049_199205e4 : resolve T_132AC0000000048 ⟨[76], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 34条2項: 「第七十八条第二項」 → 商法 -/
theorem fail_132AC0000000049_07dcf372 : resolve T_132AC0000000048 ⟨[78], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 36条1項: 「第九十七条」 → 商法 -/
theorem fail_132AC0000000049_095402a8 : resolve T_132AC0000000048 ⟨[97], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 37条1項: 「第百三条」 → 商法 -/
theorem fail_132AC0000000049_855526d7 : resolve T_132AC0000000048 ⟨[103], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 41条1項: 「第七十八条」 → 商法 -/
theorem fail_132AC0000000049_87e97f5f : resolve T_132AC0000000048 ⟨[78], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 41条1項: 「第二項」 → 商法 -/
theorem fail_132AC0000000049_f17de253 : resolve T_132AC0000000048 ⟨[79], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 41条1項: 「第二百五十四条」 → 商法 -/
theorem fail_132AC0000000049_1e09cee5 : resolve T_132AC0000000048 ⟨[254], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 47条1項: 「第百三十条」 → 商法 -/
theorem fail_132AC0000000049_0b8870a9 : resolve T_132AC0000000048 ⟨[130], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 48条1項: 「第百六十三条第一項」 → 商法 -/
theorem fail_132AC0000000049_3636c434 : resolve T_132AC0000000048 ⟨[163], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 48条1項: 「第二項」 → 商法 -/
theorem fail_132AC0000000049_f5d5f160 : resolve T_132AC0000000048 ⟨[163], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 50条1項: 「第百四十一条第一項」 → 商法 -/
theorem fail_132AC0000000049_705a0626 : resolve T_132AC0000000048 ⟨[141], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 51条1項: 「第百二十条第一号」 → 商法 -/
theorem fail_132AC0000000049_5d38740c : resolve T_132AC0000000048 ⟨[120], none, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 51条1項: 「第七号」 → 商法 -/
theorem fail_132AC0000000049_2686e257 : resolve T_132AC0000000048 ⟨[120], none, some [7]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 55条1項: 「第百四十五条第二項」 → 商法 -/
theorem fail_132AC0000000049_88ddb44f : resolve T_132AC0000000048 ⟨[145], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 57条1項: 「第百四十八条」 → 商法 -/
theorem fail_132AC0000000049_6fa33420 : resolve T_132AC0000000048 ⟨[148], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 57条1項: 「第二百十八条」 → 商法 -/
theorem fail_132AC0000000049_14d2e81e : resolve T_132AC0000000048 ⟨[218], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 59条1項: 「第百五十三条第二項」 → 商法 -/
theorem fail_132AC0000000049_ac279f9d : resolve T_132AC0000000048 ⟨[153], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 59条1項: 「第四項」 → 商法 -/
theorem fail_132AC0000000049_91152224 : resolve T_132AC0000000048 ⟨[153], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 61条1項: 「第百六十二条」 → 商法 -/
theorem fail_132AC0000000049_e137aba4 : resolve T_132AC0000000048 ⟨[162], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 62条1項: 「第百六十三条」 → 商法 -/
theorem fail_132AC0000000049_ce9c63e0 : resolve T_132AC0000000048 ⟨[163], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 63条1項: 「第百六十七条」 → 商法 -/
theorem fail_132AC0000000049_af484b14 : resolve T_132AC0000000048 ⟨[167], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 70条1項: 「第百七十五条」 → 商法 -/
theorem fail_132AC0000000049_284104ad : resolve T_132AC0000000048 ⟨[175], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 74条1項: 「第百九十条」 → 商法 -/
theorem fail_132AC0000000049_33113965 : resolve T_132AC0000000048 ⟨[190], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 75条1項: 「第百九十六条」 → 商法 -/
theorem fail_132AC0000000049_ee465887 : resolve T_132AC0000000048 ⟨[196], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 78条1項: 「第二百四条第一項」 → 商法 -/
theorem fail_132AC0000000049_93e4e2b5 : resolve T_132AC0000000048 ⟨[204], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 79条1項: 「第百七十三条第三号」 → 商法 -/
theorem fail_132AC0000000049_8b608239 : resolve T_132AC0000000048 ⟨[173], none, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 79条1項: 「第六号」 → 商法 -/
theorem fail_132AC0000000049_05c2e292 : resolve T_132AC0000000048 ⟨[173], none, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 81条1項: 「第二百五条」 → 商法 -/
theorem fail_132AC0000000049_d6c0c3f2 : resolve T_132AC0000000048 ⟨[205], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 82条1項: 「第二百九条第二項」 → 商法 -/
theorem fail_132AC0000000049_96bd8899 : resolve T_132AC0000000048 ⟨[209], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 83条1項: 「第二百九条第四項」 → 商法 -/
theorem fail_132AC0000000049_63c73b80 : resolve T_132AC0000000048 ⟨[209], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 84条2項: 「第百二十八条」 → 商法 -/
theorem fail_132AC0000000049_f070cbd3 : resolve T_132AC0000000048 ⟨[128], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 90条1項: 「第三十三条」 → 商法施行法 -/
theorem fail_132AC0000000049_56d63015 : resolve T_132AC0000000049 ⟨[33], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 120条1項: 「第二百八十一条」 → 商法 -/
theorem fail_132AC0000000049_712d3e2f : resolve T_132AC0000000048 ⟨[281], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 121条1項: 「第二百九十九条」 → 商法 -/
theorem fail_132AC0000000049_92cfe767 : resolve T_132AC0000000048 ⟨[299], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 127条1項: 「第五百五十二条第三項」 → 商法 -/
theorem fail_132AC0000000049_4540f75b : resolve T_132AC0000000048 ⟨[552], some 3, none⟩ = .missingPara := by decide +kernel
/-- 商法施行法 129条1項: 「第五百六十八条」 → 商法 -/
theorem fail_132AC0000000049_132a34c9 : resolve T_132AC0000000048 ⟨[568], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 133条1項: 「第六百七十四条」 → 商法 -/
theorem fail_132AC0000000049_6b1ade3b : resolve T_132AC0000000048 ⟨[674], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 137条1項: 「第二条」 → 民法施行法 -/
theorem fail_132AC0000000049_1646f21e : resolve T_131AC0000000011 ⟨[2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 水難救護法 35_1条1項: 「第三百八十五条」 → 刑法 -/
theorem fail_132AC0000000095_a9029493 : resolve T_140AC0000000045 ⟨[385], none, none⟩ = .missingArticle := by decide +kernel
/-- 水難救護法 35_1条1項: 「第三百八十七条」 → 刑法 -/
theorem fail_132AC0000000095_09dfc40f : resolve T_140AC0000000045 ⟨[387], none, none⟩ = .missingArticle := by decide +kernel
/-- 船舶法施行細則 28条1項: 「同条第三項」 → 船舶法施行細則 -/
theorem fail_132M10001000024_4b5e8af6 : resolve T_132M10001000024 ⟨[25], some 3, none⟩ = .missingPara := by decide +kernel
/-- 水難救護法施行細則 2条1項: 「第十三条第一号」 → 船舶のトン数の測度に関する法律 -/
theorem fail_132M10001000035_873ee1c4 : resolve T_355AC0000000040 ⟨[13], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 水難救護法施行細則 3条1項: 「第二十四条第一項」 → 船舶のトン数の測度に関する法律 -/
theorem fail_132M10001000035_d74c1e08 : resolve T_355AC0000000040 ⟨[24], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 明治三十五年法律第十一号（警察署内ノ留置場ニ拘禁又ハ留置セラルル者ノ費用ニ関スル法律） -条1項: 「第一条」 → 明治三十五年法律第十一号（警察署内ノ留置場ニ拘禁又ハ留置セラルル者ノ費用ニ関スル法律） -/
theorem fail_135AC0000000011_b7fa067e : resolve T_135AC0000000011 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw