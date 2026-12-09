import JpLaw.Basic
import JpLaw.Data.D011
import JpLaw.Data.D037
import JpLaw.Data.D056
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 日本年金機構の設立に伴う厚生労働省関係省令の整備及び経過措置に関する省令 48条1項: 「第三十三条第一項第五号」 → 厚生年金保険法施行規則 -/
theorem fail_421M60000100167_96d3e194 : resolve T_329M50000100037 ⟨[33], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 日本年金機構の設立に伴う厚生労働省関係省令の整備及び経過措置に関する省令 48条1項: 「同条第三項第五号」 → 日本年金機構の設立に伴う厚生労働省関係省令の整備及び経過措置に関する省令 -/
theorem fail_421M60000100167_07823676 : resolve T_421M60000100167 ⟨[33,4], some 3, some [5]⟩ = .missingArticle := by decide +kernel
/-- 中小企業における経営の承継の円滑化に関する法律施行規則 3条2項: 「第三十二条第二項」 → 中小企業等経営強化法 -/
theorem fail_421M60000400022_91200a42 : resolve T_411AC0000000018 ⟨[32], some 2, none⟩ = .missingPara := by decide +kernel
/-- 中小企業における経営の承継の円滑化に関する法律施行規則 7条1項: 「第六項第六号」 → 中小企業における経営の承継の円滑化に関する法律施行規則 -/
theorem fail_421M60000400022_6f576c6b : resolve T_421M60000400022 ⟨[6], some 6, some [6]⟩ = .missingItem := by decide +kernel
/-- 中小企業における経営の承継の円滑化に関する法律施行規則 7条6項: 「同条第十項」 → 中小企業における経営の承継の円滑化に関する法律施行規則 -/
theorem fail_421M60000400022_df82e836 : resolve T_421M60000400022 ⟨[18,2], some 10, none⟩ = .missingPara := by decide +kernel
/-- 中小企業における経営の承継の円滑化に関する法律施行規則 12条31項: 「第二号」 → 中小企業における経営の承継の円滑化に関する法律施行規則 -/
theorem fail_421M60000400022_8d174bcb : resolve T_421M60000400022 ⟨[12], some 31, some [2]⟩ = .missingItem := by decide +kernel
/-- 中小企業における経営の承継の円滑化に関する法律施行規則 12条33項: 「第二号」 → 中小企業における経営の承継の円滑化に関する法律施行規則 -/
theorem fail_421M60000400022_c7109a2b : resolve T_421M60000400022 ⟨[12], some 33, some [2]⟩ = .missingItem := by decide +kernel
/-- 中小企業における経営の承継の円滑化に関する法律施行規則 12条37項: 「第三十一項」 → 中小企業における経営の承継の円滑化に関する法律施行規則 -/
theorem fail_421M60000400022_405d18fb : resolve T_421M60000400022 ⟨[9], some 31, none⟩ = .missingPara := by decide +kernel
/-- 行方不明者発見活動に関する規則 22条1項: 「第二号」 → 行方不明者発見活動に関する規則 -/
theorem fail_421M60400000013_f3dcfdf3 : resolve T_421M60400000013 ⟨[22], some 1, some [2]⟩ = .missingItem := by decide +kernel

end JpLaw