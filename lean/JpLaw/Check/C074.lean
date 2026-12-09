import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D028
import JpLaw.Data.D037
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 装置型式指定規則 4条2項: 「第九〇〇一号」 → 装置型式指定規則 -/
theorem fail_410M50000800066_79fce965 : resolve T_410M50000800066 ⟨[4], some 2, some [9001]⟩ = .missingItem := by decide +kernel
/-- 装置型式指定規則 5条2項: 「第二号の二」 → 装置型式指定規則 -/
theorem fail_410M50000800066_636e907d : resolve T_410M50000800066 ⟨[5], some 2, some [2,2]⟩ = .missingItem := by decide +kernel
/-- 装置型式指定規則 5条2項: 「第三号」 → 装置型式指定規則 -/
theorem fail_410M50000800066_749e720e : resolve T_410M50000800066 ⟨[5], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 装置型式指定規則 5条3項: 「第三号」 → 装置型式指定規則 -/
theorem fail_410M50000800066_7e3ef7b8 : resolve T_410M50000800066 ⟨[5], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 装置型式指定規則 8条2項: 「前項第一号」 → 装置型式指定規則 -/
theorem fail_410M50000800066_40c5bd63 : resolve T_410M50000800066 ⟨[8], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 装置型式指定規則 8条3項: 「第一項第三号」 → 装置型式指定規則 -/
theorem fail_410M50000800066_8908626a : resolve T_410M50000800066 ⟨[8], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 交通安全活動推進センターに関する規則 5条2項: 「同条第二項」 → 交通安全活動推進センターに関する規則 -/
theorem fail_410M50400000003_dd499da8 : resolve T_410M50400000003 ⟨[8], some 2, none⟩ = .missingPara := by decide +kernel
/-- 交通安全活動推進センターに関する規則 5条2項: 「同条第三項」 → 交通安全活動推進センターに関する規則 -/
theorem fail_410M50400000003_5c1ce045 : resolve T_410M50400000003 ⟨[8], some 3, none⟩ = .missingPara := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律施行規則 17条1項: 「第二百二十二条第一項」 → 商法 -/
theorem fail_410R00000005002_44a399da : resolve T_132AC0000000048 ⟨[222], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律施行規則 23条3項: 「第二十一条の二第二項」 → 銀行法施行規則 -/
theorem fail_410R00000005002_c21c8c16 : resolve T_357M50000040010 ⟨[21,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律施行規則 23条3項: 「第二十条の二第二項」 → 長期信用銀行法施行規則 -/
theorem fail_410R00000005002_98f7a875 : resolve T_357M50000040013 ⟨[20,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の再生のための緊急措置に関する法律施行規則 23条3項: 「第二十一条の二第三項」 → 信用金庫法施行規則 -/
theorem fail_410R00000005002_5ba56490 : resolve T_357M50000040015 ⟨[21,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 金融機能の早期健全化のための緊急措置に関する法律施行規則 3条7項: 「第五条の二第一項第四号」 → 長期信用銀行法施行規則 -/
theorem fail_410R00000005003_6c0137cc : resolve T_357M50000040013 ⟨[5,2], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 地方特例交付金等の地方財政の特別措置に関する法律 1条1項: 「第十七条」 → 地方特例交付金等の地方財政の特別措置に関する法律 -/
theorem fail_411AC0000000017_cffe22a4 : resolve T_411AC0000000017 ⟨[17], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方特例交付金等の地方財政の特別措置に関する法律 2条1項: 「同条第一項第一号」 → 地方特例交付金等の地方財政の特別措置に関する法律 -/
theorem fail_411AC0000000017_81378143 : resolve T_411AC0000000017 ⟨[2], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方特例交付金等の地方財政の特別措置に関する法律 2条1項: 「同項第四号」 → 地方特例交付金等の地方財政の特別措置に関する法律 -/
theorem fail_411AC0000000017_054b27c5 : resolve T_411AC0000000017 ⟨[2], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 行政機関の保有する情報の公開に関する法律 -条1項: 「第四十条」 → 行政機関の保有する情報の公開に関する法律 -/
theorem fail_411AC0000000042_69849c1e : resolve T_411AC0000000042 ⟨[40], none, none⟩ = .missingArticle := by decide +kernel
/-- 行政機関の保有する情報の公開に関する法律 -条1項: 「第四十二条」 → 行政機関の保有する情報の公開に関する法律 -/
theorem fail_411AC0000000042_2428c941 : resolve T_411AC0000000042 ⟨[42], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw