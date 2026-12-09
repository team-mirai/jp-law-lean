import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D043
import JpLaw.Data.D054
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 社会保障協定の実施に伴う国民年金法施行規則及び厚生年金保険法施行規則の特例等に関する省令 34条1項: 「第二十八条第三項」 → 厚生年金保険制度及び農林漁業団体職員共済組合制度の統合を図るための農林漁業団体職員共済組合法等を廃止する等の法律の施行に伴う存続組合が支給する特例一時金等に関する政令 -/
theorem fail_420M60000100002_b31ce12e : resolve T_414CO0000000045 ⟨[28], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 全国健康保険協会の財務及び会計に関する省令 2条1項: 「同項第一号」 → 全国健康保険協会の財務及び会計に関する省令 -/
theorem fail_420M60000100144_083cdbb6 : resolve T_420M60000100144 ⟨[10], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 全国健康保険協会の財務及び会計に関する省令 2条1項: 「第三号」 → 全国健康保険協会の財務及び会計に関する省令 -/
theorem fail_420M60000100144_23cdd12a : resolve T_420M60000100144 ⟨[10], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 水産業協同組合法施行規則 94条3項: 「第一項第一号」 → 水産業協同組合法施行規則 -/
theorem fail_420M60000200010_0ed092fd : resolve T_420M60000200010 ⟨[94], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 水産業協同組合法施行規則 154条1項: 「第二百二十四条第一項第二十一号」 → 水産業協同組合法施行規則 -/
theorem fail_420M60000200010_70a00a6e : resolve T_420M60000200010 ⟨[224], some 1, some [21]⟩ = .missingItem := by decide +kernel
/-- 水産業協同組合法施行規則 163条1項: 「第百七十四条第三項」 → 水産業協同組合法施行規則 -/
theorem fail_420M60000200010_fe6ddbed : resolve T_420M60000200010 ⟨[174], some 3, none⟩ = .missingPara := by decide +kernel
/-- 水産業協同組合法施行規則 210_2条3項: 「前項第一号」 → 水産業協同組合法施行規則 -/
theorem fail_420M60000200010_f02791a6 : resolve T_420M60000200010 ⟨[210,2], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 水産業協同組合法施行規則 210_2条3項: 「第三号」 → 水産業協同組合法施行規則 -/
theorem fail_420M60000200010_7d0e0e4e : resolve T_420M60000200010 ⟨[210,2], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 水産業協同組合法施行規則 228条1項: 「第百二十八条の五第一号」 → 水産業協同組合法 -/
theorem fail_420M60000200010_5d66eb3b : resolve T_323AC0000000242 ⟨[128,5], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 経済産業省・財務省関係株式会社商工組合中央金庫法施行規則 3条1項: 「第六号」 → 経済産業省・財務省関係株式会社商工組合中央金庫法施行規則 -/
theorem fail_420M60000440001_d749ddb2 : resolve T_420M60000440001 ⟨[4], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 電子情報処理組織による輸出入等関連業務の処理等に関する法律施行令第一条第五項第一号の申請等又は処分通知等を定める省令 -条1項: 「第二十五条第一項第一号」 → 外国為替及び外国貿易法 -/
theorem fail_420M60000440003_44709603 : resolve T_324AC0000000228 ⟨[25], some 1, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw