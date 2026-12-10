import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D039
import JpLaw.Data.D068
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 厚生労働省組織令 7条2項: 「同項第十七号」 → 特定石綿被害建設業務労働者等に対する給付金等の支給に関する法律 -/
theorem fail_412CO0000000252_8023abdd : resolve T_503AC1000000074 ⟨[12], some 1, some [17]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織令 7条2項: 「同項第十九号」 → 特定石綿被害建設業務労働者等に対する給付金等の支給に関する法律 -/
theorem fail_412CO0000000252_19ce71b9 : resolve T_503AC1000000074 ⟨[12], some 1, some [19]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織令 35条1項: 「第百四条」 → 医療法 -/
theorem fail_412CO0000000252_fbfbb1a2 : resolve T_323AC0000000205 ⟨[104], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生労働省組織令 35条1項: 「第百五十条」 → 医療法 -/
theorem fail_412CO0000000252_89ddac56 : resolve T_323AC0000000205 ⟨[150], none, none⟩ = .missingArticle := by decide +kernel
/-- 経済産業省組織令 103_2条1項: 「第二号」 → 経済産業省組織令 -/
theorem fail_412CO0000000254_832b9924 : resolve T_412CO0000000254 ⟨[103,2], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 経済産業省組織令 103_2条1項: 「第四号」 → 経済産業省組織令 -/
theorem fail_412CO0000000254_e84b755a : resolve T_412CO0000000254 ⟨[103,2], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 中央教育審議会令 7条3項: 「第五号」 → 中央教育審議会令 -/
theorem fail_412CO0000000280_3d357f60 : resolve T_412CO0000000280 ⟨[7], some 3, some [5]⟩ = .missingItem := by decide +kernel

end JpLaw