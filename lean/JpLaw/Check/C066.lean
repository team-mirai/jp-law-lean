import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D014
import JpLaw.Data.D032
import JpLaw.Data.D033
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 計量法施行規則 16条1項: 「第十三条第一号」 → 計量法施行令 -/
theorem fail_405M50000400069_397a26d5 : resolve T_405CO0000000329 ⟨[13], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 計量法施行規則 11条1項: 「第百二十三条第一項」 → 計量法施行規則 -/
theorem fail_405M50000400069_21f957bb : resolve T_405M50000400069 ⟨[123], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 計量法施行規則 11条1項: 「同条第二項」 → 計量法施行規則 -/
theorem fail_405M50000400069_742f69b0 : resolve T_405M50000400069 ⟨[123], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 64条1項: 「第十五条の三」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_af00392c : resolve T_405M50000400070 ⟨[15,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定計量器検定検査規則 13条1項: 「第九条第二項第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_4e350c11 : resolve T_405M50000400070 ⟨[9], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 特定計量器検定検査規則 13条1項: 「第七十五条第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_0e464026 : resolve T_405M50000400070 ⟨[75], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 13条2項: 「第七十五条第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_6e61b384 : resolve T_405M50000400070 ⟨[75], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 13条2項: 「同条第三号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_1ecf3a40 : resolve T_405M50000400070 ⟨[75], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 14条1項: 「第七十六条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_336aaf27 : resolve T_405M50000400070 ⟨[76], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 14条1項: 「第五項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_df639058 : resolve T_405M50000400070 ⟨[79], some 5, none⟩ = .missingPara := by decide +kernel
/-- 特定計量器検定検査規則 14条1項: 「第八十一条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_303e5ef9 : resolve T_405M50000400070 ⟨[81], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 14条1項: 「第八十三条第一項第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_a0b6b53e : resolve T_405M50000400070 ⟨[83], some 1, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 14条1項: 「第七号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_3b899a07 : resolve T_405M50000400070 ⟨[83], some 1, some [7]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 14条2項: 「第八十五条第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_6625a81d : resolve T_405M50000400070 ⟨[85], none, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 14条2項: 「第八十五条第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_afdd43a4 : resolve T_405M50000400070 ⟨[85], none, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 14条2項: 「第九十二条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_a5508395 : resolve T_405M50000400070 ⟨[92], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 16条1項: 「第百三条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_f9ddeab6 : resolve T_405M50000400070 ⟨[103], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 17条1項: 「第百一条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_15bf3464 : resolve T_405M50000400070 ⟨[101], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 18条1項: 「第百二条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_2fdbe884 : resolve T_405M50000400070 ⟨[102], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第四号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_8981bcd2 : resolve T_405M50000400070 ⟨[118], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第九号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_642bc740 : resolve T_405M50000400070 ⟨[118], none, some [9]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第百二十条第二項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_b2027200 : resolve T_405M50000400070 ⟨[120], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第百二十八条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_c8d4442a : resolve T_405M50000400070 ⟨[128], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第百二十九条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_08547689 : resolve T_405M50000400070 ⟨[129], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第百三十六条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_87b97785 : resolve T_405M50000400070 ⟨[136], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第百四十四条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_3f35120c : resolve T_405M50000400070 ⟨[144], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条1項: 「第百五十条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_adeae99e : resolve T_405M50000400070 ⟨[150], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 19条2項: 「第百十九条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_9cb986f6 : resolve T_405M50000400070 ⟨[119], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 21条1項: 「第二百一条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_81997cd5 : resolve T_405M50000400070 ⟨[201], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 21_2条1項: 「第百九十八条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_12788a58 : resolve T_405M50000400070 ⟨[198], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 21_2条1項: 「第二百条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_0034111e : resolve T_405M50000400070 ⟨[200], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 22条1項: 「第二百五条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_a950e971 : resolve T_405M50000400070 ⟨[205], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 22条4項: 「第二百八条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_ab6c7233 : resolve T_405M50000400070 ⟨[208], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 22条4項: 「第百二十条第一項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_c628d86a : resolve T_405M50000400070 ⟨[120], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 28条1項: 「第三百三条第四号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_9ae687f6 : resolve T_405M50000400070 ⟨[303], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 28条1項: 「第六号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_ee9de028 : resolve T_405M50000400070 ⟨[303], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 28条1項: 「第三百七条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_4db09fff : resolve T_405M50000400070 ⟨[307], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 28条1項: 「第三百十条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_2c85a846 : resolve T_405M50000400070 ⟨[310], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 28条1項: 「第三百十三条第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_d315edbb : resolve T_405M50000400070 ⟨[313], none, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 28条2項: 「第三百三条第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_812afd9c : resolve T_405M50000400070 ⟨[303], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 28条2項: 「第三百八条第二項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_ac0f0b7f : resolve T_405M50000400070 ⟨[308], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 30条1項: 「第三百三十二条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_695702eb : resolve T_405M50000400070 ⟨[332], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 31条1項: 「第三百三十三条第三項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_1f60e1c8 : resolve T_405M50000400070 ⟨[333], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「同条第二項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_ef27f5db : resolve T_405M50000400070 ⟨[357], some 2, none⟩ = .missingPara := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「第三百六十三条第三項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_699b8e88 : resolve T_405M50000400070 ⟨[363], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「第三百七十二条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_5cdf3922 : resolve T_405M50000400070 ⟨[372], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「第十号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_fd0aedbf : resolve T_405M50000400070 ⟨[357], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「第三百六十二条第一項第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_b44c66d9 : resolve T_405M50000400070 ⟨[362], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「第三号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_ea62cffa : resolve T_405M50000400070 ⟨[362], some 1, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 34条1項: 「第五号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_65ff1ab2 : resolve T_405M50000400070 ⟨[362], some 1, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 34条2項: 「第三百七十九条第五項第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_7a1de121 : resolve T_405M50000400070 ⟨[379], some 5, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 34条3項: 「第三百九十一条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_3d58b636 : resolve T_405M50000400070 ⟨[391], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 35条1項: 「第三百八十三条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_4e34b581 : resolve T_405M50000400070 ⟨[383], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 36条1項: 「第三百九十二条第八項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_774df766 : resolve T_405M50000400070 ⟨[392], some 8, none⟩ = .missingPara := by decide +kernel
/-- 特定計量器検定検査規則 37条1項: 「第三百九十七条第一項第三号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_1c02dee2 : resolve T_405M50000400070 ⟨[397], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 37条1項: 「第四百条第一項第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_6d39163b : resolve T_405M50000400070 ⟨[400], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 37条1項: 「第三号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_76ecbd22 : resolve T_405M50000400070 ⟨[400], some 1, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 37条1項: 「第五号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_c1f30d60 : resolve T_405M50000400070 ⟨[400], some 1, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 37条1項: 「第四百一条第三項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_bf9e66e5 : resolve T_405M50000400070 ⟨[401], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 37条1項: 「第四百四条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_50ccc276 : resolve T_405M50000400070 ⟨[404], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 37条2項: 「第四百二十九条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_f91cfae0 : resolve T_405M50000400070 ⟨[429], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 38条1項: 「第四百二十一条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_8a63190e : resolve T_405M50000400070 ⟨[421], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 39条1項: 「第四百四十一条第一項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_07f88b8c : resolve T_405M50000400070 ⟨[441], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 39条1項: 「同条第二項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_58a2154e : resolve T_405M50000400070 ⟨[441], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 39条1項: 「第四百四十二条第二項第一号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_6f780a79 : resolve T_405M50000400070 ⟨[442], some 2, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 39条1項: 「同項第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_721596a5 : resolve T_405M50000400070 ⟨[442], some 2, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 39条1項: 「第四百五十三条第一項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_d8d70e51 : resolve T_405M50000400070 ⟨[453], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 39条1項: 「第四百六十五条第一項第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_78e986c9 : resolve T_405M50000400070 ⟨[465], some 1, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第四百三十五条第三号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_44df1016 : resolve T_405M50000400070 ⟨[435], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第六号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_c8b38b0f : resolve T_405M50000400070 ⟨[435], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第八号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_f3513b35 : resolve T_405M50000400070 ⟨[435], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第九号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_edd449a3 : resolve T_405M50000400070 ⟨[435], none, some [9]⟩ = .missingItem := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第四百三十九条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_3152a8c4 : resolve T_405M50000400070 ⟨[439], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第四百四十五条第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_33899d68 : resolve T_405M50000400070 ⟨[445], none, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 40条2項: 「第四百四十六条第二号」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_a3a52f89 : resolve T_405M50000400070 ⟨[446], none, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 41条1項: 「第四百六十七条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_01935a8d : resolve T_405M50000400070 ⟨[467], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 43条1項: 「第四百六十八条第四項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_3a0c9944 : resolve T_405M50000400070 ⟨[468], some 4, none⟩ = .missingPara := by decide +kernel
/-- 特定計量器検定検査規則 43条2項: 「第四百六十九条第三項」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_b063e9eb : resolve T_405M50000400070 ⟨[469], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 46条1項: 「第五百二十六条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_0ebb5295 : resolve T_405M50000400070 ⟨[526], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 46条1項: 「第五百二十九条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_6d28497f : resolve T_405M50000400070 ⟨[529], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 46条1項: 「第五百三十条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_52f447c4 : resolve T_405M50000400070 ⟨[530], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 46条1項: 「第五百三十四条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_4a93e9d4 : resolve T_405M50000400070 ⟨[534], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定計量器検定検査規則 46条2項: 「第五百四十三条」 → 特定計量器検定検査規則 -/
theorem fail_405M50000400070_259e3d9c : resolve T_405M50000400070 ⟨[543], none, none⟩ = .deletedArticle := by decide +kernel
/-- 特定有害廃棄物等の輸出入等の規制に関する法律施行規則 9条1項: 「第三十二条の三第七項」 → 特定有害廃棄物等の輸出入等の規制に関する法律施行規則 -/
theorem fail_405M50000502001_d8ec51e7 : resolve T_405M50000502001 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 特定有害廃棄物等の輸出入等の規制に関する法律施行規則 9条1項: 「第三十二条の十一第一項」 → 特定有害廃棄物等の輸出入等の規制に関する法律施行規則 -/
theorem fail_405M50000502001_7032fcfc : resolve T_405M50000502001 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国際観光ホテル整備法施行規則 9条1項: 「第二十三条第二項」 → 国際観光ホテル整備法施行規則 -/
theorem fail_405M50000800003_084ba5d9 : resolve T_405M50000800003 ⟨[23], some 2, none⟩ = .missingPara := by decide +kernel
/-- 国際観光ホテル整備法施行規則 9条1項: 「第三項」 → 国際観光ホテル整備法施行規則 -/
theorem fail_405M50000800003_4c8eda20 : resolve T_405M50000800003 ⟨[23], some 3, none⟩ = .missingPara := by decide +kernel
/-- 平成六年度における財政運営のための国債整理基金に充てるべき資金の繰入れの特例等に関する法律 4条1項: 「第七十条ノ三第一項」 → 健康保険法 -/
theorem fail_406AC0000000043_92babfbf : resolve T_211AC0000000070 ⟨[70,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成六年度における財政運営のための国債整理基金に充てるべき資金の繰入れの特例等に関する法律 4条1項: 「第二項」 → 健康保険法 -/
theorem fail_406AC0000000043_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 原子爆弾被爆者に対する援護に関する法律 5条1項: 「第四条第二項」 → 原子爆弾被爆者に対する援護に関する法律 -/
theorem fail_406AC0000000117_61e091fa : resolve T_406AC0000000117 ⟨[4], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 平成六年度における財政運営のための国債整理基金に充てるべき資金の繰入れの特例等に関する法律等の規定による労働保険特別会計法第二十条の規定等の技術的読替えに関する政令 1条1項: 「前条」に対応する条項が無い -/
theorem noante_406CO0000000191_d57da1b1 : (artsBefore T_406CO0000000191 [1]).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 平成六年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の五」 → 国家公務員共済組合法施行令 -/
theorem fail_406CO0000000231_b1659af7 : resolve T_333CO0000000207 ⟨[11,7,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第五十八条第一項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_2ac6f6c9 : resolve T_322AC0000000050 ⟨[58], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第五十九条第二項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_f2403e9c : resolve T_322AC0000000050 ⟨[59], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第三項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_b14ae6ab : resolve T_322AC0000000050 ⟨[59], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十条の三第三項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_58f3e3a6 : resolve T_322AC0000000050 ⟨[60,3], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十二条第三項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_db8aa21c : resolve T_322AC0000000050 ⟨[62], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十条第二項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_2c5a100f : resolve T_322AC0000000050 ⟨[60], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第三項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_9debd031 : resolve T_322AC0000000050 ⟨[60], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十条の四第四項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_9d39339d : resolve T_322AC0000000050 ⟨[60,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十三条第三項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_84120f88 : resolve T_322AC0000000050 ⟨[63], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第四項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_3b0a6b2f : resolve T_322AC0000000050 ⟨[60], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十条の二第一項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_51b4e514 : resolve T_322AC0000000050 ⟨[60,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十条の四第三項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_45fbe43f : resolve T_322AC0000000050 ⟨[60,4], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十一条第一項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_0274f214 : resolve T_322AC0000000050 ⟨[61], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政手続法施行令 4条1項: 「第六十四条第二項」 → 労働者災害補償保険法 -/
theorem fail_406CO0000000265_30da6ad5 : resolve T_322AC0000000050 ⟨[64], some 2, none⟩ = .missingArticle := by decide +kernel

end JpLaw