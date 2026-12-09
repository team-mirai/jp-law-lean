import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D006
import JpLaw.Data.D014
import JpLaw.Data.D017
import JpLaw.Data.D033
import JpLaw.Data.D034
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 化学兵器の禁止及び特定物質の規制等に関する法律施行規則 3条1項: 「第八項」 → 化学兵器の禁止及び特定物質の規制等に関する法律施行規則 -/
theorem fail_407M50000400040_ccb86ad2 : resolve T_407M50000400040 ⟨[3], some 8, none⟩ = .missingPara := by decide +kernel
/-- 電気事業法施行規則 17_7条1項: 「第四項」 → 電気事業法施行規則 -/
theorem fail_407M50000400077_0b73d331 : resolve T_407M50000400077 ⟨[17,7], some 4, none⟩ = .missingPara := by decide +kernel
/-- 電気事業法施行規則 45_8条3項: 「第二十九条の十九第三項」 → 電気事業法 -/
theorem fail_407M50000400077_ccfc6f0d : resolve T_339AC0000000170 ⟨[29,19], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 電気事業法施行規則 45_12条1項: 「第二項」 → 電気事業法施行規則 -/
theorem fail_407M50000400077_6758fa21 : resolve T_407M50000400077 ⟨[45,12], some 2, none⟩ = .missingPara := by decide +kernel
/-- 電気事業法施行規則 138条2項: 「第二号」 → 電気事業法施行規則 -/
theorem fail_407M50000400077_d3e642d6 : resolve T_407M50000400077 ⟨[138], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 容器包装に係る分別収集及び再商品化の促進等に関する法律施行規則 12条1項: 「第三十二条の三第七項」 → 容器包装に係る分別収集及び再商品化の促進等に関する法律施行規則 -/
theorem fail_407M50000740001_6db03394 : resolve T_407M50000740001 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 容器包装に係る分別収集及び再商品化の促進等に関する法律施行規則 12条1項: 「第三十二条の十一第一項」 → 容器包装に係る分別収集及び再商品化の促進等に関する法律施行規則 -/
theorem fail_407M50000740001_25ca0804 : resolve T_407M50000740001 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 貨物流通事業者の氏名の変更の届出等の一本化した提出の手続を定める省令 2条1項: 「第九号」 → 貨物流通事業者の氏名の変更の届出等の一本化した提出の手続を定める省令 -/
theorem fail_407M50000800037_9714f5f1 : resolve T_407M50000800037 ⟨[2], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 不動産特定共同事業法施行規則 2条1項: 「第二十条第一項第一号」 → 不動産特定共同事業法施行規則 -/
theorem fail_407M50004040002_c727370f : resolve T_407M50004040002 ⟨[20], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 不動産特定共同事業法施行規則 2条1項: 「同項第二号」 → 不動産特定共同事業法施行規則 -/
theorem fail_407M50004040002_9aedb186 : resolve T_407M50004040002 ⟨[20], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 古物営業法施行規則 9条1項: 「第四条第三項」 → 古物営業法施行規則 -/
theorem fail_407M50400000010_2404d7b8 : resolve T_407M50400000010 ⟨[4], some 3, none⟩ = .missingPara := by decide +kernel
/-- 古物営業法施行規則 9条2項: 「第九条第一項」 → 古物営業法施行規則 -/
theorem fail_407M50400000010_654c957b : resolve T_407M50400000010 ⟨[9], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 古物営業法施行規則 9条3項: 「同条第二項」 → 古物営業法施行規則 -/
theorem fail_407M50400000010_6729d802 : resolve T_407M50400000010 ⟨[9], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 木材の安定供給の確保に関する特別措置法 9条2項: 「同項第二号」 → 森林法 -/
theorem fail_408AC0000000047_e73fb4eb : resolve T_326AC1000000249 ⟨[12], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 3条2項: 「第百二十八条第一項」 → 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 -/
theorem fail_408AC0000000076_8c7c0886 : resolve T_408AC0000000076 ⟨[128], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 3条2項: 「第二項」 → 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 -/
theorem fail_408AC0000000076_fc3426e2 : resolve T_408AC0000000076 ⟨[128], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 3条2項: 「第四項」 → 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 -/
theorem fail_408AC0000000076_a1e5075c : resolve T_408AC0000000076 ⟨[128], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 3条2項: 「第五項」 → 排他的経済水域における漁業等に関する主権的権利の行使等に関する法律 -/
theorem fail_408AC0000000076_59e0ac4b : resolve T_408AC0000000076 ⟨[128], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 特定住宅金融専門会社の債権債務の処理の促進等に関する特別措置法 19条2項: 「第十二条第七号の二」 → 特定住宅金融専門会社の債権債務の処理の促進等に関する特別措置法 -/
theorem fail_408AC0000000093_14abed72 : resolve T_408AC0000000093 ⟨[12], none, some [7,2]⟩ = .missingItem := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 32条1項: 「第三条第五項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_405d936e : resolve T_408AC0000000118 ⟨[3], some 5, none⟩ = .missingPara := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第八条第二項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_5029daaa : resolve T_408AC0000000118 ⟨[8], some 2, none⟩ = .missingPara := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第四項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_6b76892a : resolve T_408AC0000000118 ⟨[8], some 4, none⟩ = .missingPara := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第五十二条の十一」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_38e3e7ec : resolve T_408AC0000000118 ⟨[52,11], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第五十二条の十四」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_c086fc93 : resolve T_408AC0000000118 ⟨[52,14], none, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第五十三条第二項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_1d40c0e2 : resolve T_408AC0000000118 ⟨[53], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第三項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_18bd0739 : resolve T_408AC0000000118 ⟨[53], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 33条1項: 「第七項」 → 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律 -/
theorem fail_408AC0000000118_efebae29 : resolve T_408AC0000000118 ⟨[53], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 2条1項: 「第四条第四項」 → 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 -/
theorem fail_408CO0000000018_96f12598 : resolve T_408CO0000000018 ⟨[4], some 4, none⟩ = .missingPara := by decide +kernel
/-- 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 10条3項: 「第六項」 → 国民年金法 -/
theorem fail_408CO0000000018_17abc394 : resolve T_334AC0000000141 ⟨[27], some 6, none⟩ = .missingPara := by decide +kernel
/-- 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 2条1項: 「第二条第二項」 → 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 -/
theorem fail_408CO0000000018_6d31c628 : resolve T_408CO0000000018 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 2条1項: 「第六項」 → 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 -/
theorem fail_408CO0000000018_27fadc38 : resolve T_408CO0000000018 ⟨[2], some 6, none⟩ = .missingPara := by decide +kernel
/-- 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 2条1項: 「第二条第二項第一号」 → 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 -/
theorem fail_408CO0000000018_0113b7cb : resolve T_408CO0000000018 ⟨[2], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 2条1項: 「同項第二号」 → 中国残留邦人等の円滑な帰国の促進並びに永住帰国した中国残留邦人等及び特定配偶者の自立の支援に関する法律施行令 -/
theorem fail_408CO0000000018_a10b8744 : resolve T_408CO0000000018 ⟨[2], some 2, some [2]⟩ = .missingPara := by decide +kernel
/-- 平成八年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_408CO0000000167_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定住宅金融専門会社の債権債務の処理の促進等に関する特別措置法施行令 9条1項: 「第十九条」 → 登記手数料令 -/
theorem fail_408CO0000000185_938bf3b3 : resolve T_324CO0000000140 ⟨[19], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律附則第三十七条第一項の規定による旧適用法人に係る健康保険組合の設立に必要な事項等を定める政令 7条1項: 「第七十九条第六項」 → 健康保険法施行令 -/
theorem fail_408CO0000000343_5772cba7 : resolve T_215IO0000000243 ⟨[79], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 厚生年金保険法等の一部を改正する法律附則第三十七条第一項の規定による旧適用法人に係る健康保険組合の設立に必要な事項等を定める政令 9条1項: 「第五十五条ノ二」 → 健康保険法 -/
theorem fail_408CO0000000343_544142eb : resolve T_211AC0000000070 ⟨[55,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 排他的経済水域における海洋汚染等及び海上災害の防止に関する法律等の適用関係の整理に関する政令第三条第二項の表の第三号に規定する粉砕装置の技術上の基準を定める省令 -条1項: 「第三条第二項」 → 排他的経済水域における海洋汚染等及び海上災害の防止に関する法律等の適用関係の整理に関する政令 -/
theorem fail_408M50000002036_80ff8b65 : resolve T_408CO0000000200 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 平成八年度における地方財政法第三十三条の二第二項の額の算定に関する省令 -条1項: 「第三十三条の二第二項」 → 地方財政法 -/
theorem fail_408M50000008026_7a8e3113 : resolve T_323AC0000000109 ⟨[33,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方財政法第三十三条の三第二項の額の算定に関する省令 -条1項: 「第三十三条の三第二項」 → 地方財政法 -/
theorem fail_408M50000008027_8057042f : resolve T_323AC0000000109 ⟨[33,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 保険業法施行規則 24_12条2項: 「同条第七項」 → 保険業法施行規則 -/
theorem fail_408M50000040005_5fc24865 : resolve T_408M50000040005 ⟨[211,64], some 7, none⟩ = .missingPara := by decide +kernel
/-- 保険業法施行規則 52_13_12条1項: 「同条第十四項」 → 保険業法施行規則 -/
theorem fail_408M50000040005_1c5ef783 : resolve T_408M50000040005 ⟨[52,32], some 14, none⟩ = .missingPara := by decide +kernel
/-- 保険業法施行規則 53条1項: 「同条第九項第一号」 → 保険業法施行規則 -/
theorem fail_408M50000040005_8aa4ed9b : resolve T_408M50000040005 ⟨[227,2], some 9, some [1]⟩ = .missingItem := by decide +kernel
/-- 保険業法施行規則 53_13条1項: 「第三項」 → 保険業法施行規則 -/
theorem fail_408M50000040005_8abef53b : resolve T_408M50000040005 ⟨[53,13], some 3, none⟩ = .missingPara := by decide +kernel
/-- 保険業法施行規則 210_13条1項: 「第二項第三号」 → 保険業法施行規則 -/
theorem fail_408M50000040005_6a34b479 : resolve T_408M50000040005 ⟨[210,13], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 保険業法施行規則 211_77_3条2項: 「第二百七十一条の三十八の二第二項」 → 保険業法 -/
theorem fail_408M50000040005_43a83e64 : resolve T_407AC0000000105 ⟨[271,38,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 保険業法施行規則 211_86条6項: 「第四項第三号の二」 → 保険業法 -/
theorem fail_408M50000040005_fbe277c0 : resolve T_407AC0000000105 ⟨[272,42], some 4, some [3,2]⟩ = .missingPara := by decide +kernel
/-- 保険業法施行規則 211_86条6項: 「第三号の六」 → 保険業法 -/
theorem fail_408M50000040005_61a65687 : resolve T_407AC0000000105 ⟨[272,42], some 4, some [3,6]⟩ = .missingPara := by decide +kernel
/-- 保険業法施行規則 211_86条6項: 「第三号の八」 → 保険業法 -/
theorem fail_408M50000040005_4eca6c51 : resolve T_407AC0000000105 ⟨[272,42], some 4, some [3,8]⟩ = .missingPara := by decide +kernel
/-- 保険業法施行規則 212_2条7項: 「第十一条の二の三第三号」 → 保険業法 -/
theorem fail_408M50000040005_2d22dcf9 : resolve T_407AC0000000105 ⟨[11,2,3], none, some [3]⟩ = .missingArticle := by decide +kernel

end JpLaw