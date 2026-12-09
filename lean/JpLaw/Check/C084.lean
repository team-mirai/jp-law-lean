import JpLaw.Basic
import JpLaw.Data.D027
import JpLaw.Data.D042
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 農林水産省組織規則 286_2条1項: 「第二百五十一条」 → 農林水産省組織規則 -/
theorem fail_413M60000200001_6d057ba4 : resolve T_413M60000200001 ⟨[251], none, none⟩ = .deletedArticle := by decide +kernel
/-- 独立行政法人農林水産消費安全技術センターの業務運営並びに財務及び会計に関する省令 -条1項: 「第一条第七号」 → 独立行政法人農林水産消費安全技術センターの業務運営並びに財務及び会計に関する省令 -/
theorem fail_413M60000200033_fd72ca83 : resolve T_413M60000200033 ⟨[1], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人家畜改良センターの業務運営、財務及び会計並びに人事管理に関する省令 -条1項: 「第一条第六号」 → 独立行政法人家畜改良センターの業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_413M60000200035_174bf8d5 : resolve T_413M60000200035 ⟨[1], none, some [6]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人家畜改良センターの業務運営、財務及び会計並びに人事管理に関する省令 -条1項: 「第七号」 → 独立行政法人家畜改良センターの業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_413M60000200035_2d4b7b89 : resolve T_413M60000200035 ⟨[1], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 農林中央金庫法施行規則 129条2項: 「第二条第十四号」 → 銀行法 -/
theorem fail_413M60000202016_f49a6a1c : resolve T_356AC0000000059 ⟨[2], none, some [14]⟩ = .missingItem := by decide +kernel
/-- 農林中央金庫法施行規則 129条2項: 「同条第十六号」 → 銀行法 -/
theorem fail_413M60000202016_e53a45da : resolve T_356AC0000000059 ⟨[2], none, some [16]⟩ = .missingItem := by decide +kernel
/-- 農林中央金庫法施行規則 3条1項: 「第三十九条第二項第十二号」 → 農林中央金庫法施行規則 -/
theorem fail_413M60000202016_0c92e2a6 : resolve T_413M60000202016 ⟨[39], some 2, some [12]⟩ = .missingItem := by decide +kernel
/-- 経済産業省組織規則 314条1項: 「前五号」に対応する条項が無い -/
theorem noante_413M60000400001_c991bf2c : (itemsBefore T_413M60000400001 [314] 1 [5]).any (fun n => decide (n < 5)) = true := by decide +kernel

end JpLaw