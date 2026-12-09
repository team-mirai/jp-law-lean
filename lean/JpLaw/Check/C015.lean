import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D002
import JpLaw.Data.D005
import JpLaw.Data.D006
import JpLaw.Data.D007
import JpLaw.Data.D031
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- あん摩マツサージ指圧師、はり師及びきゆう師に係る学校養成施設認定規則 1条1項: 「第十八条の二第一項」 → あん摩マツサージ指圧師、はり師、きゆう師等に関する法律 -/
theorem fail_326M50000180002_9dc9b592 : resolve T_322AC0000000217 ⟨[18,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- あん摩マツサージ指圧師、はり師及びきゆう師に係る学校養成施設認定規則 2条1項: 「第十八条」 → あん摩マツサージ指圧師、はり師、きゆう師等に関する法律 -/
theorem fail_326M50000180002_19768bd6 : resolve T_322AC0000000217 ⟨[18], none, none⟩ = .missingArticle := by decide +kernel
/-- あん摩マツサージ指圧師、はり師及びきゆう師に係る学校養成施設認定規則 5条1項: 「第十八条の二第二項」 → あん摩マツサージ指圧師、はり師、きゆう師等に関する法律 -/
theorem fail_326M50000180002_9e346390 : resolve T_322AC0000000217 ⟨[18,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 採石法施行規則 24条1項: 「同条第二項」 → 採石法施行規則 -/
theorem fail_326M50000400006_d1b8d2a5 : resolve T_326M50000400006 ⟨[7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 採石法施行規則 24条1項: 「第三項」 → 採石法施行規則 -/
theorem fail_326M50000400006_d8d318cc : resolve T_326M50000400006 ⟨[7], some 3, none⟩ = .missingPara := by decide +kernel
/-- モーターボート競走法施行規則 2条2項: 「第三十一条第七項」 → 暴力団員による不当な行為の防止等に関する法律 -/
theorem fail_326M50000800059_7c69a56f : resolve T_403AC0000000077 ⟨[31], some 7, none⟩ = .missingPara := by decide +kernel
/-- モーターボート競走法施行規則 2条2項: 「第二百八条の三」 → 刑法 -/
theorem fail_326M50000800059_2bc46c8d : resolve T_140AC0000000045 ⟨[208,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 自動車登録番号標交付代行者規則 2条2項: 「第百六十七条」 → 商法 -/
theorem fail_326M50000800069_af484b14 : resolve T_132AC0000000048 ⟨[167], none, none⟩ = .deletedArticle := by decide +kernel
/-- 道路運送車両法施行規則 35_3条1項: 「第四十三条の二第十号の二」 → 道路運送車両法施行規則 -/
theorem fail_326M50000800074_5d67c36f : resolve T_326M50000800074 ⟨[43,2], none, some [10,2]⟩ = .missingItem := by decide +kernel
/-- 道路運送車両法施行規則 54条2項: 「第二項第二号」 → 道路運送車両法施行規則 -/
theorem fail_326M50000800074_88329225 : resolve T_326M50000800074 ⟨[54], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 道路運送車両法施行規則 54条2項: 「第三号」 → 道路運送車両法施行規則 -/
theorem fail_326M50000800074_00b2efaa : resolve T_326M50000800074 ⟨[54], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 道路運送法施行規則 75条1項: 「第二十五条」 → 道路運送法施行法 -/
theorem fail_326M50000800075_02875020 : resolve T_326AC0000000184 ⟨[25], none, none⟩ = .missingArticle := by decide +kernel
/-- 道路運送法施行規則 75条1項: 「第百二十五条」 → 道路運送法 -/
theorem fail_326M50000800075_4e949588 : resolve T_326AC0000000183 ⟨[125], none, none⟩ = .missingArticle := by decide +kernel
/-- 自動車型式指定規則 3条2項: 「第九〇〇一号」 → 自動車型式指定規則 -/
theorem fail_326M50000800085_74d37ac5 : resolve T_326M50000800085 ⟨[3], some 2, some [9001]⟩ = .missingItem := by decide +kernel
/-- 自動車型式指定規則 6条2項: 「第一項第二号」 → 自動車型式指定規則 -/
theorem fail_326M50000800085_209fa629 : resolve T_326M50000800085 ⟨[6], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 自動車型式指定規則 6条4項: 「第一項第五号」 → 自動車型式指定規則 -/
theorem fail_326M50000800085_56d27eb6 : resolve T_326M50000800085 ⟨[6], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 船舶職員及び小型船舶操縦者法施行規則 129条1項: 「第二号」 → 船舶職員及び小型船舶操縦者法施行規則 -/
theorem fail_326M50000800091_1e58ea5a : resolve T_326M50000800091 ⟨[129], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 船舶職員及び小型船舶操縦者法施行規則 130条1項: 「第三号」 → 船舶職員及び小型船舶操縦者法施行規則 -/
theorem fail_326M50000800091_e29e0e6d : resolve T_326M50000800091 ⟨[130], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 港湾法施行規則 38条1項: 「第五十五条の三の四第二項」 → 港湾法 -/
theorem fail_326M50000800098_a7f11031 : resolve T_325AC0000000218 ⟨[55,3,4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 自動車道事業規則 40条1項: 「第二十五条」 → 道路運送法施行法 -/
theorem fail_326M50004800002_02875020 : resolve T_326AC0000000184 ⟨[25], none, none⟩ = .missingArticle := by decide +kernel
/-- 自動車道事業規則 40条1項: 「第百二十五条」 → 道路運送法 -/
theorem fail_326M50004800002_4e949588 : resolve T_326AC0000000183 ⟨[125], none, none⟩ = .missingArticle := by decide +kernel
/-- 鉱業等に係る土地利用の調整手続等に関する法律の施行等に関する規則 11_8条1項: 「第十六条の二第七項」 → 鉱業等に係る土地利用の調整手続等に関する法律の施行等に関する規則 -/
theorem fail_326R00000004002_b82cfca8 : resolve T_326R00000004002 ⟨[16,2], some 7, none⟩ = .missingPara := by decide +kernel

end JpLaw