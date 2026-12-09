import JpLaw.Basic
import JpLaw.Data.D057
import JpLaw.Data.D069
import JpLaw.Data.D071
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 女性相談支援センターに関する政令 3条2項: 「第四項第一号」 → 困難な問題を抱える女性への支援に関する法律 -/
theorem fail_505CO0000000085_fd02930f : resolve T_504AC0100000052 ⟨[20], some 4, some [1]⟩ = .missingPara := by decide +kernel
/-- 内閣府の所管するこども家庭庁関係法令に係る構造改革特別区域法第三十五条に規定する政令等規制事業に係る主務省令の特例に関する措置を定める内閣府令 3条2項: 「第三十一条第二項第三号」 → 内閣府の所管するこども家庭庁関係法令に係る構造改革特別区域法第三十五条に規定する政令等規制事業に係る主務省令の特例に関する措置を定める内閣府令 -/
theorem fail_505M60000002043_6b5e6934 : resolve T_505M60000002043 ⟨[31], some 2, some [3]⟩ = .missingArticle := by decide +kernel
/-- 内閣府の所管するこども家庭庁関係法令に係る構造改革特別区域法第三十五条に規定する政令等規制事業に係る主務省令の特例に関する措置を定める内閣府令 3条2項: 「第三十五条」 → 内閣府の所管するこども家庭庁関係法令に係る構造改革特別区域法第三十五条に規定する政令等規制事業に係る主務省令の特例に関する措置を定める内閣府令 -/
theorem fail_505M60000002043_b46e7004 : resolve T_505M60000002043 ⟨[35], none, none⟩ = .missingArticle := by decide +kernel
/-- 為替取引分析業者に関する内閣府令 8条1項: 「第千二百六十七号」 → 為替取引分析業者に関する内閣府令 -/
theorem fail_505M60000002049_19712a02 : resolve T_505M60000002049 ⟨[8], some 1, some [1267]⟩ = .missingItem := by decide +kernel
/-- 為替取引分析業者に関する内閣府令 8条1項: 「第千七百十八号」 → 為替取引分析業者に関する内閣府令 -/
theorem fail_505M60000002049_16c663ee : resolve T_505M60000002049 ⟨[8], some 1, some [1718]⟩ = .missingItem := by decide +kernel
/-- 地方団体に対して交付すべき令和五年度分の震災復興特別交付税の額の算定方法、決定時期及び決定額並びに交付時期及び交付額等の特例に関する省令 2条1項: 「第四十三条」 → 東日本大震災復興特別区域法 -/
theorem fail_505M60000008043_411a45e8 : resolve T_423AC0000000122 ⟨[43], none, none⟩ = .deletedArticle := by decide +kernel
/-- 為替取引分析業者に関する命令 8条1項: 「第千二百六十七号」 → 為替取引分析業者に関する命令 -/
theorem fail_505M60000042003_45f0994b : resolve T_505M60000042003 ⟨[8], some 1, some [1267]⟩ = .missingItem := by decide +kernel
/-- 為替取引分析業者に関する命令 8条1項: 「第千七百十八号」 → 為替取引分析業者に関する命令 -/
theorem fail_505M60000042003_22313b7e : resolve T_505M60000042003 ⟨[8], some 1, some [1718]⟩ = .missingItem := by decide +kernel

end JpLaw