import JpLaw.Basic
import JpLaw.Data.D014
import JpLaw.Data.D017
import JpLaw.Data.D018
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 各種法人等登記規則 -条6項: 「第九条」 → 各種法人等登記規則 -/
theorem fail_339M50000010046_8cab2aa1 : resolve T_339M50000010046 ⟨[9], none, none⟩ = .missingArticle := by decide +kernel
/-- 国の会計機関の使用する公印に関する規則 2条1項: 「第十三号」 → 国の会計機関の使用する公印に関する規則 -/
theorem fail_339M50000040022_2457375a : resolve T_339M50000040022 ⟨[2], some 1, some [13]⟩ = .deletedItem := by decide +kernel
/-- 漁業災害補償法施行規則 23条1項: 「同条第三項」 → 漁業災害補償法 -/
theorem fail_339M50010000035_60237bfa : resolve T_339AC0000000158 ⟨[105], some 3, none⟩ = .missingPara := by decide +kernel
/-- 漁業災害補償法施行規則 31条2項: 「前項第五号」 → 漁業災害補償法施行規則 -/
theorem fail_339M50010000035_a33f0f09 : resolve T_339M50010000035 ⟨[31], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 漁業災害補償法施行規則 74条1項: 「第三号」 → 漁業災害補償法施行規則 -/
theorem fail_339M50010000035_42722113 : resolve T_339M50010000035 ⟨[49], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 所得税法 228_2条1項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_340AC0000000033_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律 4条1項: 「第二条第一項第十九号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340AC0000000101_15997ff4 : resolve T_333AC0000000129 ⟨[2], some 1, some [19]⟩ = .missingItem := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律 4条1項: 「同項第十七号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340AC0000000101_a90d4f0b : resolve T_333AC0000000129 ⟨[2], some 1, some [17]⟩ = .missingItem := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律 4条1項: 「第十八号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340AC0000000101_75478ac9 : resolve T_333AC0000000129 ⟨[2], some 1, some [18]⟩ = .missingItem := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律 4条3項: 「第五十一条の三第一項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340AC0000000101_49735872 : resolve T_333AC0000000129 ⟨[51,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律 4条3項: 「同項第十七号の二」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340AC0000000101_19de0bec : resolve T_333AC0000000129 ⟨[2], some 1, some [17,2]⟩ = .missingItem := by decide +kernel
/-- 昭和四十年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する法律 7条1項: 「第十一条第一項第四号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_340AC0000000101_13400bf7 : resolve T_333AC0000000129 ⟨[11], some 1, some [4]⟩ = .missingItem := by decide +kernel

end JpLaw