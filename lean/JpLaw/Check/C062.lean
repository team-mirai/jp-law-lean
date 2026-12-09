import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D018
import JpLaw.Data.D031
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 工業所有権に関する手続等の特例に関する法律施行規則 34_2条1項: 「第七項」 → 工業所有権に関する手続等の特例に関する法律施行規則 -/
theorem fail_402M50000400041_f1f096b3 : resolve T_402M50000400041 ⟨[34,2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 工業所有権に関する手続等の特例に関する法律施行規則 34_2条1項: 「第六十一号」 → 工業所有権に関する手続等の特例に関する法律施行規則 -/
theorem fail_402M50000400041_b2e47faa : resolve T_402M50000400041 ⟨[34,2], some 1, some [61]⟩ = .missingItem := by decide +kernel
/-- 貨物利用運送事業法施行規則 4条2項: 「第百六十七条」 → 商法 -/
theorem fail_402M50000800020_af484b14 : resolve T_132AC0000000048 ⟨[167], none, none⟩ = .deletedArticle := by decide +kernel
/-- 貨物利用運送事業法施行規則 5条3項: 「第五十四条」 → 貨物利用運送事業法施行規則 -/
theorem fail_402M50000800020_907d24c9 : resolve T_402M50000800020 ⟨[54], none, none⟩ = .missingArticle := by decide +kernel
/-- 貨物利用運送事業法施行規則 5条3項: 「第五十五条」 → 貨物利用運送事業法施行規則 -/
theorem fail_402M50000800020_23248f94 : resolve T_402M50000800020 ⟨[55], none, none⟩ = .missingArticle := by decide +kernel
/-- 貨物利用運送事業法施行規則 5条3項: 「第五十七条」 → 貨物利用運送事業法施行規則 -/
theorem fail_402M50000800020_07b0c4dd : resolve T_402M50000800020 ⟨[57], none, none⟩ = .missingArticle := by decide +kernel
/-- 貨物利用運送事業法施行規則 5条3項: 「第五十八条」 → 貨物利用運送事業法施行規則 -/
theorem fail_402M50000800020_7be0e162 : resolve T_402M50000800020 ⟨[58], none, none⟩ = .missingArticle := by decide +kernel
/-- 貨物利用運送事業法施行規則 6条1項: 「第五条第五号」 → 貨物利用運送事業法施行規則 -/
theorem fail_402M50000800020_fbbf13b2 : resolve T_402M50000800020 ⟨[5], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 貨物自動車運送事業法施行規則 26_9条1項: 「第六項第二号」 → 貨物自動車運送事業法施行規則 -/
theorem fail_402M50000800021_c0710a33 : resolve T_402M50000800021 ⟨[26,9], some 6, some [2]⟩ = .missingPara := by decide +kernel
/-- 内航運送取扱業者営業保証金規則の廃止等に関する省令 4条1項: 「第二十五条第二号」 → 供託規則 -/
theorem fail_402M50000810001_87c37c50 : resolve T_334M50000010002 ⟨[25], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 被疑者写真の管理及び運用に関する規則 -条3項: 「第四条第二項」 → 被疑者写真の管理及び運用に関する規則 -/
theorem fail_402M50400000009_f0ac791e : resolve T_402M50400000009 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 湾岸地域における平和回復活動を支援するため平成二年度において緊急に講ずべき財政上の措置に必要な財源の確保に係る臨時措置に関する法律 8条1項: 「第百二条第一項」 → 法人税法 -/
theorem fail_403AC0000000002_966ccdfa : resolve T_340AC0000000034 ⟨[102], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 湾岸地域における平和回復活動を支援するため平成二年度において緊急に講ずべき財政上の措置に必要な財源の確保に係る臨時措置に関する法律 9条2項: 「第三号」 → 法人税法 -/
theorem fail_403AC0000000002_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 湾岸地域における平和回復活動を支援するため平成二年度において緊急に講ずべき財政上の措置に必要な財源の確保に係る臨時措置に関する法律 9条2項: 「同条第四号」 → 法人税法 -/
theorem fail_403AC0000000002_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 湾岸地域における平和回復活動を支援するため平成二年度において緊急に講ずべき財政上の措置に必要な財源の確保に係る臨時措置に関する法律 23条1項: 「第三項」 → 法人税法 -/
theorem fail_403AC0000000002_31bb92e9 : resolve T_340AC0000000034 ⟨[151], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地価税法 26条1項: 「第九百四条の二」 → 地価税法 -/
theorem fail_403AC0000000069_139f9542 : resolve T_403AC0000000069 ⟨[904,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 3条1項: 「附則第十条」 → 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 -/
theorem fail_403AC0000000071_e935a531 : resolve S_403AC0000000071 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 3条1項: 「附則第六条」 → 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 -/
theorem fail_403AC0000000071_93fdddbc : resolve S_403AC0000000071 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 3条1項: 「附則第七条」 → 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 -/
theorem fail_403AC0000000071_6f5d3c56 : resolve S_403AC0000000071 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- 育児休業、介護休業等育児又は家族介護を行う労働者の福祉に関する法律 9_7条1項: 「第七号」 → 育児休業、介護休業等育児又は家族介護を行う労働者の福祉に関する法律 -/
theorem fail_403AC0000000076_7455ef5a : resolve T_403AC0000000076 ⟨[9,7], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 法人臨時特別税に関する政令 2条1項: 「第三号」 → 法人税法 -/
theorem fail_403CO0000000035_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 法人臨時特別税に関する政令 2条1項: 「同条第四号」 → 法人税法 -/
theorem fail_403CO0000000035_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 法人臨時特別税に関する政令 4条1項: 「第四十二条の七第六項」 → 租税特別措置法 -/
theorem fail_403CO0000000035_99dc9f6d : resolve T_332AC0000000026 ⟨[42,7], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 法人臨時特別税に関する政令 4条1項: 「第八項」 → 法人税法施行令 -/
theorem fail_403CO0000000035_999c3258 : resolve T_340CO0000000097 ⟨[142], some 8, none⟩ = .missingPara := by decide +kernel
/-- 平成三年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の五」 → 国家公務員共済組合法施行令 -/
theorem fail_403CO0000000206_b1659af7 : resolve T_333CO0000000207 ⟨[11,7,5], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw