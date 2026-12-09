import JpLaw.Basic
import JpLaw.Data.D046
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 税関関係法令に係る情報通信技術を活用した行政の推進等に関する省令 -条1項: 「第二項」 → 税関関係法令に係る情報通信技術を活用した行政の推進等に関する省令 -/
theorem fail_415M60000040007_c76d4840 : resolve T_415M60000040007 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw