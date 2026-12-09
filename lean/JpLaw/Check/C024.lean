import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D012
import JpLaw.Data.D014
import JpLaw.Data.D052
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 市警察の廃止に伴う経過措置に関する政令 -条1項: 「第一条」 → 市警察の廃止に伴う経過措置に関する政令 -/
theorem fail_330CO0000000079_93461bfd : resolve T_330CO0000000079 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 自動車損害賠償保障法施行令 -条1項: 「第十七条」 → 自動車損害賠償保障法施行令 -/
theorem fail_330CO0000000286_bf3ffc56 : resolve T_330CO0000000286 ⟨[17], none, none⟩ = .deletedArticle := by decide +kernel
/-- 奄美群島の復帰に伴う琉球政府等の職員の恩給等の特別措置に関する政令 3条3項: 「第六十九条第一項第二号」 → 国家公務員共済組合法 -/
theorem fail_330CO0000000298_4b17090a : resolve T_333AC0000000128 ⟨[69], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 歳入歳出外の国庫内移換に関する規則 2条1項: 「同条第四項」 → 特別会計に関する法律 -/
theorem fail_330M50000040014_d8810e81 : resolve T_419AC0000000023 ⟨[116], some 4, none⟩ = .missingPara := by decide +kernel
/-- 労働者災害補償保険法施行規則 18_3_11条1項: 「第三項」 → 労働者災害補償保険法施行規則 -/
theorem fail_330M50002000022_d2cbb384 : resolve T_330M50002000022 ⟨[15,3], some 3, none⟩ = .missingPara := by decide +kernel
/-- 労働者災害補償保険法施行規則 31条1項: 「第三号」 → 労働者災害補償保険法施行規則 -/
theorem fail_330M50002000022_fd0bf88f : resolve T_330M50002000022 ⟨[31], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 労働者災害補償保険法施行規則 35条1項: 「第五号」 → 労働者災害補償保険法施行規則 -/
theorem fail_330M50002000022_54473f05 : resolve T_330M50002000022 ⟨[35], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 労働者災害補償保険法施行規則 35条1項: 「第七号」 → 労働者災害補償保険法施行規則 -/
theorem fail_330M50002000022_2407f22c : resolve T_330M50002000022 ⟨[35], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 労働者災害補償保険法施行規則 39条1項: 「第百四十一条第一項」 → 労働基準法 -/
theorem fail_330M50002000022_6ff24d53 : resolve T_322AC0000000049 ⟨[141], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 物品管理法 35条1項: 「第二十五条」 → 物品管理法 -/
theorem fail_331AC0000000113_921bfc60 : resolve T_331AC0000000113 ⟨[25], none, none⟩ = .deletedArticle := by decide +kernel
/-- 物品管理法 35条1項: 「第三十四条」 → 物品管理法 -/
theorem fail_331AC0000000113_3d863168 : resolve T_331AC0000000113 ⟨[34], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw