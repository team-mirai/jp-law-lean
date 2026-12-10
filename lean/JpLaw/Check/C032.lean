import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D006
import JpLaw.Data.D015
import JpLaw.Data.D016
import JpLaw.Data.D031
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 消防法施行令 24条1項: 「第四項」 → 消防法施行令 -/
theorem fail_336CO0000000037_546409cb : resolve T_336CO0000000037 ⟨[21], some 4, none⟩ = .missingPara := by decide +kernel
/-- 社会福祉施設職員等退職手当共済法施行令 -条2項: 「第一条第六号」 → 社会福祉施設職員等退職手当共済法施行令 -/
theorem fail_336CO0000000286_fdef45be : resolve T_336CO0000000286 ⟨[1], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 児童扶養手当法施行令 6_3条2項: 「第六十条第三項」 → 労働者災害補償保険法 -/
theorem fail_336CO0000000405_9debd031 : resolve T_322AC0000000050 ⟨[60], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 児童扶養手当法施行令 6_3条2項: 「第六十条の四第四項」 → 労働者災害補償保険法 -/
theorem fail_336CO0000000405_9d39339d : resolve T_322AC0000000050 ⟨[60,4], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 児童扶養手当法施行令 6_3条2項: 「第六十三条第三項」 → 労働者災害補償保険法 -/
theorem fail_336CO0000000405_84120f88 : resolve T_322AC0000000050 ⟨[63], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 消防法施行規則 4_6条4項: 「第八項」 → 消防法施行規則 -/
theorem fail_336M50000008006_caa67920 : resolve T_336M50000008006 ⟨[4,6], some 8, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 4_6条4項: 「第十五項」 → 消防法施行規則 -/
theorem fail_336M50000008006_67b2e62b : resolve T_336M50000008006 ⟨[4,6], some 15, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 4_6条4項: 「第十七項」 → 消防法施行規則 -/
theorem fail_336M50000008006_007d3113 : resolve T_336M50000008006 ⟨[4,6], some 17, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 4_6条4項: 「第二十二項」 → 消防法施行規則 -/
theorem fail_336M50000008006_df365a35 : resolve T_336M50000008006 ⟨[4,6], some 22, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 31_5条4項: 「第八項」 → 消防法施行規則 -/
theorem fail_336M50000008006_d8bff7d4 : resolve T_336M50000008006 ⟨[31,5], some 8, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 31_5条4項: 「第十五項」 → 消防法施行規則 -/
theorem fail_336M50000008006_d82c6cae : resolve T_336M50000008006 ⟨[31,5], some 15, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 31_5条4項: 「第十七項」 → 消防法施行規則 -/
theorem fail_336M50000008006_36a33197 : resolve T_336M50000008006 ⟨[31,5], some 17, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 31_5条4項: 「第二十二項」 → 消防法施行規則 -/
theorem fail_336M50000008006_5237ff9f : resolve T_336M50000008006 ⟨[31,5], some 22, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 51_11_2条1項: 「第三項」 → 消防法施行規則 -/
theorem fail_336M50000008006_502ca07f : resolve T_336M50000008006 ⟨[51,11,2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 51_11_2条1項: 「第五項」 → 消防法施行規則 -/
theorem fail_336M50000008006_7f8bba67 : resolve T_336M50000008006 ⟨[51,11,2], some 5, none⟩ = .missingPara := by decide +kernel
/-- 消防法施行規則 51_11_2条1項: 「第七項」 → 消防法施行規則 -/
theorem fail_336M50000008006_fb4fd91c : resolve T_336M50000008006 ⟨[51,11,2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 11_4条1項: 「同項第三号」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律 -/
theorem fail_336M50000100001_e32fb4c7 : resolve T_335AC0000000145 ⟨[8,2], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 68_7条3項: 「第八項」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 -/
theorem fail_336M50000100001_1f80d067 : resolve T_336M50000100001 ⟨[68,7], some 8, none⟩ = .missingPara := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 114_74条1項: 「第百十四条の五十九の二」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 -/
theorem fail_336M50000100001_05f87848 : resolve T_336M50000100001 ⟨[114,59,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 125_2条1項: 「同条第三項」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 -/
theorem fail_336M50000100001_e2e10d22 : resolve T_336M50000100001 ⟨[125,3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 159_21条1項: 「第百四十八条第二項第八号」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 -/
theorem fail_336M50000100001_c458188a : resolve T_336M50000100001 ⟨[148], some 2, some [8]⟩ = .missingItem := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 175条1項: 「同項第七十八号」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律 -/
theorem fail_336M50000100001_1e0f41aa : resolve T_335AC0000000145 ⟨[39], some 1, some [78]⟩ = .missingItem := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 249_8条1項: 「第二百四十九条の四第一号」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律施行規則 -/
theorem fail_336M50000100001_52d21152 : resolve T_336M50000100001 ⟨[249,4], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 薬剤師法施行規則 13条1項: 「第三十八条第二項」 → 薬剤師法施行規則 -/
theorem fail_336M50000100005_bb2ca3ee : resolve T_336M50000100005 ⟨[38], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 薬剤師法施行規則 13条1項: 「同条第三項」 → 薬剤師法施行規則 -/
theorem fail_336M50000100005_eb681fb8 : resolve T_336M50000100005 ⟨[38], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 薬剤師法施行規則 14条1項: 「第二条第二号」 → 獣医療法 -/
theorem fail_336M50000100005_c8726412 : resolve T_404AC0000000046 ⟨[2], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 割賦販売法施行規則 85条1項: 「第三項第一号」 → 割賦販売法施行規則 -/
theorem fail_336M50000400095_176eb6ae : resolve T_336M50000400095 ⟨[85], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 公共用地の取得に関する特別措置法施行規則 8条1項: 「第四十四条第三項」 → 土地収用法 -/
theorem fail_336M50004000025_11391e42 : resolve T_326AC0100000219 ⟨[44], some 3, none⟩ = .missingPara := by decide +kernel

end JpLaw