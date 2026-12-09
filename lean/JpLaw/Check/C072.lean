import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D004
import JpLaw.Data.D014
import JpLaw.Data.D020
import JpLaw.Data.D034
import JpLaw.Data.D036
import JpLaw.Data.D048
import JpLaw.Data.D062
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 種苗法 50条1項: 「第五条第四号」 → 民事訴訟法 -/
theorem fail_410AC0000000083_43039f16 : resolve T_408AC0000000109 ⟨[5], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 資産の流動化に関する法律 127_2条2項: 「同条第二項」 → 会社法 -/
theorem fail_410AC0000000105_4e65e22e : resolve T_417AC0000000086 ⟨[714,7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法の停止に関する法律 -条1項: 「附則第十条」 → 財政構造改革の推進に関する特別措置法の停止に関する法律 -/
theorem fail_410AC0000000150_267b895d : resolve S_410AC0000000150 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法の停止に関する法律 -条1項: 「第十三条」 → 財政構造改革の推進に関する特別措置法の停止に関する法律 -/
theorem fail_410AC0000000150_6ee9666e : resolve S_410AC0000000150 ⟨[13], none, none⟩ = .missingArticle := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法の停止に関する法律 -条1項: 「第十五条」 → 財政構造改革の推進に関する特別措置法の停止に関する法律 -/
theorem fail_410AC0000000150_e2b61d65 : resolve S_410AC0000000150 ⟨[15], none, none⟩ = .missingArticle := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法の停止に関する法律 -条1項: 「第十七条」 → 財政構造改革の推進に関する特別措置法の停止に関する法律 -/
theorem fail_410AC0000000150_9537be7d : resolve S_410AC0000000150 ⟨[17], none, none⟩ = .missingArticle := by decide +kernel
/-- 財政構造改革の推進に関する特別措置法の停止に関する法律 -条1項: 「第十九条」 → 財政構造改革の推進に関する特別措置法の停止に関する法律 -/
theorem fail_410AC0000000150_a54f19c0 : resolve S_410AC0000000150 ⟨[19], none, none⟩ = .missingArticle := by decide +kernel
/-- 土地の再評価に関する法律 3条1項: 「第二百八十五条」 → 商法 -/
theorem fail_410AC1000000034_5ad21c2b : resolve T_132AC0000000048 ⟨[285], none, none⟩ = .deletedArticle := by decide +kernel
/-- 土地の再評価に関する法律 8_2条3項: 「第二百十条ノ二」 → 商法 -/
theorem fail_410AC1000000034_3bf1cc0c : resolve T_132AC0000000048 ⟨[210,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- オウム真理教に係る破産手続における国の債権に関する特例に関する法律 2条1項: 「第三六九四号」 → オウム真理教に係る破産手続における国の債権に関する特例に関する法律 -/
theorem fail_410AC1000000045_acb5949e : resolve T_410AC1000000045 ⟨[2], some 1, some [3694]⟩ = .missingItem := by decide +kernel
/-- オウム真理教に係る破産手続における国の債権に関する特例に関する法律 2条1項: 「第一一号」 → オウム真理教に係る破産手続における国の債権に関する特例に関する法律 -/
theorem fail_410AC1000000045_257f7131 : resolve T_410AC1000000045 ⟨[2], some 1, some [11]⟩ = .missingItem := by decide +kernel
/-- 金融庁設置法 7条1項: 「第三十四条第二項」 → 金融庁設置法 -/
theorem fail_410AC1000000130_ebfd96d1 : resolve T_410AC1000000130 ⟨[34], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第二百四十七条」 → 商法 -/
theorem fail_410AC1000000132_356c8417 : resolve T_132AC0000000048 ⟨[247], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第二百八十条ノ十五」 → 商法 -/
theorem fail_410AC1000000132_927e359d : resolve T_132AC0000000048 ⟨[280,15], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第二百十一条第三項」 → 商法 -/
theorem fail_410AC1000000132_f6ad2c1c : resolve T_132AC0000000048 ⟨[211], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第三百六十三条」 → 商法 -/
theorem fail_410AC1000000132_58867ae3 : resolve T_132AC0000000048 ⟨[363], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第三百七十二条」 → 商法 -/
theorem fail_410AC1000000132_84596328 : resolve T_132AC0000000048 ⟨[372], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第三百七十四条ノ十二」 → 商法 -/
theorem fail_410AC1000000132_c8affe9e : resolve T_132AC0000000048 ⟨[374,12], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第三百七十四条ノ二十八第三項」 → 商法 -/
theorem fail_410AC1000000132_dfd64be9 : resolve T_132AC0000000048 ⟨[374,28], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第三百八十条」 → 商法 -/
theorem fail_410AC1000000132_0e35d34e : resolve T_132AC0000000048 ⟨[380], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第二百八十九条第四項」 → 商法 -/
theorem fail_410AC1000000132_71e1dad9 : resolve T_132AC0000000048 ⟨[289], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第五十七条第三項」 → 中小企業等協同組合法 -/
theorem fail_410AC1000000132_af65b206 : resolve T_324AC0000000181 ⟨[57], some 3, none⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第四百十五条」 → 商法 -/
theorem fail_410AC1000000132_d3ea264f : resolve T_132AC0000000048 ⟨[415], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条1項: 「第四百二十八条」 → 商法 -/
theorem fail_410AC1000000132_5032282f : resolve T_132AC0000000048 ⟨[428], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 11条5項: 「第四十四条第一項」 → 民法 -/
theorem fail_410AC1000000132_dc1ee2d8 : resolve T_129AC0000000089 ⟨[44], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百八十一条第一項」 → 商法 -/
theorem fail_410AC1000000132_1aff7976 : resolve T_132AC0000000048 ⟨[381], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百八十六条第一項」 → 商法 -/
theorem fail_410AC1000000132_ef0e0edd : resolve T_132AC0000000048 ⟨[386], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第六号」 → 商法 -/
theorem fail_410AC1000000132_0d2d2dd4 : resolve T_132AC0000000048 ⟨[386], some 1, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第九号」 → 商法 -/
theorem fail_410AC1000000132_7888392e : resolve T_132AC0000000048 ⟨[386], some 1, some [9]⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第二項」 → 商法 -/
theorem fail_410AC1000000132_d627ebee : resolve T_132AC0000000048 ⟨[386], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百八十七条第一項」 → 商法 -/
theorem fail_410AC1000000132_1033aa38 : resolve T_132AC0000000048 ⟨[387], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百八十八条」 → 商法 -/
theorem fail_410AC1000000132_c0720218 : resolve T_132AC0000000048 ⟨[388], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百九十一条」 → 商法 -/
theorem fail_410AC1000000132_41ed486c : resolve T_132AC0000000048 ⟨[391], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百九十七条」 → 商法 -/
theorem fail_410AC1000000132_b63972b0 : resolve T_132AC0000000048 ⟨[397], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第三百九十八条」 → 商法 -/
theorem fail_410AC1000000132_59abadb0 : resolve T_132AC0000000048 ⟨[398], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 20条1項: 「第六条の二第四項」 → 協同組合による金融事業に関する法律 -/
theorem fail_410AC1000000132_139a0f49 : resolve T_324AC0000000183 ⟨[6,2], some 4, none⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第二百十四条第一項」 → 商法 -/
theorem fail_410AC1000000132_8124c211 : resolve T_132AC0000000048 ⟨[214], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第二百四十五条第一項」 → 商法 -/
theorem fail_410AC1000000132_1a4465f5 : resolve T_132AC0000000048 ⟨[245], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第二百八十条ノ二第二項」 → 商法 -/
theorem fail_410AC1000000132_6198fc4e : resolve T_132AC0000000048 ⟨[280,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第三百四十六条」 → 商法 -/
theorem fail_410AC1000000132_1dcbc78e : resolve T_132AC0000000048 ⟨[346], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第三百七十五条第一項」 → 商法 -/
theorem fail_410AC1000000132_93761dc3 : resolve T_132AC0000000048 ⟨[375], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第三百四十三条」 → 商法 -/
theorem fail_410AC1000000132_849e552d : resolve T_132AC0000000048 ⟨[343], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第三百四十五条第二項」 → 商法 -/
theorem fail_410AC1000000132_b27e2ea7 : resolve T_132AC0000000048 ⟨[345], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第三百五十三条第五項」 → 商法 -/
theorem fail_410AC1000000132_2d4ead50 : resolve T_132AC0000000048 ⟨[353], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第三百六十五条第三項」 → 商法 -/
theorem fail_410AC1000000132_59c73098 : resolve T_132AC0000000048 ⟨[365], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第四百五条」 → 商法 -/
theorem fail_410AC1000000132_c29e8a5f : resolve T_132AC0000000048 ⟨[405], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第四百八条第四項」 → 商法 -/
theorem fail_410AC1000000132_57248c36 : resolve T_132AC0000000048 ⟨[408], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第七条第三項」 → 金融機関の合併及び転換に関する法律 -/
theorem fail_410AC1000000132_58538a2a : resolve T_343AC0000000086 ⟨[7], some 3, none⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第一号」 → 金融機関の合併及び転換に関する法律 -/
theorem fail_410AC1000000132_1047045d : resolve T_343AC0000000086 ⟨[7], some 3, some [1]⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条1項: 「第七条第六項」 → 金融機関の合併及び転換に関する法律 -/
theorem fail_410AC1000000132_0f423a69 : resolve T_343AC0000000086 ⟨[7], some 6, none⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条2項: 「第三百四十八条第一項」 → 商法 -/
theorem fail_410AC1000000132_65ac6a97 : resolve T_132AC0000000048 ⟨[348], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条2項: 「第三百五十三条第六項」 → 商法 -/
theorem fail_410AC1000000132_faac8108 : resolve T_132AC0000000048 ⟨[353], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条2項: 「第三百六十五条第二項」 → 商法 -/
theorem fail_410AC1000000132_4591b951 : resolve T_132AC0000000048 ⟨[365], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条2項: 「第四百八条第五項」 → 商法 -/
theorem fail_410AC1000000132_7bb83181 : resolve T_132AC0000000048 ⟨[408], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条2項: 「第七条第三項第二号」 → 金融機関の合併及び転換に関する法律 -/
theorem fail_410AC1000000132_708c1569 : resolve T_343AC0000000086 ⟨[7], some 3, some [2]⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 21条2項: 「同条第五項」 → 金融機関の合併及び転換に関する法律 -/
theorem fail_410AC1000000132_346c1925 : resolve T_343AC0000000086 ⟨[7], some 5, none⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条1項: 「第二百四十五条」 → 商法 -/
theorem fail_410AC1000000132_1000a33d : resolve T_132AC0000000048 ⟨[245], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条1項: 「第三百七十五条」 → 商法 -/
theorem fail_410AC1000000132_5aa60e80 : resolve T_132AC0000000048 ⟨[375], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条3項: 「第二百五十七条第一項」 → 商法 -/
theorem fail_410AC1000000132_331d6a2b : resolve T_132AC0000000048 ⟨[257], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条3項: 「第二百五十七条ノ三第一項」 → 商法 -/
theorem fail_410AC1000000132_1e5cfd20 : resolve T_132AC0000000048 ⟨[257,3], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条3項: 「第二百八十条第一項」 → 商法 -/
theorem fail_410AC1000000132_0635700b : resolve T_132AC0000000048 ⟨[280], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条6項: 「第百三十三条ノ二第四項」 → 外国法人の登記及び夫婦財産契約の登記に関する法律 -/
theorem fail_410AC1000000132_07a159fa : resolve T_131AC0000000014 ⟨[133,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 22条6項: 「第五項」 → 外国法人の登記及び夫婦財産契約の登記に関する法律 -/
theorem fail_410AC1000000132_1852efa4 : resolve T_131AC0000000014 ⟨[133,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 24条1項: 「第三百七十六条第一項」 → 商法 -/
theorem fail_410AC1000000132_73548ade : resolve T_132AC0000000048 ⟨[376], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 39条3項: 「第二百五条第一項」 → 商法 -/
theorem fail_410AC1000000132_5baf489d : resolve T_132AC0000000048 ⟨[205], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 39条3項: 「第二百六条第一項」 → 商法 -/
theorem fail_410AC1000000132_b9adca9d : resolve T_132AC0000000048 ⟨[206], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律 45条1項: 「第二百五十四条第一項」 → 商法 -/
theorem fail_410AC1000000132_888b85a4 : resolve T_132AC0000000048 ⟨[254], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の早期健全化のための緊急措置に関する法律 9条2項: 「第三百七十六条第一項」 → 商法 -/
theorem fail_410AC1000000143_73548ade : resolve T_132AC0000000048 ⟨[376], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の早期健全化のための緊急措置に関する法律 9条3項: 「第二項」 → 商法 -/
theorem fail_410AC1000000143_ebc807e4 : resolve T_132AC0000000048 ⟨[376], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 精神保健福祉士法施行令 1条1項: 「第百八十二条」 → 精神保健福祉士法施行令 -/
theorem fail_410CO0000000005_b30a6fdc : resolve T_410CO0000000005 ⟨[182], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_410CO0000000197_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成十年度における旧私立学校教職員共済組合法の規定による年金等の額の改定に関する政令 3条3項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_410CO0000000202_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律施行令 4条2項: 「第二百二十六条ノ二第二項」 → 商法 -/
theorem fail_410CO0000000338_b384c9d6 : resolve T_132AC0000000048 ⟨[226,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 特定家庭用機器再商品化法施行令 4条1項: 「第三十二条の三第七項」 → 特定家庭用機器再商品化法施行令 -/
theorem fail_410CO0000000378_fc4b0493 : resolve T_410CO0000000378 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 特定家庭用機器再商品化法施行令 4条1項: 「第三十二条の十一第一項」 → 特定家庭用機器再商品化法施行令 -/
theorem fail_410CO0000000378_c2f3c65e : resolve T_410CO0000000378 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行令 37_13条8項: 「第二条」 → 地域における医療及び介護の総合的な確保を推進するための関係法律の整備等に関する法律の一部の施行に伴う関係政令の整備等及び経過措置に関する政令 -/
theorem fail_410CO0000000412_6f14c1b3 : resolve T_427CO0000000138 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 介護保険法施行令 58条1項: 「第八十六条第十二項」 → 健康保険法 -/
theorem fail_410CO0000000412_08abf449 : resolve T_211AC0000000070 ⟨[86], some 12, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行令 5条2項: 「第三十五条の二第二項」 → 介護保険法施行令 -/
theorem fail_410CO0000000412_c787e6b1 : resolve T_410CO0000000412 ⟨[35,2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 介護保険法施行令 14条2項: 「同条第二十一号」 → 介護保険法施行令 -/
theorem fail_410CO0000000412_b9797f4b : resolve T_410CO0000000412 ⟨[38], none, some [21]⟩ = .missingItem := by decide +kernel
/-- 介護保険法施行令 16条2項: 「同条第二十一号」 → 介護保険法施行令 -/
theorem fail_410CO0000000412_6b851178 : resolve T_410CO0000000412 ⟨[39], none, some [21]⟩ = .missingItem := by decide +kernel

end JpLaw