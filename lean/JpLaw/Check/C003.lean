import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D006
import JpLaw.Data.D010
import JpLaw.Data.D014
import JpLaw.Data.D016
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 昭和六年勅令第二百三号（特別会計ノ恩給負担金ヲ一般会計ニ繰入ルルコトニ関スル法律ノ施行ニ関スル件） 4条2項: 「第五十五条ノ二」 → 恩給法 -/
theorem fail_306IO0000000203_30fd4b8e : resolve T_212AC0000000048 ⟨[55,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和六年勅令第二百三号（特別会計ノ恩給負担金ヲ一般会計ニ繰入ルルコトニ関スル法律ノ施行ニ関スル件） 6条1項: 「第十七条第二項」 → 恩給法 -/
theorem fail_306IO0000000203_8122271f : resolve T_212AC0000000048 ⟨[17], some 2, none⟩ = .missingPara := by decide +kernel
/-- 無尽業法施行細則 24条1項: 「前条第一項第五号ノ二」 → 無尽業法施行細則 -/
theorem fail_306M10000040023_c4f25ce4 : resolve T_306M10000040023 ⟨[23], some 1, some [5,2]⟩ = .missingItem := by decide +kernel
/-- 船舶安全法 29_3条3項: 「同条第四項」 → 船舶安全法 -/
theorem fail_308AC0000000011_47c7817f : resolve T_308AC0000000011 ⟨[6,5], some 4, none⟩ = .missingPara := by decide +kernel
/-- 漁船特殊規則 2条1項: 「第三十二条」 → 船舶安全法 -/
theorem fail_309M10011000000_42b3cea4 : resolve T_308AC0000000011 ⟨[32], none, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法 7条1項: 「第七十七条」 → 陸上交通事業調整法 -/
theorem fail_313AC0000000071_7dad6e10 : resolve T_313AC0000000071 ⟨[77], none, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法 7条1項: 「第七十八条」 → 陸上交通事業調整法 -/
theorem fail_313AC0000000071_ad2a102b : resolve T_313AC0000000071 ⟨[78], none, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法 7条1項: 「第六十五条」 → 陸上交通事業調整法 -/
theorem fail_313AC0000000071_8a9c0877 : resolve T_313AC0000000071 ⟨[65], none, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法 7条1項: 「第六十六条」 → 陸上交通事業調整法 -/
theorem fail_313AC0000000071_1ca121f2 : resolve T_313AC0000000071 ⟨[66], none, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法施行規則 21条1項: 「第四十二条ノ二第七項」 → 道路運送法 -/
theorem fail_313M10000808001_b3f6c8f5 : resolve T_326AC0000000183 ⟨[42,2], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法施行規則 21条1項: 「第四十二条ノ二第十三項」 → 道路運送法 -/
theorem fail_313M10000808001_a2650243 : resolve T_326AC0000000183 ⟨[42,2], some 13, none⟩ = .missingArticle := by decide +kernel
/-- 陸上交通事業調整法施行規則 21条1項: 「第四十二条ノ二第一項」 → 道路運送法 -/
theorem fail_313M10000808001_6b6b57a1 : resolve T_326AC0000000183 ⟨[42,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 船員保険法施行規則 84条1項: 「第九号」 → 船員保険法施行規則 -/
theorem fail_315M10000100005_e9417bad : resolve T_315M10000100005 ⟨[72], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 船員保険法施行規則 87条2項: 「第四十二条第一項第五号」 → 船員保険法施行令 -/
theorem fail_315M10000100005_20283d6c : resolve T_328CO0000000240 ⟨[42], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 船員保険法施行規則 87条2項: 「第三項第五号」 → 船員保険法施行令 -/
theorem fail_315M10000100005_1dcdea87 : resolve T_328CO0000000240 ⟨[42], some 3, some [5]⟩ = .missingPara := by decide +kernel
/-- 船員保険法施行規則 87条2項: 「第六号」 → 船員保険法施行令 -/
theorem fail_315M10000100005_d06a9abb : resolve T_328CO0000000240 ⟨[42], some 3, some [6]⟩ = .missingPara := by decide +kernel
/-- 船員保険法施行規則 200条2項: 「第百五条の五第三項」 → 厚生年金保険法 -/
theorem fail_315M10000100005_ca6b8eda : resolve T_329AC0000000115 ⟨[105,5], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 船員保険法施行規則 219条1項: 「第八十七条の二第二項」 → 国家公務員共済組合法 -/
theorem fail_315M10000100005_81f76bb8 : resolve T_333AC0000000128 ⟨[87,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 船員保険法施行規則 219条1項: 「第九十三条の四」 → 国家公務員共済組合法 -/
theorem fail_315M10000100005_df3e7bb1 : resolve T_333AC0000000128 ⟨[93,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 船員保険法施行規則 219条1項: 「第九十九条の九」 → 地方公務員等共済組合法 -/
theorem fail_315M10000100005_c9c9fc20 : resolve T_337AC0000000152 ⟨[99,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融機関経理応急措置法 8条2項: 「第六十二条ノ二」 → 公証人法 -/
theorem fail_321AC0000000006_fa3e2863 : resolve T_141AC0000000053 ⟨[62,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融機関経理応急措置法 34条1項: 「第三条」 → 金融機関経理応急措置法 -/
theorem fail_321AC0000000006_d1f28155 : resolve T_321AC0000000006 ⟨[3], none, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機関経理応急措置法 34条1項: 「第二十条」 → 金融機関経理応急措置法 -/
theorem fail_321AC0000000006_e747bfda : resolve T_321AC0000000006 ⟨[20], none, none⟩ = .deletedArticle := by decide +kernel
/-- 会社経理応急措置法 24条1項: 「第二項」 → 会社経理応急措置法 -/
theorem fail_321AC0000000007_3f8f2916 : resolve T_321AC0000000007 ⟨[24], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw