import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D014
import JpLaw.Data.D018
import JpLaw.Data.D029
import JpLaw.Data.D030
import JpLaw.Data.D031
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 国民健康保険法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 -条1項: 「第三十九条」 → 国民健康保険法 -/
theorem fail_403CO0000000231_ccbc70d4 : resolve T_333AC0000000192 ⟨[39], none, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 -条1項: 「第三十九条第一項」 → 国民健康保険法 -/
theorem fail_403CO0000000231_80aa0cae : resolve T_333AC0000000192 ⟨[39], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 国民健康保険法の一部を改正する法律の一部の施行に伴う経過措置に関する政令 -条1項: 「第二項」 → 国民健康保険法 -/
theorem fail_403CO0000000231_e02ce45a : resolve T_333AC0000000192 ⟨[39], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 船舶安全法第三十二条ノ二の船舶の範囲を定める政令 -条1項: 「第三十二条ノ二」 → 船舶安全法 -/
theorem fail_403CO0000000275_52883afe : resolve T_308AC0000000011 ⟨[32,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地価税法施行規則 3条7項: 「第三十九条第一号」 → 社会福祉士及び介護福祉士法 -/
theorem fail_403M50000040031_bbf03618 : resolve T_362AC0000000030 ⟨[39], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 地価税法施行規則 3条7項: 「第三号」 → 社会福祉士及び介護福祉士法 -/
theorem fail_403M50000040031_299e6b12 : resolve T_362AC0000000030 ⟨[39], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 地価税法施行規則 3条10項: 「同項第四号」 → 貨物利用運送事業法 -/
theorem fail_403M50000040031_b854c232 : resolve T_401AC0000000082 ⟨[21], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 19条1項: 「第十六号」 → 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 -/
theorem fail_403M50000400049_a60d0e9d : resolve T_403M50000400049 ⟨[19], some 1, some [16]⟩ = .missingItem := by decide +kernel
/-- 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 22条1項: 「第九号」 → 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 -/
theorem fail_403M50000400049_0de30235 : resolve T_403M50000400049 ⟨[22], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 22条1項: 「第十一号」 → 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 -/
theorem fail_403M50000400049_9ff67a3d : resolve T_403M50000400049 ⟨[22], some 1, some [11]⟩ = .missingItem := by decide +kernel
/-- 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 22条1項: 「第十一号の二」 → 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 -/
theorem fail_403M50000400049_b1cf80e7 : resolve T_403M50000400049 ⟨[22], some 1, some [11,2]⟩ = .missingItem := by decide +kernel
/-- 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 22条1項: 「第十三号」 → 輸出貿易管理令別表第一及び外国為替令別表の規定に基づき貨物又は技術を定める省令 -/
theorem fail_403M50000400049_878fef27 : resolve T_403M50000400049 ⟨[22], some 1, some [13]⟩ = .missingItem := by decide +kernel
/-- 船舶安全法第三十二条ノ二の船舶の範囲を定める政令第二号及び第四号ロ（２）の区域を定める省令 -条1項: 「第三十二条ノ二」 → 船舶安全法 -/
theorem fail_403M50000800025_52883afe : resolve T_308AC0000000011 ⟨[32,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 船員に関する育児休業、介護休業等育児又は家族介護を行う労働者の福祉に関する法律施行規則 29_19条1項: 「第三十二条の四第八号」 → 船員に関する育児休業、介護休業等育児又は家族介護を行う労働者の福祉に関する法律施行規則 -/
theorem fail_403M50000800036_e2537574 : resolve T_403M50000800036 ⟨[32,4], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 育児休業、介護休業等育児又は家族介護を行う労働者の福祉に関する法律施行規則 115条2項: 「第十項」 → 育児休業、介護休業等育児又は家族介護を行う労働者の福祉に関する法律施行規則 -/
theorem fail_403M50002000025_b8112ae4 : resolve T_403M50002000025 ⟨[115], some 10, none⟩ = .missingPara := by decide +kernel
/-- 暴力的不法行為その他の罪に当たる違法な行為を定める規則 -条1項: 「第三条」 → 暴力的不法行為その他の罪に当たる違法な行為を定める規則 -/
theorem fail_403M50400000008_fb9bf5da : resolve T_403M50400000008 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 法人特別税法 6条1項: 「第百二条第一項」 → 法人税法 -/
theorem fail_404AC0000000015_966ccdfa : resolve T_340AC0000000034 ⟨[102], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 法人特別税法 7条2項: 「第三号」 → 法人税法 -/
theorem fail_404AC0000000015_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 法人特別税法 7条2項: 「同条第四号」 → 法人税法 -/
theorem fail_404AC0000000015_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 法人特別税法 21条1項: 「第三項」 → 法人税法 -/
theorem fail_404AC0000000015_31bb92e9 : resolve T_340AC0000000034 ⟨[151], some 3, none⟩ = .missingPara := by decide +kernel
/-- 産業廃棄物の処理に係る特定施設の整備の促進に関する法律 19条1項: 「第二十五条」 → 産業廃棄物の処理に係る特定施設の整備の促進に関する法律 -/
theorem fail_404AC0000000062_f3884ab1 : resolve T_404AC0000000062 ⟨[25], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw