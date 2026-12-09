import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D005
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D018
import JpLaw.Data.D020
import JpLaw.Data.D028
import JpLaw.Data.D035
import JpLaw.Data.D036
import JpLaw.Data.D038
import JpLaw.Data.D051
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 労働基準法の一部を改正する法律の施行に伴う年次有給休暇に関する経過措置に関する政令 -条1項: 「第百三十五条第一項」 → 労働基準法 -/
theorem fail_411CO0000000015_622d5697 : resolve T_322AC0000000049 ⟨[135], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 労働基準法の一部を改正する法律の施行に伴う年次有給休暇に関する経過措置に関する政令 -条1項: 「第二項」 → 労働基準法 -/
theorem fail_411CO0000000015_7350d34f : resolve T_322AC0000000049 ⟨[135], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 職業能力開発短期大学校に関する経過措置に関する政令 -条1項: 「第十五条の六第一項第三号」 → 職業能力開発促進法 -/
theorem fail_411CO0000000103_a0d11f9e : resolve T_344AC0000000064 ⟨[15,6], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 職業能力開発短期大学校に関する経過措置に関する政令 -条1項: 「同項第二号」 → 職業能力開発促進法 -/
theorem fail_411CO0000000103_5a716323 : resolve T_344AC0000000064 ⟨[15,6], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 中小企業退職金共済法の一部を改正する法律の施行に伴う経過措置に関する政令 6条1項: 「第二十一条の二第一項」 → 中小企業退職金共済法 -/
theorem fail_411CO0000000105_08f1fcfb : resolve T_334AC0000000160 ⟨[21,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百十三条第二項」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_a3bcca4a : resolve T_410AC0000000117 ⟨[113], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百十七条第二項」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_6c47886e : resolve T_410AC0000000117 ⟨[117], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百三条第一項」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_766073d2 : resolve T_410AC0000000117 ⟨[103], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百十七条第二項第二号」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_d8f20c25 : resolve T_410AC0000000117 ⟨[117], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百二十九条第二項」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_5aaf396e : resolve T_410AC0000000117 ⟨[129], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百三十四条第二項」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_fd543ede : resolve T_410AC0000000117 ⟨[134], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百三十四条第二項第二号」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_06fdb913 : resolve T_410AC0000000117 ⟨[134], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 地球温暖化対策の推進に関する法律施行令 5条1項: 「第百四十三条第三項」 → 地球温暖化対策の推進に関する法律 -/
theorem fail_411CO0000000143_dc338fa1 : resolve T_410AC0000000117 ⟨[143], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 2条4項: 「第百七条第一項第一号」 → 法人税法施行令 -/
theorem fail_411CO0000000165_9156c7c2 : resolve T_340CO0000000097 ⟨[107], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 2条5項: 「第百六条第一項第一号」 → 法人税法施行令 -/
theorem fail_411CO0000000165_bf2298f7 : resolve T_340CO0000000097 ⟨[106], some 1, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 2条13項: 「第四十二条の五第一項」 → 租税特別措置法 -/
theorem fail_411CO0000000165_2063ba5b : resolve T_332AC0000000026 ⟨[42,5], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 2条13項: 「第四十五条の三第一項」 → 租税特別措置法 -/
theorem fail_411CO0000000165_d0e32071 : resolve T_332AC0000000026 ⟨[45,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 4条1項: 「第十二条第四項」 → 電気通信事業法 -/
theorem fail_411CO0000000165_359d5fb6 : resolve T_359AC0000000086 ⟨[12], some 4, none⟩ = .missingPara := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 4条1項: 「第十四条第四項」 → 電気通信事業法 -/
theorem fail_411CO0000000165_921c7ba6 : resolve T_359AC0000000086 ⟨[14], some 4, none⟩ = .missingPara := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 4条2項: 「第十二条第五項」 → 電気通信事業法 -/
theorem fail_411CO0000000165_9573d4c9 : resolve T_359AC0000000086 ⟨[12], some 5, none⟩ = .missingPara := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 4条7項: 「第三十八条の二第六項」 → 電気通信事業法 -/
theorem fail_411CO0000000165_8b18b173 : resolve T_359AC0000000086 ⟨[38,2], some 6, none⟩ = .missingPara := by decide +kernel
/-- 日本電信電話株式会社法の一部を改正する法律の施行に伴う経過措置及び関係政令の整備に関する政令 4条9項: 「第五十二条第一項第一号」 → 電気通信事業法 -/
theorem fail_411CO0000000165_71d4a4b6 : resolve T_359AC0000000086 ⟨[52], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 平成十一年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_411CO0000000169_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成十一年度における旧私立学校教職員共済組合法の規定による年金等の額の改定に関する政令 3条3項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_411CO0000000172_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 保護司会及び保護司会連合会に関する規則 1条1項: 「第八条の二第四号」 → 保護司法 -/
theorem fail_411M50000010002_20e751af : resolve T_325AC0000000204 ⟨[8,2], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 保護司会及び保護司会連合会に関する規則 2条1項: 「第八条の二」 → 保護司法 -/
theorem fail_411M50000010002_38bc6517 : resolve T_325AC0000000204 ⟨[8,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 保護司会及び保護司会連合会に関する規則 13条1項: 「第十四条第二項第四号」 → 保護司法 -/
theorem fail_411M50000010002_2910f591 : resolve T_325AC0000000204 ⟨[14], some 2, some [4]⟩ = .missingPara := by decide +kernel
/-- 金融業者の貸付業務のための社債の発行等に関する法律施行規則 13条1項: 「第十五条」 → 金融業者の貸付業務のための社債の発行等に関する法律施行規則 -/
theorem fail_411M50000042031_6d2f0232 : resolve T_411M50000042031 ⟨[15], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行規則 65_4条1項: 「第四号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_e060be6b : resolve T_411M50000100036 ⟨[65,4], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 71条3項: 「同項第三号」 → 指定居宅サービス等の事業の人員、設備及び運営に関する基準 -/
theorem fail_411M50000100036_e21177c3 : resolve T_411M50000100037 ⟨[214,2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 83_5条1項: 「第三百二十八条」 → 介護保険法 -/
theorem fail_411M50000100036_a3e248e1 : resolve T_409AC0000000123 ⟨[328], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行規則 90条3項: 「同項第三号」 → 指定介護予防サービス等の事業の人員、設備及び運営並びに指定介護予防サービス等に係る介護予防のための効果的な支援の方法に関する基準 -/
theorem fail_411M50000100036_5d446d90 : resolve T_418M60000100035 ⟨[292], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 131_4条3項: 「第三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_0ff4c39e : resolve T_411M50000100036 ⟨[131,4], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 131_4条3項: 「第十号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_1c6061bb : resolve T_411M50000100036 ⟨[131,4], some 2, some [10]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 131_5条3項: 「第三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_9b5c4c11 : resolve T_411M50000100036 ⟨[131,5], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 131_5条3項: 「第十三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_14c17d3a : resolve T_411M50000100036 ⟨[131,5], some 2, some [13]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 131_6条3項: 「第三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_3019c84f : resolve T_411M50000100036 ⟨[131,6], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 131_6条3項: 「第十三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_565a417a : resolve T_411M50000100036 ⟨[131,6], some 2, some [13]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 140_24条3項: 「第三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_a1370214 : resolve T_411M50000100036 ⟨[140,24], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 140_24条3項: 「第十号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_ecca46cf : resolve T_411M50000100036 ⟨[140,24], some 2, some [10]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 140_25条3項: 「第三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_5fff13d6 : resolve T_411M50000100036 ⟨[140,25], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 140_25条3項: 「第十三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_96ca9d22 : resolve T_411M50000100036 ⟨[140,25], some 2, some [13]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 140_26条3項: 「第三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_aa304b4b : resolve T_411M50000100036 ⟨[140,26], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 140_26条3項: 「第十三号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_f29326dd : resolve T_411M50000100036 ⟨[140,26], some 2, some [13]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 146条1項: 「第七十四条の三」 → 国家公務員共済組合法 -/
theorem fail_411M50000100036_0b34e13f : resolve T_333AC0000000128 ⟨[74,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行規則 146条1項: 「第七十六条の三」 → 地方公務員等共済組合法 -/
theorem fail_411M50000100036_71bd64db : resolve T_337AC0000000152 ⟨[76,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行規則 149_2条1項: 「第四項」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_b27142ef : resolve T_411M50000100036 ⟨[149,2], some 4, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行規則 157条1項: 「同条第二項」 → 介護保険法施行令 -/
theorem fail_411M50000100036_742f2edb : resolve T_410CO0000000412 ⟨[45,6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行規則 167_2条1項: 「第五十二条第二項」 → 介護保険法施行令 -/
theorem fail_411M50000100036_81b609e9 : resolve T_410CO0000000412 ⟨[52], some 2, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行規則 170_2条4項: 「第十三条第二項第三号」 → 介護保険法 -/
theorem fail_411M50000100036_438bf0d1 : resolve T_409AC0000000123 ⟨[13], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 1条1項: 「第百六十九条」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_970ac2ff : resolve T_411M50000100036 ⟨[169], none, none⟩ = .deletedArticle := by decide +kernel
/-- 介護保険法施行規則 3条2項: 「第六十七条第一項第二号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_4e2d8f4b : resolve T_411M50000100036 ⟨[67], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 3条2項: 「同条第二項」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_33b04d6f : resolve T_411M50000100036 ⟨[67], some 2, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行規則 3条2項: 「第八十六条第一項第二号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_b0e54071 : resolve T_411M50000100036 ⟨[86], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行規則 3条2項: 「同条第二項」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_98d58879 : resolve T_411M50000100036 ⟨[86], some 2, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行規則 7条1項: 「第百三十九条第五号」 → 介護保険法施行規則 -/
theorem fail_411M50000100036_6136b90e : resolve T_411M50000100036 ⟨[139], none, some [5]⟩ = .missingItem := by decide +kernel

end JpLaw