import JpLaw.Basic
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D034
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 国家公務員共済組合法施行規則 99条3項: 「同項第二号」 → 国家公務員共済組合法施行規則 -/
theorem fail_333M50000040054_1e638c85 : resolve T_333M50000040054 ⟨[102,2], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法施行規則 115_11条4項: 「同項第九号」 → 国家公務員共済組合法施行規則 -/
theorem fail_333M50000040054_14f2660b : resolve T_333M50000040054 ⟨[115,11], some 2, some [9]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法施行規則 115_11条4項: 「同項第十号」 → 国家公務員共済組合法施行規則 -/
theorem fail_333M50000040054_d0268a22 : resolve T_333M50000040054 ⟨[115,11], some 2, some [10]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法施行規則 115_11条4項: 「同項第十二号」 → 国家公務員共済組合法施行規則 -/
theorem fail_333M50000040054_3a01e528 : resolve T_333M50000040054 ⟨[115,11], some 2, some [12]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合法施行規則 120_6条1項: 「第百二条の二の二」 → 国家公務員共済組合法 -/
theorem fail_333M50000040054_8a64545e : resolve T_333AC0000000128 ⟨[102,2,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員共済組合法施行規則 -条17項: 「第五条第二号」 → 国家公務員共済組合法施行規則 -/
theorem fail_333M50000040054_6415695d : resolve T_333M50000040054 ⟨[5], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 学校保健安全法施行規則 7条1項: 「第九項」 → 学校保健安全法施行規則 -/
theorem fail_333M50000080018_c276e7f4 : resolve T_333M50000080018 ⟨[7], some 9, none⟩ = .missingPara := by decide +kernel
/-- 学校保健安全法施行規則 13条3項: 「第六号」 → 学校保健安全法施行規則 -/
theorem fail_333M50000080018_aac89969 : resolve T_333M50000080018 ⟨[13], some 3, some [6]⟩ = .missingItem := by decide +kernel
/-- 学校保健安全法施行規則 13条3項: 「第七号」 → 学校保健安全法施行規則 -/
theorem fail_333M50000080018_933ca05c : resolve T_333M50000080018 ⟨[13], some 3, some [7]⟩ = .missingItem := by decide +kernel
/-- 学校保健安全法施行規則 13条3項: 「第十一号」 → 学校保健安全法施行規則 -/
theorem fail_333M50000080018_d4cd0592 : resolve T_333M50000080018 ⟨[13], some 3, some [11]⟩ = .missingItem := by decide +kernel
/-- 臨床検査技師等に関する法律施行規則 21条1項: 「第五項」 → 臨床検査技師等に関する法律施行規則 -/
theorem fail_333M50000100024_2c8a0b93 : resolve T_333M50000100024 ⟨[17,2], some 5, none⟩ = .missingPara := by decide +kernel
/-- 国民健康保険法施行規則 32_14条1項: 「第七十四条の三」 → 国家公務員共済組合法 -/
theorem fail_333M50000100053_0b34e13f : resolve T_333AC0000000128 ⟨[74,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 国民健康保険法施行規則 32_14条1項: 「第七十六条の三」 → 地方公務員等共済組合法 -/
theorem fail_333M50000100053_71bd64db : resolve T_337AC0000000152 ⟨[76,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 工業用水道施設の技術的基準を定める省令 -条2項: 「第四号」 → 工業用水道施設の技術的基準を定める省令 -/
theorem fail_333M50000400119_3722c6aa : resolve T_333M50000400119 ⟨[1], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 工業用水道施設の技術的基準を定める省令 -条2項: 「第二項」 → 工業用水道施設の技術的基準を定める省令 -/
theorem fail_333M50000400119_96e3109e : resolve T_333M50000400119 ⟨[1], some 2, none⟩ = .missingPara := by decide +kernel
/-- 工業用水道施設の技術的基準を定める省令 -条2項: 「第三条第一号」 → 工業用水道施設の技術的基準を定める省令 -/
theorem fail_333M50000400119_54b0bb1b : resolve T_333M50000400119 ⟨[3], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 工業用水道施設の技術的基準を定める省令 -条2項: 「第四号」 → 工業用水道施設の技術的基準を定める省令 -/
theorem fail_333M50000400119_4e57e194 : resolve T_333M50000400119 ⟨[3], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 工業用水道施設の技術的基準を定める省令 -条2項: 「第四号」 → 工業用水道施設の技術的基準を定める省令 -/
theorem fail_333M50000400119_1ed2e187 : resolve T_333M50000400119 ⟨[5], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 特定港湾施設整備特別措置法 -条2項: 「同条第二項」 → 特定港湾施設整備特別措置法 -/
theorem fail_334AC0000000067_25f5e61d : resolve T_334AC0000000067 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 特許法 15条1項: 「第五条第四号」 → 民事訴訟法 -/
theorem fail_334AC0000000121_43039f16 : resolve T_408AC0000000109 ⟨[5], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 接収貴金属等の処理に関する法律 8条1項: 「前条第三項」 → 接収貴金属等の処理に関する法律 -/
theorem fail_334AC0000000135_8bf87f57 : resolve T_334AC0000000135 ⟨[7], some 3, none⟩ = .missingPara := by decide +kernel
/-- 接収貴金属等の処理に関する法律 14条1項: 「同条第四項」 → 接収貴金属等の処理に関する法律 -/
theorem fail_334AC0000000135_5a2b8be8 : resolve T_334AC0000000135 ⟨[13], some 4, none⟩ = .missingPara := by decide +kernel
/-- 中小企業退職金共済法 31_2条9項: 「第七項」 → 中小企業退職金共済法 -/
theorem fail_334AC0000000160_07eb113f : resolve T_334AC0000000160 ⟨[30], some 7, none⟩ = .missingPara := by decide +kernel

end JpLaw