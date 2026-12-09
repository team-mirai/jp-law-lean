import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D047
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 歯科医師法 36条2項: 「第三十四条第二項」 → 歯科医師法 -/
theorem fail_323AC0000000202_d6769794 : resolve T_323AC0000000202 ⟨[34], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 歯科医師法 40条1項: 「第三十四条第一項」 → 歯科医師法 -/
theorem fail_323AC0000000202_6148e7a8 : resolve T_323AC0000000202 ⟨[34], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 水産業協同組合法 92条3項: 「同条第十三項」 → 水産業協同組合法 -/
theorem fail_323AC0000000242_704a8905 : resolve T_323AC0000000242 ⟨[34,2], some 13, none⟩ = .missingPara := by decide +kernel
/-- 水産業協同組合法 92条3項: 「第十四項」 → 水産業協同組合法 -/
theorem fail_323AC0000000242_30d5a9b2 : resolve T_323AC0000000242 ⟨[34,2], some 14, none⟩ = .missingPara := by decide +kernel
/-- 水産業協同組合法 105条3項: 「同条第十三項第一号」 → 水産業協同組合法 -/
theorem fail_323AC0000000242_9262e052 : resolve T_323AC0000000242 ⟨[34,2], some 13, some [1]⟩ = .missingPara := by decide +kernel
/-- 水産業協同組合法 105条3項: 「同項第二号」 → 水産業協同組合法 -/
theorem fail_323AC0000000242_d658bfed : resolve T_323AC0000000242 ⟨[34,2], some 13, some [2]⟩ = .missingPara := by decide +kernel
/-- 刑事訴訟法施行法 17条1項: 「第五号」 → 刑事訴訟法施行法 -/
theorem fail_323AC0000000249_db8b8bcf : resolve T_323AC0000000249 ⟨[17], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 刑事訴訟法施行法 17条1項: 「第七号」 → 刑事訴訟法施行法 -/
theorem fail_323AC0000000249_00406d11 : resolve T_323AC0000000249 ⟨[17], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 罰金等臨時措置法 -条3項: 「第四条」 → 罰金等臨時措置法 -/
theorem fail_323AC0000000251_a48e79c1 : resolve T_323AC0000000251 ⟨[4], none, none⟩ = .missingArticle := by decide +kernel
/-- 行政執行法人の労働関係に関する法律 3条1項: 「第五条第二項第八号」 → 行政執行法人の労働関係に関する法律 -/
theorem fail_323AC0000000257_16f5e801 : resolve T_323AC0000000257 ⟨[5], some 2, some [8]⟩ = .deletedArticle := by decide +kernel
/-- 行政執行法人の労働関係に関する法律 3条1項: 「第七条第一号」 → 行政執行法人の労働関係に関する法律 -/
theorem fail_323AC0000000257_40b0c857 : resolve T_323AC0000000257 ⟨[7], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 行政執行法人の労働関係に関する法律 3条1項: 「第二十四条の二第一項」 → 行政執行法人の労働関係に関する法律 -/
theorem fail_323AC0000000257_10fdc9c1 : resolve T_323AC0000000257 ⟨[24,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 行政執行法人の労働関係に関する法律 3条1項: 「第二項」 → 行政執行法人の労働関係に関する法律 -/
theorem fail_323AC0000000257_f67b9c80 : resolve T_323AC0000000257 ⟨[24,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 行政執行法人の労働関係に関する法律 3条1項: 「第二十七条の十三第二項」 → 行政執行法人の労働関係に関する法律 -/
theorem fail_323AC0000000257_c3ae35de : resolve T_323AC0000000257 ⟨[27,13], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 政治資金規正法 21_3条2項: 「前項第四号」 → 政治資金規正法 -/
theorem fail_323AC1000000194_fd3702f5 : resolve T_323AC1000000194 ⟨[21,3], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 政治資金規正法 21_3条2項: 「同項第二号」 → 政治資金規正法 -/
theorem fail_323AC1000000194_875d529a : resolve T_323AC1000000194 ⟨[21,3], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 政治資金規正法 21_3条5項: 「同項第三号」 → 政治資金規正法 -/
theorem fail_323AC1000000194_ef343c0e : resolve T_323AC1000000194 ⟨[21,3], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行令 22条1項: 「第二百九十二条第一項第二号」 → 児童福祉法 -/
theorem fail_323CO0000000074_4f516582 : resolve T_322AC0000000164 ⟨[292], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 児童福祉法施行令 22条1項: 「第三百二十八条」 → 児童福祉法 -/
theorem fail_323CO0000000074_11e742c4 : resolve T_322AC0000000164 ⟨[328], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉法施行令 24条1項: 「第三百二十八条」 → 障害者の日常生活及び社会生活を総合的に支援するための法律 -/
theorem fail_323CO0000000074_ddd89f22 : resolve T_417AC0000000123 ⟨[328], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉法施行令 44_12条1項: 「第四十四条の八第二項第二号」 → 児童福祉法施行令 -/
theorem fail_323CO0000000074_904a03df : resolve T_323CO0000000074 ⟨[44,8], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行令 44_12条1項: 「第三号」 → 児童福祉法施行令 -/
theorem fail_323CO0000000074_f6d0a66a : resolve T_323CO0000000074 ⟨[44,8], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行令 44_12条1項: 「第七号」 → 児童福祉法施行令 -/
theorem fail_323CO0000000074_49f27a60 : resolve T_323CO0000000074 ⟨[44,8], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 海上保安庁法施行令 1条1項: 「第三十四条」 → 海上保安庁法 -/
theorem fail_323CO0000000096_525084e2 : resolve T_323AC0000000028 ⟨[34], none, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産上の家屋の譲渡等に関する登記取扱手続 4条2項: 「第四十六条ノ二」 → 不動産登記法 -/
theorem fail_323M40000001068_aed710ae : resolve T_416AC0000000123 ⟨[46,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産上の家屋の譲渡等に関する登記取扱手続 4条2項: 「第五十条第三項」 → 不動産登記法 -/
theorem fail_323M40000001068_9e4ff637 : resolve T_416AC0000000123 ⟨[50], some 3, none⟩ = .missingPara := by decide +kernel
/-- 連合国財産上の家屋の譲渡等に関する登記取扱手続 4条2項: 「第六十条ノ二」 → 不動産登記法 -/
theorem fail_323M40000001068_75a0b137 : resolve T_416AC0000000123 ⟨[60,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産上の家屋の譲渡等に関する登記取扱手続 4条2項: 「第六十三条ノ三」 → 不動産登記法 -/
theorem fail_323M40000001068_dfd9a2aa : resolve T_416AC0000000123 ⟨[63,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律第四条第四項の規定による東亜火災海上保険株式会社の損失及び利益決定の基準等に関する件 5条1項: 「第六号」 → 生命保険中央会及び損害保険中央会の保険業務に関する権利義務の承継等に関する法律第四条第四項の規定による東亜火災海上保険株式会社の損失及び利益決定の基準等に関する件 -/
theorem fail_323M40000040009_be8d5e09 : resolve T_323M40000040009 ⟨[5], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行規則 5_2_3条4項: 「同項第七号」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_b5e105bd : resolve T_323M40000100011 ⟨[5,2,3], some 3, some [7]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行規則 6_2_3条3項: 「第一号」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_5947cf8c : resolve T_323M40000100011 ⟨[6,2,3], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行規則 6_2_3条3項: 「第五号」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_62c88bd7 : resolve T_323M40000100011 ⟨[6,2,3], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行規則 6_2_3条3項: 「同項第五号」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_58b82c10 : resolve T_323M40000100011 ⟨[6,2,3], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行規則 6_3条3項: 「同項第七号」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_ac5495b1 : resolve T_323M40000100011 ⟨[6,3], some 2, some [7]⟩ = .missingItem := by decide +kernel
/-- 児童福祉法施行規則 7_5条1項: 「同条第六項」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_9be096bd : resolve T_323M40000100011 ⟨[25,24,3], some 6, none⟩ = .missingPara := by decide +kernel
/-- 児童福祉法施行規則 24条1項: 「第七十三条第一項」 → 児童福祉法 -/
theorem fail_323M40000100011_4c785f5b : resolve T_322AC0000000164 ⟨[73], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉法施行規則 36_30_6_8条2項: 「第三十三条の二十三の三第二項」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_b5bbd53e : resolve T_323M40000100011 ⟨[33,23,3], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 児童福祉法施行規則 36_41条2項: 「第三号」 → 児童福祉法施行規則 -/
theorem fail_323M40000100011_391c6ad2 : resolve T_323M40000100011 ⟨[36,41], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 食品衛生法施行規則 66_2条5項: 「第九号」 → 食品衛生法施行規則 -/
theorem fail_323M40000100023_45697de3 : resolve T_323M40000100023 ⟨[66,2], some 4, some [9]⟩ = .missingItem := by decide +kernel
/-- 食品衛生法施行規則 71条1項: 「第三号」 → 食品衛生法施行規則 -/
theorem fail_323M40000100023_8e7dcde6 : resolve T_323M40000100023 ⟨[71], some 1, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw