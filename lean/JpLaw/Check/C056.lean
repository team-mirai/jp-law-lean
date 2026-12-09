import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D003
import JpLaw.Data.D008
import JpLaw.Data.D022
import JpLaw.Data.D027
import JpLaw.Data.D028
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 銀行法施行規則 13_4条1項: 「第百九十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_357M50000040010_0d1012a6 : resolve T_417AC0000000087 ⟨[199], none, none⟩ = .missingArticle := by decide +kernel
/-- 銀行法施行規則 34_2_44条1項: 「第五十条の二の十」 → 銀行法 -/
theorem fail_357M50000040010_ca7b26e7 : resolve T_356AC0000000059 ⟨[50,2,10], none, none⟩ = .missingArticle := by decide +kernel
/-- 銀行法施行規則 38_3条1項: 「第五十三条第五項」 → 銀行法施行規則 -/
theorem fail_357M50000040010_f046051c : resolve T_357M50000040010 ⟨[53], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 銀行法施行規則 38_4条1項: 「第五十三条第六項」 → 銀行法施行規則 -/
theorem fail_357M50000040010_30e7b753 : resolve T_357M50000040010 ⟨[53], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 長期信用銀行法施行規則 4_3条1項: 「第十三条の二第四項第六号」 → 長期信用銀行法 -/
theorem fail_357M50000040013_ea049764 : resolve T_327AC0000000187 ⟨[13,2], some 4, some [6]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 4_3条1項: 「第十三条の二第四項第七号」 → 長期信用銀行法 -/
theorem fail_357M50000040013_869accc6 : resolve T_327AC0000000187 ⟨[13,2], some 4, some [7]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 4_3条1項: 「第十三条の二第四項第八号」 → 長期信用銀行法 -/
theorem fail_357M50000040013_397f2bd8 : resolve T_327AC0000000187 ⟨[13,2], some 4, some [8]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 4_3条7項: 「第十三条の二第一項第十二号の二」 → 長期信用銀行法 -/
theorem fail_357M50000040013_55f41bd5 : resolve T_327AC0000000187 ⟨[13,2], some 1, some [12,2]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 4_3条14項: 「同項第十号」 → 金融商品取引法 -/
theorem fail_357M50000040013_c9254a0a : resolve T_323AC0000000025 ⟨[28], some 8, some [10]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 4_3条14項: 「第十二号の三」 → 長期信用銀行法 -/
theorem fail_357M50000040013_b15e63cd : resolve T_327AC0000000187 ⟨[13,2], some 1, some [12,3]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 5_6条5項: 「第十六条の四第一項第十一号の二」 → 長期信用銀行法 -/
theorem fail_357M50000040013_d48daad3 : resolve T_327AC0000000187 ⟨[16,4], some 1, some [11,2]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 5_6条12項: 「第十一号の三」 → 長期信用銀行法 -/
theorem fail_357M50000040013_61935c35 : resolve T_327AC0000000187 ⟨[16,4], some 1, some [11,3]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 15_2条2項: 「第五十二条の六十一第二項」 → 銀行法 -/
theorem fail_357M50000040013_2860bdfd : resolve T_356AC0000000059 ⟨[52,61], some 2, none⟩ = .missingPara := by decide +kernel
/-- 長期信用銀行法施行規則 25_2_14条1項: 「第五十条の二の十」 → 銀行法 -/
theorem fail_357M50000040013_ca7b26e7 : resolve T_356AC0000000059 ⟨[50,2,10], none, none⟩ = .missingArticle := by decide +kernel
/-- 長期信用銀行法施行規則 25_2_18条2項: 「第二十九条の四の二第十項」 → 金融商品取引法 -/
theorem fail_357M50000040013_5cf00cb5 : resolve T_323AC0000000025 ⟨[29,4,2], some 10, none⟩ = .missingPara := by decide +kernel
/-- 長期信用銀行法施行規則 25_2_18条2項: 「第二十九条の四の三第四項」 → 金融商品取引法 -/
theorem fail_357M50000040013_20a04109 : resolve T_323AC0000000025 ⟨[29,4,3], some 4, none⟩ = .missingPara := by decide +kernel
/-- 長期信用銀行法施行規則 25_12条2項: 「第五十二条の六十一第三項」 → 銀行法 -/
theorem fail_357M50000040013_75d8f987 : resolve T_356AC0000000059 ⟨[52,61], some 3, none⟩ = .missingPara := by decide +kernel
/-- 長期信用銀行法施行規則 26条1項: 「第十条第一項第四号」 → 長期信用銀行法施行規則 -/
theorem fail_357M50000040013_2c2c13de : resolve T_357M50000040013 ⟨[10], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行規則 26_2_6条1項: 「第三十七条の四第二項」 → 金融商品取引法 -/
theorem fail_357M50000040013_9010976a : resolve T_323AC0000000025 ⟨[37,4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 3条2項: 「同条第五項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_a11267f5 : resolve T_357M50000040015 ⟨[21], some 5, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 3条2項: 「第五十二条の五十一第二項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_15385149 : resolve T_357M50000040015 ⟨[52,51], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 信用金庫法施行規則 172_2条1項: 「第八十七条第三項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_2dde35ad : resolve T_357M50000040015 ⟨[87], some 3, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 172_2条1項: 「第八十九条第七項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_292fb869 : resolve T_357M50000040015 ⟨[89], some 7, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 172_2条1項: 「第八項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_bd9ded37 : resolve T_357M50000040015 ⟨[89], some 8, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 173条1項: 「第八十七条第四項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_e888d774 : resolve T_357M50000040015 ⟨[87], some 4, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 173条1項: 「第八十九条第九項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_f4fb7fc4 : resolve T_357M50000040015 ⟨[89], some 9, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行規則 173条1項: 「第十項」 → 信用金庫法施行規則 -/
theorem fail_357M50000040015_9d592d89 : resolve T_357M50000040015 ⟨[89], some 10, none⟩ = .missingPara := by decide +kernel
/-- 金融機関の信託業務の兼営等に関する法律施行規則 22条18項: 「同条第七号」 → 金融機関の信託業務の兼営等に関する法律施行規則 -/
theorem fail_357M50000040016_913f9487 : resolve T_357M50000040016 ⟨[31,26], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 労働金庫法施行規則 156条1項: 「第九十一条第三項」 → 労働金庫法施行規則 -/
theorem fail_357M50002040001_1c4a66b7 : resolve T_357M50002040001 ⟨[91], some 3, none⟩ = .missingPara := by decide +kernel
/-- 労働金庫法施行規則 156条1項: 「第九十四条第五項」 → 労働金庫法施行規則 -/
theorem fail_357M50002040001_707bcdf0 : resolve T_357M50002040001 ⟨[94], some 5, none⟩ = .missingPara := by decide +kernel
/-- 労働金庫法施行規則 156条1項: 「第六項」 → 労働金庫法施行規則 -/
theorem fail_357M50002040001_3a0c626a : resolve T_357M50002040001 ⟨[94], some 6, none⟩ = .missingPara := by decide +kernel
/-- 医学及び歯学の教育のための献体に関する法律 1344条1項: 「第七十一条」 → 医学及び歯学の教育のための献体に関する法律 -/
theorem fail_358AC1000000056_e4495eb8 : resolve T_358AC1000000056 ⟨[71], none, none⟩ = .missingArticle := by decide +kernel
/-- 医学及び歯学の教育のための献体に関する法律 1344条1項: 「第七十六条」 → 医学及び歯学の教育のための献体に関する法律 -/
theorem fail_358AC1000000056_c04b8a22 : resolve T_358AC1000000056 ⟨[76], none, none⟩ = .missingArticle := by decide +kernel
/-- 医学及び歯学の教育のための献体に関する法律 1344条1項: 「第千三百一条」 → 医学及び歯学の教育のための献体に関する法律 -/
theorem fail_358AC1000000056_7b97e562 : resolve T_358AC1000000056 ⟨[1301], none, none⟩ = .missingArticle := by decide +kernel
/-- 手形法第八十七条及び小切手法第七十五条の規定による休日を定める政令 -条1項: 「第八十七条」 → 手形法 -/
theorem fail_358CO0000000147_7eecf518 : resolve T_307AC0000000020 ⟨[87], none, none⟩ = .missingArticle := by decide +kernel
/-- 手形法第八十七条及び小切手法第七十五条の規定による休日を定める政令 -条1項: 「第七十五条」 → 小切手法 -/
theorem fail_358CO0000000147_e5a9bf2a : resolve T_308AC0000000057 ⟨[75], none, none⟩ = .missingArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める政令 -条1項: 「第八条」 → 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める政令 -/
theorem fail_358CO0000000184_2bf95cab : resolve T_358CO0000000184 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 警備業法施行規則 -条2項: 「第二十六条第二項」 → 警備業法施行規則 -/
theorem fail_358M50000002001_b84740b6 : resolve T_358M50000002001 ⟨[26], some 2, none⟩ = .missingPara := by decide +kernel
/-- 警備業法施行規則 -条4項: 「第三十五条第一号」 → 警備業法施行規則 -/
theorem fail_358M50000002001_81151c4c : resolve T_358M50000002001 ⟨[35], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 警備業法施行規則 -条4項: 「第二号」 → 警備業法施行規則 -/
theorem fail_358M50000002001_95e5b71a : resolve T_358M50000002001 ⟨[35], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 貸金業法施行規則 10_21条1項: 「第三十一条ノ六第一項」 → 船員保険法 -/
theorem fail_358M50000040040_d8ed166e : resolve T_314AC0000000073 ⟨[31,6], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 貸金業法施行規則 26_27条1項: 「第五条第二項第三号」 → 貸金業法施行規則 -/
theorem fail_358M50000040040_c9e702fa : resolve T_358M50000040040 ⟨[5], some 2, some [3]⟩ = .missingPara := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 8条4項: 「第六条第三項第二号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 -/
theorem fail_358M50000800038_7d941af3 : resolve T_358M50000800038 ⟨[6], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 10条1項: 「第一条の九第一項第五号」 → 海洋汚染等及び海上災害の防止に関する法律施行令 -/
theorem fail_358M50000800038_6dc0081d : resolve T_346CO0000000201 ⟨[1,9], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 35条4項: 「第一号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 -/
theorem fail_358M50000800038_46420de5 : resolve T_358M50000800038 ⟨[35], some 4, some [1]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 35条4項: 「第二号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 -/
theorem fail_358M50000800038_72be184c : resolve T_358M50000800038 ⟨[35], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -条1項: 「第三十八条」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_358M50000800039_da27cf93 : resolve T_358M50000800039 ⟨[38], none, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -条1項: 「第四十条」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_358M50000800039_a8cd0802 : resolve T_358M50000800039 ⟨[40], none, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 28_3条1項: 「第一号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 -/
theorem fail_358M50000800040_5885fe8a : resolve T_358M50000800040 ⟨[28,3], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 28_3条1項: 「第七号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 -/
theorem fail_358M50000800040_8cb8993e : resolve T_358M50000800040 ⟨[28,3], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 28_3条1項: 「第二号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 -/
theorem fail_358M50000800040_335ef0c9 : resolve T_358M50000800040 ⟨[28,3], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 28_3条1項: 「第八号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく事業場の認定に関する規則 -/
theorem fail_358M50000800040_17268fea : resolve T_358M50000800040 ⟨[28,3], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 電気通信事業法 104条7項: 「第二項」 → 電気通信事業法 -/
theorem fail_359AC0000000086_33b77708 : resolve T_359AC0000000086 ⟨[94], some 2, none⟩ = .missingPara := by decide +kernel
/-- 電気通信事業法 104条7項: 「第三項」 → 電気通信事業法 -/
theorem fail_359AC0000000086_bee54fc9 : resolve T_359AC0000000086 ⟨[94], some 3, none⟩ = .missingPara := by decide +kernel
/-- 電気通信事業法 9条1項: 「第百八条の二」 → 電気通信事業法 -/
theorem fail_359AC0000000086_8a7e0128 : resolve T_359AC0000000086 ⟨[108,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 電気通信事業法 9条2項: 「第五十四条第二項」 → 電気通信事業法 -/
theorem fail_359AC0000000086_092a31e0 : resolve T_359AC0000000086 ⟨[54], some 2, none⟩ = .missingPara := by decide +kernel
/-- 電気通信事業法 9条2項: 「第四十五条第三項第三号」 → 電気通信事業法 -/
theorem fail_359AC0000000086_68217a80 : resolve T_359AC0000000086 ⟨[45], some 3, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw