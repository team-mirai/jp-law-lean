import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D006
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D018
import JpLaw.Data.D022
import JpLaw.Data.D031
import JpLaw.Data.D032
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 法人特別税法施行令 2条1項: 「第三号」 → 法人税法 -/
theorem fail_404CO0000000089_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 法人特別税法施行令 2条1項: 「同条第四号」 → 法人税法 -/
theorem fail_404CO0000000089_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 法人特別税法施行令 4条1項: 「第四十二条の七第六項」 → 租税特別措置法 -/
theorem fail_404CO0000000089_99dc9f6d : resolve T_332AC0000000026 ⟨[42,7], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 法人特別税法施行令 4条1項: 「第八項」 → 法人税法施行令 -/
theorem fail_404CO0000000089_999c3258 : resolve T_340CO0000000097 ⟨[142], some 8, none⟩ = .missingPara := by decide +kernel
/-- 平成四年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の五」 → 国家公務員共済組合法施行令 -/
theorem fail_404CO0000000220_b1659af7 : resolve T_333CO0000000207 ⟨[11,7,5], none, none⟩ = .missingArticle := by decide +kernel
/-- あん摩マツサージ指圧師、はり師、きゆう師等に関する法律施行令 10条1項: 「第十八条の二第一項」 → あん摩マツサージ指圧師、はり師、きゆう師等に関する法律 -/
theorem fail_404CO0000000301_9dc9b592 : resolve T_322AC0000000217 ⟨[18,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 計量単位令 4条1項: 「第四号」 → 計量単位令 -/
theorem fail_404CO0000000357_9b54ec92 : resolve T_404CO0000000357 ⟨[4], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 計量単位令 -条1項: 「第十二号」 → 計量単位令 -/
theorem fail_404CO0000000357_7408386a : resolve T_404CO0000000357 ⟨[5], none, some [12]⟩ = .missingItem := by decide +kernel
/-- 計量単位令 -条1項: 「第十三号」 → 計量単位令 -/
theorem fail_404CO0000000357_055a84df : resolve T_404CO0000000357 ⟨[5], none, some [13]⟩ = .missingItem := by decide +kernel
/-- 産業廃棄物の処理に係る特定施設の整備の促進に関する法律施行規則 3条1項: 「第三号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_404M50000100054_e204d793 : resolve T_346M50000100035 ⟨[10,3], none, some [3]⟩ = .deletedItem := by decide +kernel
/-- 看護師等の人材確保の促進に関する法律施行規則 1_2条1項: 「第二項」 → 看護師等の人材確保の促進に関する法律施行規則 -/
theorem fail_404M50000100061_35ec5d3c : resolve T_404M50000100061 ⟨[1,2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 看護師等の人材確保の促進に関する法律施行規則 6条1項: 「第十六条の三第三項第三号」 → 看護師等の人材確保の促進に関する法律 -/
theorem fail_404M50000100061_e46db6a0 : resolve T_404AC0000000086 ⟨[16,3], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 経済産業省企業活動基本調査規則 2条1項: 「第六条第十二号」 → 経済産業省企業活動基本調査規則 -/
theorem fail_404M50000400056_347b8644 : resolve T_404M50000400056 ⟨[6], none, some [12]⟩ = .missingItem := by decide +kernel
/-- 経済産業省企業活動基本調査規則 3条1項: 「第六条第八号」 → 経済産業省企業活動基本調査規則 -/
theorem fail_404M50000400056_4121f1e7 : resolve T_404M50000400056 ⟨[6], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 経済産業省企業活動基本調査規則 3条1項: 「第九号」 → 経済産業省企業活動基本調査規則 -/
theorem fail_404M50000400056_fc34658e : resolve T_404M50000400056 ⟨[6], none, some [9]⟩ = .missingItem := by decide +kernel
/-- 計量単位規則 8条1項: 「第三条第八号」 → 港湾運送事業法 -/
theorem fail_404M50000400080_b43e3b78 : resolve T_326AC0100000161 ⟨[3], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 労働時間等の設定の改善に関する特別措置法施行規則 2条1項: 「第六条」 → 労働時間等の設定の改善に関する特別措置法施行規則 -/
theorem fail_404M50002000026_6d7ff45a : resolve T_404M50002000026 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 聴聞等の秩序維持に関する規則 5条1項: 「同条第二項」 → 聴聞等の秩序維持に関する規則 -/
theorem fail_404M50400000001_af23f7a2 : resolve T_404M50400000001 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 平成五年度における一般会計承継債務等の償還の特例等に関する法律 2条1項: 「第七十条ノ三第一項」 → 健康保険法 -/
theorem fail_405AC0000000009_92babfbf : resolve T_211AC0000000070 ⟨[70,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 平成五年度における一般会計承継債務等の償還の特例等に関する法律 2条1項: 「第二項」 → 健康保険法 -/
theorem fail_405AC0000000009_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel

end JpLaw