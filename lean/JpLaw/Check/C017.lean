import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D008
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -条3項: 「第十条」 → 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -/
theorem fail_327CO0000000015_f3ce8272 : resolve T_327CO0000000015 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -条3項: 「第十四条」 → 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -/
theorem fail_327CO0000000015_5ce050ab : resolve T_327CO0000000015 ⟨[14], none, none⟩ = .missingArticle := by decide +kernel
/-- 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -条3項: 「第二十七条」 → 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -/
theorem fail_327CO0000000015_f0b77b2b : resolve T_327CO0000000015 ⟨[27], none, none⟩ = .missingArticle := by decide +kernel
/-- 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -条3項: 「第百三十四条」 → 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -/
theorem fail_327CO0000000015_351ea422 : resolve T_327CO0000000015 ⟨[134], none, none⟩ = .missingArticle := by decide +kernel
/-- 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -条3項: 「第百三十五条」 → 親族、相続等につき鹿児島県大島郡十島村に関する暫定措置の特例を定める政令 -/
theorem fail_327CO0000000015_4446ae23 : resolve T_327CO0000000015 ⟨[135], none, none⟩ = .missingArticle := by decide +kernel
/-- 鹿児島県大島郡十島村に関する文部省関係法令の適用及びこれに伴う経過措置等に関する政令 -条4項: 「第一項」 → 鹿児島県大島郡十島村に関する文部省関係法令の適用及びこれに伴う経過措置等に関する政令 -/
theorem fail_327CO0000000019_e526870d : resolve T_327CO0000000019 ⟨[0], some 1, none⟩ = .missingPara := by decide +kernel
/-- 鹿児島県大島郡十島村に関する文部省関係法令の適用及びこれに伴う経過措置等に関する政令 -条2項: 「前項」に対応する条項が無い -/
theorem noante_327CO0000000019_293e2740 : (parasBefore T_327CO0000000019 [0] 2).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 鹿児島県大島郡十島村に関する恩給法の適用及びこれに伴う経過措置に関する政令 2条1項: 「第五十九条」 → 鹿児島県大島郡十島村に関する恩給法の適用及びこれに伴う経過措置に関する政令 -/
theorem fail_327CO0000000138_779efe73 : resolve T_327CO0000000138 ⟨[59], none, none⟩ = .missingArticle := by decide +kernel
/-- 防衛省の職員の給与等に関する法律施行令 17_7条1項: 「第四十二条の二第一項」 → 健康保険法 -/
theorem fail_327CO0000000368_c25325ac : resolve T_211AC0000000070 ⟨[42,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 防衛省の職員の給与等に関する法律施行令 17_7条1項: 「第八条第十四項」 → 健康保険法 -/
theorem fail_327CO0000000368_f854ac33 : resolve T_211AC0000000070 ⟨[8], some 14, none⟩ = .missingPara := by decide +kernel
/-- 防衛省の職員の給与等に関する法律施行令 17_7条1項: 「第八条第二十六項」 → 健康保険法 -/
theorem fail_327CO0000000368_f35f342c : resolve T_211AC0000000070 ⟨[8], some 26, none⟩ = .missingPara := by decide +kernel
/-- 防衛省の職員の給与等に関する法律施行令 17_7条1項: 「第八条の二第一項」 → 健康保険法 -/
theorem fail_327CO0000000368_afeb607d : resolve T_211AC0000000070 ⟨[8,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 鹿児島県大島郡十島村の区域に関する法令の適用の経過措置に関する政令 -条1項: 「第二条」 → 鹿児島県大島郡十島村に関する所得税法等の適用及びこれに伴う経過措置に関する政令 -/
theorem fail_327CO0000000446_f8b88fb3 : resolve T_327CO0000000057 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 鹿児島県大島郡十島村の区域に関する法令の適用の経過措置に関する政令 -条1項: 「第七条」 → 鹿児島県大島郡十島村に関する所得税法等の適用及びこれに伴う経過措置に関する政令 -/
theorem fail_327CO0000000446_a4dd4e62 : resolve T_327CO0000000057 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- 鹿児島県大島郡十島村の区域に関する法令の適用の経過措置に関する政令 -条1項: 「第十条」 → 鹿児島県大島郡十島村に関する所得税法等の適用及びこれに伴う経過措置に関する政令 -/
theorem fail_327CO0000000446_a562986d : resolve T_327CO0000000057 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 鹿児島県大島郡十島村の区域に関する法令の適用の経過措置に関する政令 -条1項: 「第四条」 → 鹿児島県大島郡十島村に関する鉱業法等の適用及びこれに伴う経過措置に関する政令 -/
theorem fail_327CO0000000446_166aae85 : resolve T_327CO0000000105 ⟨[4], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw