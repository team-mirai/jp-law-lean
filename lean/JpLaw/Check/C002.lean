import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D003
import JpLaw.Data.D057
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 健康保険法 65条2項: 「第四項第二号」 → 医療法 -/
theorem fail_211AC0000000070_1767fa40 : resolve T_323AC0000000205 ⟨[7], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 健康保険法 108条1項: 「第三項」 → 健康保険法 -/
theorem fail_211AC0000000070_52b26482 : resolve T_211AC0000000070 ⟨[103], some 3, none⟩ = .missingPara := by decide +kernel
/-- 健康保険法 108条1項: 「第四項」 → 健康保険法 -/
theorem fail_211AC0000000070_e23b3ba5 : resolve T_211AC0000000070 ⟨[103], some 4, none⟩ = .missingPara := by decide +kernel
/-- 日本銀行政府有価証券取扱規程 34条1項: 「第五号」 → 日本銀行政府有価証券取扱規程 -/
theorem fail_211M10000040011_bd9bd7a1 : resolve T_211M10000040011 ⟨[34], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 日本銀行政府有価証券取扱規程 34条1項: 「第六号」 → 日本銀行政府有価証券取扱規程 -/
theorem fail_211M10000040011_a6f81c55 : resolve T_211M10000040011 ⟨[34], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 恩給法 89条2項: 「第十八条第二項」 → 恩給法 -/
theorem fail_212AC0000000048_d892d8e1 : resolve T_212AC0000000048 ⟨[18], some 2, none⟩ = .missingPara := by decide +kernel
/-- 恩給法 89条4項: 「第十八条第三項」 → 恩給法 -/
theorem fail_212AC0000000048_8c25d92e : resolve T_212AC0000000048 ⟨[18], some 3, none⟩ = .missingPara := by decide +kernel
/-- 恩給法 104条1項: 「第八十五条」 → 恩給法 -/
theorem fail_212AC0000000048_84a64b24 : resolve T_212AC0000000048 ⟨[85], none, none⟩ = .missingArticle := by decide +kernel
/-- 陪審法 112条3項: 「第二百八条」 → 非訟事件手続法 -/
theorem fail_212AC0000000050_831afe64 : resolve T_423AC0000000051 ⟨[208], none, none⟩ = .missingArticle := by decide +kernel
/-- 恩給給与規則 2_8条1項: 「第三項」 → 恩給給与規則 -/
theorem fail_212IO0000000369_31216165 : resolve T_212IO0000000369 ⟨[2,8], some 3, none⟩ = .missingPara := by decide +kernel
/-- 恩給給与規則 32条2項: 「第三項」 → 恩給給与規則 -/
theorem fail_212IO0000000369_55a2a526 : resolve T_212IO0000000369 ⟨[32], some 3, none⟩ = .missingPara := by decide +kernel
/-- 恩給金額分担及国庫納金収入等取扱規則 15条1項: 「第十八条第二項」 → 恩給法 -/
theorem fail_212IO0000000439_d892d8e1 : resolve T_212AC0000000048 ⟨[18], some 2, none⟩ = .missingPara := by decide +kernel
/-- 恩給金額分担及国庫納金収入等取扱規則 16条1項: 「第十八条第三項」 → 恩給法 -/
theorem fail_212IO0000000439_8c25d92e : resolve T_212AC0000000048 ⟨[18], some 3, none⟩ = .missingPara := by decide +kernel
/-- 軌道法施行規則 6条1項: 「第四号」 → 軌道法施行規則 -/
theorem fail_212M10000808000_996c6699 : resolve T_212M10000808000 ⟨[6], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 軌道法施行規則 6条1項: 「第五号」 → 軌道法施行規則 -/
theorem fail_212M10000808000_7e2bc54f : resolve T_212M10000808000 ⟨[6], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 軌道法施行規則 37条1項: 「第十九条の二」 → 軌道法 -/
theorem fail_212M10000808000_d8e1d459 : resolve T_210AC0000000076 ⟨[19,2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 健康保険法施行規則 1_3条1項: 「第百三十五条の二第二項第一号」 → 健康保険法施行規則 -/
theorem fail_215M10000008036_1a7c4526 : resolve T_215M10000008036 ⟨[135,2], some 2, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw