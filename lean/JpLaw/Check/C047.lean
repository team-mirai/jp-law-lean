import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D005
import JpLaw.Data.D006
import JpLaw.Data.D007
import JpLaw.Data.D009
import JpLaw.Data.D010
import JpLaw.Data.D011
import JpLaw.Data.D012
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D017
import JpLaw.Data.D018
import JpLaw.Data.D019
import JpLaw.Data.D020
import JpLaw.Data.D021
import JpLaw.Data.D022
import JpLaw.Data.D023
import JpLaw.Data.D034
import JpLaw.Data.D035
import JpLaw.Data.D040
import JpLaw.Data.D053
import JpLaw.Data.D068
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 沖縄の復帰に伴う国税関係法令の適用の特別措置等に関する省令 16_2条1項: 「同条第一項第十号」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_347M50000040042_fa7a5684 : resolve T_346AC0000000129 ⟨[80], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 沖繩の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する省令 7条1項: 「第六十四条第一項」 → 公認会計士法 -/
theorem fail_347M50000040044_cb49d3e4 : resolve T_323AC0000000103 ⟨[64], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖繩の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する省令 7条1項: 「第四十五条第二号」 → 沖縄の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000040044_60eca074 : resolve T_347CO0000000150 ⟨[45], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖繩の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する省令 7条1項: 「第三号」 → 沖縄の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000040044_fbfeeb32 : resolve T_347CO0000000150 ⟨[45], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 沖繩の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する省令 8条2項: 「第四十八条」 → 沖縄の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000040044_b52b4d22 : resolve T_347CO0000000150 ⟨[48], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖繩の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する省令 10条1項: 「第四十九条第四項」 → 沖縄の復帰に伴う国税関係以外の大蔵省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000040044_2e99d457 : resolve T_347CO0000000150 ⟨[49], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 1条7項: 「第六十九条の二」 → 学校教育法 -/
theorem fail_347M50000080028_b3902d03 : resolve T_322AC0000000026 ⟨[69,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 6条2項: 「附則第五項」 → 学校図書館司書教諭講習規程 -/
theorem fail_347M50000080028_85bbe2b5 : resolve S_329M50000080021 ⟨[0], some 5, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 8条2項: 「第五条の二」 → 学校給食法 -/
theorem fail_347M50000080028_1aaa9436 : resolve T_329AC0000000160 ⟨[5,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 11条1項: 「第六条」 → 就学困難な児童及び生徒に係る就学奨励についての国の援助に関する法律施行令 -/
theorem fail_347M50000080028_333f9b88 : resolve T_331CO0000000087 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 15条1項: 「第二条第二号」 → 図書館法施行規則 -/
theorem fail_347M50000080028_70165876 : resolve T_325M50000080027 ⟨[2], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 17条1項: 「第七条第二項」 → 学校給食法 -/
theorem fail_347M50000080028_d17e62d1 : resolve T_329AC0000000160 ⟨[7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 19条1項: 「第九条第三項」 → 学校保健安全法施行令 -/
theorem fail_347M50000080028_d0214504 : resolve T_333CO0000000174 ⟨[9], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 21条1項: 「附則第二項」 → 学校法人会計基準 -/
theorem fail_347M50000080028_90f53ac4 : resolve S_346M50000080018 ⟨[0], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う文部省関係省令の適用の特別措置等に関する省令 22条1項: 「第七条の三第一項」 → 私立学校法施行規則 -/
theorem fail_347M50000080028_bcf02b38 : resolve T_325M50000080012 ⟨[7,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う厚生省関係の特例に関する省令 4条2項: 「附則第三項」 → 沖縄の復帰に伴う厚生省関係の特例に関する省令 -/
theorem fail_347M50000100022_ff473e21 : resolve S_347M50000100022 ⟨[0], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う厚生省関係の特例に関する省令 10条1項: 「第五号」 → 医師法施行規則 -/
theorem fail_347M50000100022_b1f6ec37 : resolve T_323M40000100047 ⟨[13], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う厚生省関係の特例に関する省令 11条1項: 「第五号」 → 歯科医師法施行規則 -/
theorem fail_347M50000100022_774e4e30 : resolve T_323M40000100048 ⟨[13], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う厚生省関係の特例に関する省令 13条2項: 「第二条の五第二項」 → 医療法施行規則 -/
theorem fail_347M50000100022_a126958f : resolve T_323M40000100050 ⟨[2,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う厚生省関係の特例に関する省令 18条8項: 「第十九条の四」 → 歯科医師法施行規則 -/
theorem fail_347M50000100022_88d01fe6 : resolve T_323M40000100048 ⟨[19,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 2条2項: 「第三十三条第一項」 → 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 -/
theorem fail_347M50000400050_87740244 : resolve T_347M50000400050 ⟨[33], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条1項: 「第六十七条第四号の二」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_2f3a5ccb : resolve T_341M50000400052 ⟨[67], none, some [4,2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条1項: 「第六号」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_7c9f971a : resolve T_341M50000400052 ⟨[67], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条1項: 「第七十五条第一項第四号の二」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_8c5eaa9e : resolve T_341M50000400052 ⟨[75], some 1, some [4,2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条1項: 「第八十三条第二号の二」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_a5344768 : resolve T_341M50000400052 ⟨[83], none, some [2,2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条2項: 「第六十七条第四号」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_4ba39807 : resolve T_341M50000400052 ⟨[67], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条2項: 「第五号」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_31f061b4 : resolve T_341M50000400052 ⟨[67], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条2項: 「第六十九条第四号」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_d8547419 : resolve T_341M50000400052 ⟨[69], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条2項: 「第五号」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_4dd9e9b9 : resolve T_341M50000400052 ⟨[69], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 10条2項: 「第七十条第五号」 → 液化石油ガス保安規則 -/
theorem fail_347M50000400050_0c855bca : resolve T_341M50000400052 ⟨[70], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条1項: 「第七十条第二号の三」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_262eb935 : resolve T_341M50000400053 ⟨[70], none, some [2,3]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条1項: 「第七十一条第五号」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_76e9c866 : resolve T_341M50000400053 ⟨[71], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条1項: 「第七十一条第六号」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_c422318f : resolve T_341M50000400053 ⟨[71], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条1項: 「第七十一条第一号の三」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_ed4cfa41 : resolve T_341M50000400053 ⟨[71], none, some [1,3]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条1項: 「第七十八条第一項第九号の二」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_01e8ee88 : resolve T_341M50000400053 ⟨[78], some 1, some [9,2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条1項: 「第八十六条第三号の二」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_8edeb3e7 : resolve T_341M50000400053 ⟨[86], none, some [3,2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条3項: 「第七十一条第四号」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_a83fea01 : resolve T_341M50000400053 ⟨[71], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 11条3項: 「第七十三条第四号」 → 一般高圧ガス保安規則 -/
theorem fail_347M50000400050_6d97e05d : resolve T_341M50000400053 ⟨[73], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 14条1項: 「第十二条」 → 液化石油ガスの保安の確保及び取引の適正化に関する法律 -/
theorem fail_347M50000400050_79237032 : resolve T_342AC0000000149 ⟨[12], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う公害保安関係法令の適用の特別措置等に関する省令 15条1項: 「第五条第一号」 → 液化石油ガスの保安の確保及び取引の適正化に関する法律 -/
theorem fail_347M50000400050_cf0e6148 : resolve T_342AC0000000149 ⟨[5], none, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条1項: 「第三十七条の三第一項」 → ガス事業法 -/
theorem fail_347M50000400055_cff3d768 : resolve T_329AC0000000051 ⟨[37,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条1項: 「第五十七条第二項第三号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_9af3cbae : resolve T_345M50000400097 ⟨[57], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条2項: 「第十六条第八号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_68c9b989 : resolve T_345M50000400097 ⟨[16], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条2項: 「第十九条第一項第三号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_91083757 : resolve T_345M50000400097 ⟨[19], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条3項: 「第十九条第一項第一号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_630388cb : resolve T_345M50000400097 ⟨[19], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条3項: 「第二号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_ad0dd309 : resolve T_345M50000400097 ⟨[19], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 2条5項: 「第八十七条第四項」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_cbf80cf5 : resolve T_345M50000400097 ⟨[87], some 4, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条1項: 「第七十三条」 → 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 -/
theorem fail_347M50000400055_c3a97ce3 : resolve T_347M50000400055 ⟨[73], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条1項: 「第七十七条」 → 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 -/
theorem fail_347M50000400055_00378d5e : resolve T_347M50000400055 ⟨[77], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条1項: 「第七十八条」 → 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 -/
theorem fail_347M50000400055_92facbd7 : resolve T_347M50000400055 ⟨[78], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条2項: 「第六十九条」 → ガス工作物の技術上の基準を定める省令 -/
theorem fail_347M50000400055_e403a1df : resolve T_412M50000400111 ⟨[69], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条3項: 「第七十三条第一項」 → ガス工作物の技術上の基準を定める省令 -/
theorem fail_347M50000400055_0524caa6 : resolve T_412M50000400111 ⟨[73], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条3項: 「第十七条第十号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_0165cfeb : resolve T_345M50000400097 ⟨[17], none, some [10]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条4項: 「第七十三条第二項」 → ガス工作物の技術上の基準を定める省令 -/
theorem fail_347M50000400055_0c2bf8bf : resolve T_412M50000400111 ⟨[73], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 3条4項: 「第十七条第十一号」 → ガス事業法施行規則 -/
theorem fail_347M50000400055_11fddcbe : resolve T_345M50000400097 ⟨[17], none, some [11]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 4条1項: 「第三十八条第一号」 → 電気事業法施行規則 -/
theorem fail_347M50000400055_210cc7b5 : resolve T_407M50000400077 ⟨[38], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 4条1項: 「同条第二号」 → 電気事業法施行規則 -/
theorem fail_347M50000400055_6a1af6f6 : resolve T_407M50000400077 ⟨[38], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 4条2項: 「第四十六条第三項」 → 電気事業法 -/
theorem fail_347M50000400055_1f185df3 : resolve T_339AC0000000170 ⟨[46], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 7条3項: 「第七十四条第二項」 → 電気事業法 -/
theorem fail_347M50000400055_11af55e0 : resolve T_339AC0000000170 ⟨[74], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 7条5項: 「第十四条の二」 → 発電用火力設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_37713ced : resolve T_409M50000400051 ⟨[14,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 7条5項: 「第二十一条第二項」 → 発電用火力設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_1fd021c0 : resolve T_409M50000400051 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第四項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_792f7a68 : resolve T_409M50000400052 ⟨[23], some 4, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第四十一条第三項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_9452182e : resolve T_409M50000400052 ⟨[41], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百十一条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_0ad2332e : resolve T_409M50000400052 ⟨[111], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百十六条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_afb8ff2d : resolve T_409M50000400052 ⟨[116], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百十八条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_1df99955 : resolve T_409M50000400052 ⟨[118], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第二項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_60a3be4d : resolve T_409M50000400052 ⟨[118], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百三十三条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_6b4a2b4e : resolve T_409M50000400052 ⟨[133], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第三項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_db548d82 : resolve T_409M50000400052 ⟨[133], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第四項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_a139f855 : resolve T_409M50000400052 ⟨[133], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百三十四条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_1e016c60 : resolve T_409M50000400052 ⟨[134], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第三項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_e7db51fc : resolve T_409M50000400052 ⟨[134], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百三十六条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_d170c239 : resolve T_409M50000400052 ⟨[136], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第三項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_3bd068de : resolve T_409M50000400052 ⟨[136], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百三十八条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_f60c6a46 : resolve T_409M50000400052 ⟨[138], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第三項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_848956a5 : resolve T_409M50000400052 ⟨[138], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百三十九条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_3f9f4b30 : resolve T_409M50000400052 ⟨[139], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第二項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_3e5ed33d : resolve T_409M50000400052 ⟨[139], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百四十条」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_832845fe : resolve T_409M50000400052 ⟨[140], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公益事業関係法令の適用の特別措置等に関する省令 8条2項: 「第百六十二条第一項」 → 電気設備に関する技術基準を定める省令 -/
theorem fail_347M50000400055_bc1f5f61 : resolve T_409M50000400052 ⟨[162], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 1条2項: 「第三十三条の三」 → 海上運送法施行規則 -/
theorem fail_347M50000800030_2920deb1 : resolve T_324M50000800049 ⟨[33,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 1条2項: 「第二十四条第三項」 → 海上運送法 -/
theorem fail_347M50000800030_c8615e04 : resolve T_324AC0000000187 ⟨[24], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 1条2項: 「第三十三条の三」 → 沖縄の復帰に伴う運輸省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000800030_e4a5112a : resolve T_347CO0000000112 ⟨[33,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 1条5項: 「第二十一条の十四」 → 沖縄の復帰に伴う運輸省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000800030_e7e262fb : resolve T_347CO0000000112 ⟨[21,14], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 1条5項: 「第二十一条の十五」 → 沖縄の復帰に伴う運輸省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000800030_5e4bbc7e : resolve T_347CO0000000112 ⟨[21,15], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 5条4項: 「第九条第一項」 → 小型漁船の総トン数の測度に関する政令 -/
theorem fail_347M50000800030_6900897c : resolve T_328CO0000000259 ⟨[9], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 6条1項: 「第五条ノ二」 → 船舶安全法 -/
theorem fail_347M50000800030_e600e57b : resolve T_308AC0000000011 ⟨[5,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 17条4項: 「第十五条」 → 船員労働安全衛生規則 -/
theorem fail_347M50000800030_cc0bd4e7 : resolve T_339M50000800053 ⟨[15], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 21条1項: 「第七条第二項」 → 船員労働統計調査規則 -/
theorem fail_347M50000800030_8267019b : resolve T_332M50000800008 ⟨[7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 26条1項: 「第百二十七条」 → 道路運送法 -/
theorem fail_347M50000800030_4cf41c47 : resolve T_326AC0000000183 ⟨[127], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 35条12項: 「第四十条の二」 → 沖縄の復帰に伴う運輸省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000800030_b1c65c75 : resolve T_347CO0000000112 ⟨[40,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 35条12項: 「第六十一条」 → 沖縄の復帰に伴う運輸省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000800030_99ebf0d2 : resolve T_347CO0000000112 ⟨[61], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 35条12項: 「第六十三条の四第一項」 → 沖縄の復帰に伴う運輸省関係法令の適用の特別措置等に関する政令 -/
theorem fail_347M50000800030_5484bd28 : resolve T_347CO0000000112 ⟨[63,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 39条1項: 「第二条第三項」 → 自動車損害賠償保障法施行規則 -/
theorem fail_347M50000800030_22e702fc : resolve T_330M50000800066 ⟨[2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う運輸省令の適用の特別措置等に関する省令 39条1項: 「第八条の二第一項」 → 自動車損害賠償保障法 -/
theorem fail_347M50000800030_05ce325a : resolve T_330AC0000000097 ⟨[8,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う郵政省関係法令の適用の特別措置等に関する省令 2条1項: 「第八十四条」 → 沖縄の復帰に伴う郵政省関係法令の適用の特別措置等に関する省令 -/
theorem fail_347M50001000015_adf5a84e : resolve T_347M50001000015 ⟨[84], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う公務員等共済組合等の権利義務の承継等に関する命令 1条1項: 「第百五十一条第一項第三号」 → 地方公務員等共済組合法 -/
theorem fail_347M500010CA001_6ceec5d2 : resolve T_337AC0000000152 ⟨[151], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う公務員等共済組合等の権利義務の承継等に関する命令 1条1項: 「第百七十四条第一項」 → 地方公務員等共済組合法 -/
theorem fail_347M500010CA001_b4e857c1 : resolve T_337AC0000000152 ⟨[174], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 2条1項: 「第二条」 → 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_347M50002000009_4c3008cd : resolve T_344AC0000000085 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 4条1項: 「第三条」 → 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_347M50002000009_d227f65d : resolve T_344AC0000000085 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 5条1項: 「第六条」 → 労働保険の保険料の徴収等に関する法律 -/
theorem fail_347M50002000009_f85915ba : resolve T_344AC0000000084 ⟨[6], none, none⟩ = .deletedArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 10条1項: 「第十七条の二」 → 保険法 -/
theorem fail_347M50002000009_b20c7c8e : resolve T_420AC0000000056 ⟨[17,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 10条1項: 「同条第一項」 → 保険法 -/
theorem fail_347M50002000009_02cba4d9 : resolve T_420AC0000000056 ⟨[17,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 10条2項: 「第十七条の二第二項」 → 保険法 -/
theorem fail_347M50002000009_7cf22a63 : resolve T_420AC0000000056 ⟨[17,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う労働省令の整備等に関する省令 16条2項: 「第三十二条」 → 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_347M50002000009_1803299d : resolve T_344AC0000000085 ⟨[32], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 6条1項: 「第四十八条の七第一項」 → 労働者災害補償保険法 -/
theorem fail_347M50002000018_eed60e6d : resolve T_322AC0000000050 ⟨[48,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 15条1項: 「第八条第五号」 → 労働基準法 -/
theorem fail_347M50002000018_578d2a04 : resolve T_322AC0000000049 ⟨[8], none, some [5]⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 17条1項: 「第五十五条第二号」 → 労働基準法施行規則 -/
theorem fail_347M50002000018_0bb982b9 : resolve T_322M40000100023 ⟨[55], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 20条1項: 「第六条第五号」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_f2f06524 : resolve T_347M50002000018 ⟨[6], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 20条1項: 「第六十四条の三第一項第二号」 → 労働基準法 -/
theorem fail_347M50002000018_76f83384 : resolve T_322AC0000000049 ⟨[64,3], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 55条1項: 「第二条」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_be9958c5 : resolve T_347M50002000018 ⟨[2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 66条1項: 「第二十九条」 → 労働基準法 -/
theorem fail_347M50002000018_6c733b07 : resolve T_322AC0000000049 ⟨[29], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 66条1項: 「第八条第四号」 → 最低賃金法 -/
theorem fail_347M50002000018_68587b2a : resolve T_334AC0000000137 ⟨[8], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 67条1項: 「第七条の四第一項」 → 駐留軍関係離職者等臨時措置法施行令 -/
theorem fail_347M50002000018_98a3565c : resolve T_333CO0000000131 ⟨[7,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 67条2項: 「第七条の五第七項」 → 駐留軍関係離職者等臨時措置法施行令 -/
theorem fail_347M50002000018_a6074105 : resolve T_333CO0000000131 ⟨[7,5], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 71条1項: 「第百四十六条第一項」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_347M50002000018_5e3826fa : resolve T_346AC0000000129 ⟨[146], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 91条1項: 「第六十四条の二第一項第七号」 → 職業能力開発促進法施行規則 -/
theorem fail_347M50002000018_600de2af : resolve T_344M50002000024 ⟨[64,2], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 91条1項: 「第六十四条の三第一項第四号」 → 職業能力開発促進法施行規則 -/
theorem fail_347M50002000018_bcf73ea0 : resolve T_344M50002000024 ⟨[64,3], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 91条2項: 「第三十三条第十七号」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_3c2833c8 : resolve T_347M50002000018 ⟨[33], none, some [17]⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 91条2項: 「第四十三条第二項第十三号」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_38311635 : resolve T_347M50002000018 ⟨[43], some 2, some [13]⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 91条2項: 「第六十四条の三第二項第八号」 → 職業能力開発促進法施行規則 -/
theorem fail_347M50002000018_86dc7a27 : resolve T_344M50002000024 ⟨[64,3], some 2, some [8]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 93条1項: 「第三十一条第二項」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_8489cfee : resolve T_347M50002000018 ⟨[31], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 93条1項: 「第三十三条第三十七号」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_9e70f1bf : resolve T_347M50002000018 ⟨[33], none, some [37]⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 93条1項: 「第三十九条」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_23f9186d : resolve T_347M50002000018 ⟨[39], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 93条1項: 「第四十一条」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_8c3eb49a : resolve T_347M50002000018 ⟨[41], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 93条1項: 「第四十六条」 → 沖縄の復帰に伴う労働省令等の適用の特別措置等に関する省令 -/
theorem fail_347M50002000018_2efb3b9a : resolve T_347M50002000018 ⟨[46], none, none⟩ = .deletedArticle := by decide +kernel
/-- 労働安全衛生規則 18_7条1項: 「第一号の二」 → 労働安全衛生規則 -/
theorem fail_347M50002000032_498e2490 : resolve T_347M50002000032 ⟨[18,7], some 1, some [1,2]⟩ = .missingItem := by decide +kernel
/-- 労働安全衛生規則 64条1項: 「同条第二項」 → クレーン等安全規則 -/
theorem fail_347M50002000032_1918e3fc : resolve T_347M50002000034 ⟨[223], some 2, none⟩ = .missingPara := by decide +kernel
/-- クレーン等安全規則 99条1項: 「同条第四項」 → クレーン等安全規則 -/
theorem fail_347M50002000034_32a2fe2f : resolve T_347M50002000034 ⟨[96], some 4, none⟩ = .missingPara := by decide +kernel
/-- ゴンドラ安全規則 17条1項: 「第百三十条の五第一項」 → ゴンドラ安全規則 -/
theorem fail_347M50002000035_3c6f709d : resolve T_347M50002000035 ⟨[130,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 電離放射線障害防止規則 59_2条1項: 「第一号の二」 → 電離放射線障害防止規則 -/
theorem fail_347M50002000041_53a7564c : resolve T_347M50002000041 ⟨[57], none, some [1,2]⟩ = .missingItem := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 4条3項: 「第三十七条」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_7a936c6e : resolve T_347M50002000047 ⟨[37], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 4条3項: 「第三十八条」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_4dc4bf0b : resolve T_347M50002000047 ⟨[38], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 4条4項: 「第二百二十条」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_53c37145 : resolve T_347M50002000047 ⟨[220], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 6条1項: 「同条第二項」 → 労働安全衛生法施行令 -/
theorem fail_347M50002000047_79d3acd1 : resolve T_347CO0000000318 ⟨[20], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 7条1項: 「第五十条」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_34420f38 : resolve T_347M50002000047 ⟨[50], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 7条1項: 「第三百二十九条」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_c16ac976 : resolve T_347M50002000047 ⟨[329], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 7条2項: 「第五十条第一項」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_9a795703 : resolve T_347M50002000047 ⟨[50], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 7条3項: 「第三百九十三条」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_e06f93be : resolve T_347M50002000047 ⟨[393], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 7条6項: 「第四百五条第二項」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_e6a2e4d9 : resolve T_347M50002000047 ⟨[405], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 7条6項: 「同条第三項」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_d8db125c : resolve T_347M50002000047 ⟨[405], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 11条2項: 「第百五十七条第一項」 → 沖縄県の区域における労働安全衛生法及びこれに基づく命令の適用の特別措置等に関する省令 -/
theorem fail_347M50002000047_413262d4 : resolve T_347M50002000047 ⟨[157], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う建設省令の適用の特別措置等に関する省令 6条1項: 「同条第二号」 → 不動産の鑑定評価に関する法律施行規則 -/
theorem fail_347M50004000012_fc61c042 : resolve T_339M50004000009 ⟨[1], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う建設省令の適用の特別措置等に関する省令 6条1項: 「同条第四号」 → 不動産の鑑定評価に関する法律施行規則 -/
theorem fail_347M50004000012_037115cb : resolve T_339M50004000009 ⟨[1], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う建設省令の適用の特別措置等に関する省令 6条1項: 「同条第五号」 → 不動産の鑑定評価に関する法律施行規則 -/
theorem fail_347M50004000012_aa68e697 : resolve T_339M50004000009 ⟨[1], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う建設省令の適用の特別措置等に関する省令 6条1項: 「同条第六号」 → 不動産の鑑定評価に関する法律施行規則 -/
theorem fail_347M50004000012_36985f92 : resolve T_339M50004000009 ⟨[1], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う建設省令の適用の特別措置等に関する省令 6条2項: 「同条第七号」 → 不動産の鑑定評価に関する法律施行規則 -/
theorem fail_347M50004000012_964455b6 : resolve T_339M50004000009 ⟨[18], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 日本下水道事業団法施行規則 -条4項: 「第三条第二項」 → 日本下水道事業団法施行規則 -/
theorem fail_347M50004000028_5b22e334 : resolve T_347M50004000028 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 3条1項: 「第一条の二」 → 農薬取締法施行規則 -/
theorem fail_347M50010000030_bd8d3dbe : resolve T_326M50010000021 ⟨[1,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 10条1項: 「第百六条」 → 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 -/
theorem fail_347M50010000030_91701158 : resolve T_347M50010000030 ⟨[106], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 10条3項: 「第二十一条第二項」 → 土地改良法施行規則 -/
theorem fail_347M50010000030_1fa3d4df : resolve T_324M50010000075 ⟨[21], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 35条1項: 「第二十二条の二」 → 森林法施行規則 -/
theorem fail_347M50010000030_e2682073 : resolve T_326M50010000054 ⟨[22,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 37条1項: 「第十四条の二」 → 漁業法施行規則 -/
theorem fail_347M50010000030_2e570e79 : resolve T_502M60000200047 ⟨[14,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 37条1項: 「第五十二条第六項」 → 漁業法 -/
theorem fail_347M50010000030_f3160fea : resolve T_324AC0000000267 ⟨[52], some 6, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う農林水産省令の適用の特別措置等に関する省令 39条1項: 「第三十二条」 → 漁船損害等補償法施行規則 -/
theorem fail_347M50010000030_a4e942fb : resolve T_327M50010000018 ⟨[32], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う漁船特殊規則及び漁船特殊規程の適用の特別措置に関する省令 2条5項: 「附則第五項」 → 沖縄の復帰に伴う漁船特殊規則及び漁船特殊規程の適用の特別措置に関する省令 -/
theorem fail_347M50010800002_b5803e94 : resolve S_347M50010800002 ⟨[0], some 5, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う漁船特殊規則及び漁船特殊規程の適用の特別措置に関する省令 2条5項: 「第十項」 → 沖縄の復帰に伴う漁船特殊規則及び漁船特殊規程の適用の特別措置に関する省令 -/
theorem fail_347M50010800002_e861f953 : resolve S_347M50010800002 ⟨[0], some 10, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う漁船特殊規則及び漁船特殊規程の適用の特別措置に関する省令 2条5項: 「第十二項」 → 沖縄の復帰に伴う漁船特殊規則及び漁船特殊規程の適用の特別措置に関する省令 -/
theorem fail_347M50010800002_2f4ceadc : resolve S_347M50010800002 ⟨[0], some 12, none⟩ = .missingPara := by decide +kernel

end JpLaw