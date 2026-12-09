import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D006
import JpLaw.Data.D007
import JpLaw.Data.D046
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 港湾法施行令 9_3条1項: 「同条第六号」 → 港湾法施行令 -/
theorem fail_326CO0000000004_e84afa7b : resolve T_326CO0000000004 ⟨[5], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 港湾法施行令 9_3条1項: 「同条第八号」 → 港湾法施行令 -/
theorem fail_326CO0000000004_403bc2a7 : resolve T_326CO0000000004 ⟨[5], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 連合国財産の返還等に関する政令 26条1項: 「第七号」 → 国有財産法 -/
theorem fail_326CO0000000006_2e3b70c9 : resolve T_323AC0000000073 ⟨[2], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 連合国財産の返還等に関する政令 28条1項: 「第二条第一項」 → 土地改良法施行法 -/
theorem fail_326CO0000000006_1ba6b7ec : resolve T_324AC0000000196 ⟨[2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 14条1項: 「第三項」 → 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 -/
theorem fail_326CO0000000040_da4721e9 : resolve T_326CO0000000040 ⟨[6], some 3, none⟩ = .missingPara := by decide +kernel
/-- 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 14条1項: 「第二十七条」 → 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 -/
theorem fail_326CO0000000040_823a31bb : resolve T_326CO0000000040 ⟨[27], none, none⟩ = .missingArticle := by decide +kernel
/-- 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 14条1項: 「第十八条第一項」 → 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 -/
theorem fail_326CO0000000040_38646ee4 : resolve T_326CO0000000040 ⟨[18], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 14条1項: 「第十九条第一項」 → 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 -/
theorem fail_326CO0000000040_ac132001 : resolve T_326CO0000000040 ⟨[19], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 14条1項: 「第三十九条」 → 朝鮮総督府交通局共済組合の本邦内にある財産の整理に関する政令 -/
theorem fail_326CO0000000040_9318e0fb : resolve T_326CO0000000040 ⟨[39], none, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良登記令 -条4項: 「第三十九条第一項」 → 土地改良登記令 -/
theorem fail_326CO0000000146_cabe71bd : resolve T_326CO0000000146 ⟨[39], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良登記令 -条4項: 「第四十二条第一項」 → 土地改良登記令 -/
theorem fail_326CO0000000146_07c89fb0 : resolve T_326CO0000000146 ⟨[42], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 自動車登録令 -条1項: 「第四十一条」 → 自動車登録令 -/
theorem fail_326CO0000000256_960d52ab : resolve T_326CO0000000256 ⟨[41], none, none⟩ = .deletedArticle := by decide +kernel
/-- 出入国管理及び難民認定法 2_2条1項: 「第一号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_a9dcfcde : resolve T_326CO0000000319 ⟨[2,2], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 2_2条1項: 「第二号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_5836e44b : resolve T_326CO0000000319 ⟨[2,2], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 2_2条1項: 「第三号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_f9526405 : resolve T_326CO0000000319 ⟨[2,2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 2_2条2項: 「第一号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_ded987a2 : resolve T_326CO0000000319 ⟨[2,2], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 2_2条2項: 「第二号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_ed5e10d7 : resolve T_326CO0000000319 ⟨[2,2], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 2_2条2項: 「第三号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_76a97121 : resolve T_326CO0000000319 ⟨[2,2], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 65条1項: 「第一項第九号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_3c04afbc : resolve T_326CO0000000319 ⟨[65], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 65条1項: 「第十号」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_399c514a : resolve T_326CO0000000319 ⟨[65], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 出入国管理及び難民認定法 68条2項: 「第三項」 → 出入国管理及び難民認定法 -/
theorem fail_326CO0000000319_efe0a015 : resolve T_326CO0000000319 ⟨[68], some 3, none⟩ = .missingPara := by decide +kernel
/-- 損害保険料率算出団体に関する法律施行令 2条1項: 「第五号」 → 損害保険料率算出団体に関する法律施行令 -/
theorem fail_326CO0000000389_26456198 : resolve T_326CO0000000389 ⟨[12], some 1, some [5]⟩ = .missingArticle := by decide +kernel
/-- 損害保険料率算出団体に関する法律施行令 2条1項: 「第十二条の二第五項」 → 損害保険料率算出団体に関する法律施行令 -/
theorem fail_326CO0000000389_0c391138 : resolve T_326CO0000000389 ⟨[12,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 損害保険料率算出団体に関する法律施行令 2条1項: 「第十九条の三」 → 損害保険料率算出団体に関する法律施行令 -/
theorem fail_326CO0000000389_d06305c3 : resolve T_326CO0000000389 ⟨[19,3], none, none⟩ = .missingArticle := by decide +kernel
/-- ガス事業生産動態統計調査規則 5_4条1項: 「第三条第三項」 → 経済産業省の所管する法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -/
theorem fail_326M50000002011_2c529fb8 : resolve T_415M60000400008 ⟨[3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 税理士法施行規則 2_2条1項: 「第百二十五条の二第一項」 → 税理士法 -/
theorem fail_326M50000040055_38c4c9c5 : resolve T_326AC1000000237 ⟨[125,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 連合国財産の返還等に関する政令の施行に関する命令 11条1項: 「第七号」 → 国有財産法 -/
theorem fail_326M50000042001_2e3b70c9 : resolve T_323AC0000000073 ⟨[2], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 社会福祉法施行規則 40_2条1項: 「第二号」 → 社会福祉法施行規則 -/
theorem fail_326M50000100028_ad6ef4e2 : resolve T_326M50000100028 ⟨[40,2], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 保健師助産師看護師法施行規則 5_3条1項: 「第二項」 → 出入国管理及び難民認定法 -/
theorem fail_326M50000100034_8bde2d4f : resolve T_326CO0000000319 ⟨[19,3], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw