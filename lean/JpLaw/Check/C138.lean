import JpLaw.Basic
import JpLaw.Data.D054
import JpLaw.Data.D069
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 金融サービス仲介業者等に関する内閣府令 92条1項: 「次条第十一号」 → 金融サービス仲介業者等に関する内閣府令 -/
theorem fail_503M60000002035_1ce6ff88 : resolve T_503M60000002035 ⟨[93], none, some [11]⟩ = .missingItem := by decide +kernel
/-- 金融サービス仲介業者等に関する内閣府令 97条1項: 「次条第一項第一号」 → 金融サービス仲介業者等に関する内閣府令 -/
theorem fail_503M60000002035_6213cca2 : resolve T_503M60000002035 ⟨[97,2], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 社会福祉連携推進法人会計基準 19条1項: 「第二号」 → 社会福祉連携推進法人会計基準 -/
theorem fail_503M60000100177_804c2447 : resolve T_503M60000100177 ⟨[19], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 米穀等の取引等に係る情報の記録及び産地情報の伝達に関する法律第十条第一項の規定に基づく立入検査の際に携帯する職員の身分を示す証明書の様式の特例に関する省令 -条1項: 「第八条」 → 中小漁業融資保証法第六十九条第三項の要件を定める省令 -/
theorem fail_503M60000240002_b192093b : resolve T_420M60000240001 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定デジタルプラットフォームの透明性及び公正性の向上に関する法律施行規則 3条3項: 「第二号」 → 特定デジタルプラットフォームの透明性及び公正性の向上に関する法律施行規則 -/
theorem fail_503M60000400001_49564c88 : resolve T_503M60000400001 ⟨[3], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 特定デジタルプラットフォームの透明性及び公正性の向上に関する法律施行規則 3条3項: 「第三号」 → 特定デジタルプラットフォームの透明性及び公正性の向上に関する法律施行規則 -/
theorem fail_503M60000400001_e1699ebb : resolve T_503M60000400001 ⟨[3], some 3, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw