import JpLaw.Basic
import JpLaw.Data.D021
import JpLaw.Data.D022
import JpLaw.Data.D028
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 建築物における衛生的環境の確保に関する法律施行規則 26_4条1項: 「第三号」 → 建築物における衛生的環境の確保に関する法律施行規則 -/
theorem fail_346M50000100002_98b66a11 : resolve T_346M50000100002 ⟨[26,4], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 建築物における衛生的環境の確保に関する法律施行規則 28_4条1項: 「第五号」 → 建築物における衛生的環境の確保に関する法律施行規則 -/
theorem fail_346M50000100002_95fbfa94 : resolve T_346M50000100002 ⟨[28,4], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 5_3条2項: 「第七号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_929492b5 : resolve T_346M50000100035 ⟨[5,3], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 5_8条3項: 「第七号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_eba3c136 : resolve T_346M50000100035 ⟨[5,8], some 3, some [7]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 9_2条2項: 「第八号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_de4a76be : resolve T_346M50000100035 ⟨[9,2,2], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 10_4条1項: 「第十七条第二項第一号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_251fe03b : resolve T_346M50000100035 ⟨[17], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 10_4条1項: 「第二号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_ecfd4ebb : resolve T_346M50000100035 ⟨[17], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 12_7_2条1項: 「第十五項第三号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_dc8f948f : resolve T_346M50000100035 ⟨[12,7,2], some 15, some [3]⟩ = .missingPara := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 12_7_2条1項: 「第十七項第三号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_bbd1fe25 : resolve T_346M50000100035 ⟨[12,7,2], some 17, some [3]⟩ = .missingPara := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 12_7_5条1項: 「第十五項第三号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_391c16d5 : resolve T_346M50000100035 ⟨[12,7,5], some 15, some [3]⟩ = .missingPara := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 12_7_5条1項: 「第十七項第三号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_ddb8bc37 : resolve T_346M50000100035 ⟨[12,7,5], some 17, some [3]⟩ = .missingPara := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行規則 12_9条2項: 「第七号」 → 廃棄物の処理及び清掃に関する法律施行規則 -/
theorem fail_346M50000100035_f8de7afe : resolve T_346M50000100035 ⟨[12,9], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 視能訓練士学校養成所指定規則 -条2項: 「第四条第一項第五号」 → 視能訓練士学校養成所指定規則 -/
theorem fail_346M50000180002_b9f234fe : resolve T_346M50000180002 ⟨[4], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- ガス用品の技術上の基準等に関する省令 20条1項: 「第八号」 → ガス用品の技術上の基準等に関する省令 -/
theorem fail_346M50000400027_2b76d5e0 : resolve T_346M50000400027 ⟨[20], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 水質汚濁防止法施行規則 9条1項: 「第二十三条第一項第一号」 → 水質汚濁防止法 -/
theorem fail_346M50000402002_256b7ba3 : resolve T_345AC0000000138 ⟨[23], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 水質汚濁防止法施行規則 9条1項: 「第四号」 → 水質汚濁防止法 -/
theorem fail_346M50000402002_498e1034 : resolve T_345AC0000000138 ⟨[23], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 水質汚濁防止法施行規則 9条1項: 「第七号」 → 水質汚濁防止法 -/
theorem fail_346M50000402002_20cdc7d0 : resolve T_345AC0000000138 ⟨[23], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律施行規則 33_3条2項: 「第二条第二号」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等に関する技術上の基準等に関する省令 -/
theorem fail_346M50000800038_e2644782 : resolve T_358M50000800038 ⟨[2], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 海洋汚染等及び海上災害の防止に関する法律施行規則 38条3項: 「第四十一条第三項第五号」 → 海洋汚染等及び海上災害の防止に関する法律施行規則 -/
theorem fail_346M50000800038_01fd65f5 : resolve T_346M50000800038 ⟨[41], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 高年齢者等の雇用の安定等に関する法律施行規則 6条1項: 「第三項第四号」 → 高年齢者等の雇用の安定等に関する法律 -/
theorem fail_346M50002000024_a82e31a9 : resolve T_346AC0000000068 ⟨[9], some 3, some [4]⟩ = .missingItem := by decide +kernel
/-- 高年齢者等の雇用の安定等に関する法律施行規則 6条1項: 「第七号」 → 高年齢者等の雇用の安定等に関する法律 -/
theorem fail_346M50002000024_55781d35 : resolve T_346AC0000000068 ⟨[9], some 3, some [7]⟩ = .missingItem := by decide +kernel
/-- 高年齢者等の雇用の安定等に関する法律施行規則 6条1項: 「第三項第六号」 → 高年齢者等の雇用の安定等に関する法律 -/
theorem fail_346M50002000024_4ad3d76e : resolve T_346AC0000000068 ⟨[10,2], some 3, some [6]⟩ = .missingItem := by decide +kernel
/-- 高年齢者等の雇用の安定等に関する法律施行規則 6条1項: 「第七号」 → 高年齢者等の雇用の安定等に関する法律 -/
theorem fail_346M50002000024_18361105 : resolve T_346AC0000000068 ⟨[10,2], some 3, some [7]⟩ = .missingItem := by decide +kernel
/-- 勤労者財産形成促進法施行規則 1_3条1項: 「第十四条の三」 → 勤労者財産形成促進法施行規則 -/
theorem fail_346M50002000027_a82f2721 : resolve T_346M50002000027 ⟨[14,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 労働安全衛生法 17条3項: 「第一号」 → 労働安全衛生法 -/
theorem fail_347AC0000000057_49dc6e01 : resolve T_347AC0000000057 ⟨[17], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 労働安全衛生法 17条4項: 「第一号」 → 労働安全衛生法 -/
theorem fail_347AC0000000057_9cd5f987 : resolve T_347AC0000000057 ⟨[17], some 4, some [1]⟩ = .missingItem := by decide +kernel
/-- 労働安全衛生法 30_3条1項: 「第四項」 → 労働安全衛生法 -/
theorem fail_347AC0000000057_8fcfdc95 : resolve T_347AC0000000057 ⟨[25,2], some 4, none⟩ = .missingPara := by decide +kernel
/-- 労働安全衛生法 32条7項: 「第五項」 → 労働安全衛生法 -/
theorem fail_347AC0000000057_f27bae91 : resolve T_347AC0000000057 ⟨[31,2], some 5, none⟩ = .missingPara := by decide +kernel

end JpLaw