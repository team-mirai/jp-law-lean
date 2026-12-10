import JpLaw.Basic
import JpLaw.Data.D057
import JpLaw.Data.D069
import JpLaw.Data.D070
import JpLaw.Data.D073
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 防衛特別法人税に関する政令 3条2項: 「第百四十四条」 → 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 -/
theorem fail_507CO0000000134_dadc2a2b : resolve T_505AC0000000069 ⟨[144], none, none⟩ = .missingArticle := by decide +kernel
/-- 防衛特別法人税に関する政令 3条2項: 「第百四十四条の二の三」 → 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 -/
theorem fail_507CO0000000134_51511cee : resolve T_505AC0000000069 ⟨[144,2,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 刑法等の一部を改正する法律及び刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律の施行に伴う関係政令の整理等及び経過措置に関する政令 41条1項: 「第一条」 → 刑法等の一部を改正する法律及び刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律の施行に伴う関係政令の整理等及び経過措置に関する政令 -/
theorem fail_507CO0000000193_90c50d40 : resolve T_507CO0000000193 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 刑法等の一部を改正する法律及び刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律の施行に伴う関係政令の整理等及び経過措置に関する政令 42条1項: 「第四百九十一条第七項」 → 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 -/
theorem fail_507CO0000000193_a58a6a15 : resolve T_504AC0000000068 ⟨[491], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 事業性融資の推進等に関する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -条1項: 「第五条」 → 事業性融資の推進等に関する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_507CO0000000244_7e2789e3 : resolve T_507CO0000000244 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 事業性融資の推進等に関する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -条1項: 「第二十条」 → 事業性融資の推進等に関する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_507CO0000000244_7d4418f6 : resolve T_507CO0000000244 ⟨[20], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方団体に対して交付すべき令和七年度分の震災復興特別交付税の額の算定方法、決定時期及び決定額並びに交付時期及び交付額等の特例に関する省令 2条1項: 「第四十三条」 → 東日本大震災復興特別区域法 -/
theorem fail_507M60000008043_411a45e8 : resolve T_423AC0000000122 ⟨[43], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw