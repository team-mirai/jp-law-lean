import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D004
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 弁護士法 90条1項: 「第八十条」 → 弁護士法 -/
theorem fail_324AC1000000205_6179c643 : resolve T_324AC1000000205 ⟨[80], none, none⟩ = .missingArticle := by decide +kernel
/-- 水産業協同組合法の施行等に関する政令 1条1項: 「第二条」 → 水産業協同組合法の施行等に関する政令 -/
theorem fail_324CO0000000047_b2183e27 : resolve T_324CO0000000047 ⟨[2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 水産業協同組合法の施行等に関する政令 10条1項: 「第五条」 → 水産業協同組合法の施行等に関する政令 -/
theorem fail_324CO0000000047_aa5cafe3 : resolve T_324CO0000000047 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 水産業協同組合法の施行等に関する政令 10条1項: 「第六条」 → 水産業協同組合法の施行等に関する政令 -/
theorem fail_324CO0000000047_641d687d : resolve T_324CO0000000047 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 5条7項: 「第五十七条」 → 民法施行法 -/
theorem fail_324CO0000000291_7b51ac51 : resolve T_131AC0000000011 ⟨[57], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 5条7項: 「第二百三十条」 → 商法 -/
theorem fail_324CO0000000291_c0d26808 : resolve T_132AC0000000048 ⟨[230], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 17条1項: 「第百六十六条第一項第一号」 → 商法 -/
theorem fail_324CO0000000291_f8e93bb2 : resolve T_132AC0000000048 ⟨[166], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 17条1項: 「第四号」 → 商法 -/
theorem fail_324CO0000000291_e9b0160a : resolve T_132AC0000000048 ⟨[166], some 1, some [4]⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百六十五条」 → 商法 -/
theorem fail_324CO0000000291_e2e66220 : resolve T_132AC0000000048 ⟨[165], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百六十八条第一項第五号」 → 商法 -/
theorem fail_324CO0000000291_84e45d8a : resolve T_132AC0000000048 ⟨[168], some 1, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第六号」 → 商法 -/
theorem fail_324CO0000000291_16947b60 : resolve T_132AC0000000048 ⟨[168], some 1, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「同条第二項」 → 商法 -/
theorem fail_324CO0000000291_acf86d53 : resolve T_132AC0000000048 ⟨[168], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百七十三条」 → 商法 -/
theorem fail_324CO0000000291_131ed312 : resolve T_132AC0000000048 ⟨[173], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百八十一条」 → 商法 -/
theorem fail_324CO0000000291_aa774497 : resolve T_132AC0000000048 ⟨[181], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百八十四条第二項」 → 商法 -/
theorem fail_324CO0000000291_5183b37d : resolve T_132AC0000000048 ⟨[184], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百八十五条」 → 商法 -/
theorem fail_324CO0000000291_cefd1e28 : resolve T_132AC0000000048 ⟨[185], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第百八十七条」 → 商法 -/
theorem fail_324CO0000000291_00a9f3e4 : resolve T_132AC0000000048 ⟨[187], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第二百八十条ノ二第三号」 → 商法 -/
theorem fail_324CO0000000291_a4fb3d58 : resolve T_132AC0000000048 ⟨[280,2], none, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 25条3項: 「第二百八十条ノ八」 → 商法 -/
theorem fail_324CO0000000291_a5d0b6d3 : resolve T_132AC0000000048 ⟨[280,8], none, none⟩ = .deletedArticle := by decide +kernel
/-- 旧日本占領地域に本店を有する会社の本邦内にある財産の整理に関する政令 28_9条4項: 「第二百四条第二項」 → 商法 -/
theorem fail_324CO0000000291_c3826675 : resolve T_132AC0000000048 ⟨[204], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 土地改良法施行令 1_2条1項: 「第二条第二項第一号の二」 → 土地改良法 -/
theorem fail_324CO0000000295_eb8a9416 : resolve T_324AC0000000195 ⟨[2], some 2, some [1,2]⟩ = .missingItem := by decide +kernel
/-- 土地改良法施行令 48_13条1項: 「第三項」 → 土地改良法 -/
theorem fail_324CO0000000295_de01a65a : resolve T_324AC0000000195 ⟨[76], some 3, none⟩ = .missingPara := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 2条2項: 「第二百九十三条ノ二第一項」 → 商法 -/
theorem fail_324CO0000000310_d5b1b63c : resolve T_132AC0000000048 ⟨[293,2], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 2条2項: 「第二百九十三条ノ三第一項」 → 商法 -/
theorem fail_324CO0000000310_3eca174e : resolve T_132AC0000000048 ⟨[293,3], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 11条1項: 「第十条第一項」 → 連合国財産である株式の回復に関する政令 -/
theorem fail_324CO0000000310_111a9b84 : resolve T_324CO0000000310 ⟨[10], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 12条3項: 「同条第二項」 → 商法 -/
theorem fail_324CO0000000310_cabcdb54 : resolve T_132AC0000000048 ⟨[293,3], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 18条1項: 「第二百九十三条ノ三」 → 商法 -/
theorem fail_324CO0000000310_b4290d0d : resolve T_132AC0000000048 ⟨[293,3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 19条3項: 「第二百八十条ノ三」 → 商法 -/
theorem fail_324CO0000000310_2f3c10d2 : resolve T_132AC0000000048 ⟨[280,3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 19条4項: 「第二百八十条ノ二」 → 商法 -/
theorem fail_324CO0000000310_d6b8aa04 : resolve T_132AC0000000048 ⟨[280,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 19条4項: 「第二号」 → 連合国財産である株式の回復に関する政令 -/
theorem fail_324CO0000000310_6d4a84ed : resolve T_324CO0000000310 ⟨[19], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 19条4項: 「第三百四十二条第一項」 → 商法 -/
theorem fail_324CO0000000310_5f6803e8 : resolve T_132AC0000000048 ⟨[342], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 20_2条9項: 「第二号」 → 連合国財産である株式の回復に関する政令 -/
theorem fail_324CO0000000310_fcc15bed : resolve T_324CO0000000310 ⟨[20,2], some 9, some [2]⟩ = .missingItem := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 20_2条9項: 「第三百四十一条第一項」 → 連合国財産である株式の回復に関する政令 -/
theorem fail_324CO0000000310_daf4fedf : resolve T_324CO0000000310 ⟨[341], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 20_3条3項: 「第三百四十二条第一項」 → 連合国財産である株式の回復に関する政令 -/
theorem fail_324CO0000000310_4b4cfe2c : resolve T_324CO0000000310 ⟨[342], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 21条2項: 「第二百三十二条第一項」 → 商法 -/
theorem fail_324CO0000000310_12f203de : resolve T_132AC0000000048 ⟨[232], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 28条2項: 「第二百九条第一項」 → 商法 -/
theorem fail_324CO0000000310_9bd74a62 : resolve T_132AC0000000048 ⟨[209], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 28条2項: 「第二項」 → 商法 -/
theorem fail_324CO0000000310_96bd8899 : resolve T_132AC0000000048 ⟨[209], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 連合国財産である株式の回復に関する政令 29条1項: 「第二十五条」 → 連合国財産である株式の回復に関する政令 -/
theorem fail_324CO0000000310_ffa58bf3 : resolve T_324CO0000000310 ⟨[25], none, none⟩ = .deletedArticle := by decide +kernel
/-- 閉鎖機関の残余財産の処分の特例に関する省令 4条1項: 「第二百二十二条第一項」 → 商法 -/
theorem fail_324M40000040025_44a399da : resolve T_132AC0000000048 ⟨[222], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 公証人法施行規則 46条1項: 「第千二百六十七号」 → 公証人法施行規則 -/
theorem fail_324M50000001009_f15272e9 : resolve T_324M50000001009 ⟨[46], some 1, some [1267]⟩ = .missingItem := by decide +kernel
/-- 公証人法施行規則 46条1項: 「第千七百十八号」 → 公証人法施行規則 -/
theorem fail_324M50000001009_a66d6216 : resolve T_324M50000001009 ⟨[46], some 1, some [1718]⟩ = .missingItem := by decide +kernel

end JpLaw