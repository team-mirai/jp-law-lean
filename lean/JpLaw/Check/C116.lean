import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D007
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D058
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 総合特別区域法施行規則 25条1項: 「第七項」 → 総合特別区域法施行規則 -/
theorem fail_423M60000002039_9d60f3b5 : resolve T_423M60000002039 ⟨[25], some 7, none⟩ = .missingPara := by decide +kernel
/-- 民間資金等の活用による公共施設等の整備等の促進に関する法律施行規則 9条3項: 「第六項」 → 民間資金等の活用による公共施設等の整備等の促進に関する法律施行規則 -/
theorem fail_423M60000002065_83a0cf37 : resolve T_423M60000002065 ⟨[9], some 6, none⟩ = .missingPara := by decide +kernel
/-- 出入国管理及び難民認定法及び日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法の一部を改正する等の法律の施行に伴う法務省関係省令の整備及び経過措置に関する省令 17条1項: 「第六十一条の九の三第三項」 → 出入国管理及び難民認定法 -/
theorem fail_423M60000010043_781829d4 : resolve T_326CO0000000319 ⟨[61,9,3], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 出入国管理及び難民認定法及び日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法の一部を改正する等の法律の施行に伴う法務省関係省令の整備及び経過措置に関する省令 17条1項: 「第六十一条の九の三第二項」 → 出入国管理及び難民認定法 -/
theorem fail_423M60000010043_d109028d : resolve T_326CO0000000319 ⟨[61,9,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 出入国管理及び難民認定法及び日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法の一部を改正する等の法律の施行に伴う法務省関係省令の整備及び経過措置に関する省令 23条1項: 「第三十一条第一項」 → 出入国管理及び難民認定法及び日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法の一部を改正する等の法律の施行に伴う法務省関係省令の整備及び経過措置に関する省令 -/
theorem fail_423M60000010043_a318bae7 : resolve T_423M60000010043 ⟨[31], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 出入国管理及び難民認定法及び日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法の一部を改正する等の法律の施行に伴う法務省関係省令の整備及び経過措置に関する省令 23条1項: 「同条第三項」 → 出入国管理及び難民認定法及び日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法の一部を改正する等の法律の施行に伴う法務省関係省令の整備及び経過措置に関する省令 -/
theorem fail_423M60000010043_9b19e9cc : resolve T_423M60000010043 ⟨[31], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 日本銀行政府担保振替国債取扱規則 5条1項: 「第三十六条第三号」 → 日本銀行政府有価証券取扱規程 -/
theorem fail_423M60000040014_e843926f : resolve T_211M10000040011 ⟨[36], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 5条4項: 「第二十六条の四第二十三項」 → 租税特別措置法施行令 -/
theorem fail_423M60000040020_772aea43 : resolve T_332CO0000000043 ⟨[26,4], some 23, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 5条6項: 「第十八条の二十三の二の二第十二項」 → 租税特別措置法施行規則 -/
theorem fail_423M60000040020_07171b5a : resolve T_332M50000040015 ⟨[18,23,2,2], some 12, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13条4項: 「第四十条の四の二第一項第一号」 → 租税特別措置法施行令 -/
theorem fail_423M60000040020_8340045e : resolve T_332CO0000000043 ⟨[40,4,2], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 13条4項: 「第二号」 → 租税特別措置法施行令 -/
theorem fail_423M60000040020_1db0621d : resolve T_332CO0000000043 ⟨[40,4,2], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災に対処するための国家公務員共済組合法の特例等に関する省令 1条4項: 「第百十四条の二十六第二項第一号」 → 国家公務員共済組合法施行規則 -/
theorem fail_423M60000040027_a7f09b49 : resolve T_333M50000040054 ⟨[114,26], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災に対処するための私立学校教職員共済法の特例に関する省令 3条4項: 「第三十三条の六第二項第三号」 → 私立学校教職員共済法施行規則 -/
theorem fail_423M60000080019_062b85f0 : resolve T_328M50000080028 ⟨[33,6], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 東日本大震災に対処するための私立学校教職員共済法の特例に関する省令 3条5項: 「第三十三条の九」 → 私立学校教職員共済法施行規則 -/
theorem fail_423M60000080019_8058dd2c : resolve T_328M50000080028 ⟨[33,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための私立学校教職員共済法の特例に関する省令 3条5項: 「第三十三条の九第二項第一号」 → 私立学校教職員共済法施行規則 -/
theorem fail_423M60000080019_a33c7ae0 : resolve T_328M50000080028 ⟨[33,9], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人雇用・能力開発機構法の廃止に伴う厚生労働省関係省令の整備及び経過措置に関する省令 12条1項: 「第一条」 → 独立行政法人雇用・能力開発機構法の廃止に伴う厚生労働省関係省令の整備及び経過措置に関する省令 -/
theorem fail_423M60000100069_6e2225ec : resolve T_423M60000100069 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人雇用・能力開発機構法の廃止に伴う厚生労働省関係省令の整備及び経過措置に関する省令 19条1項: 「第二条」 → 独立行政法人雇用・能力開発機構法の廃止に伴う厚生労働省関係省令の整備及び経過措置に関する省令 -/
theorem fail_423M60000100069_41263a9f : resolve T_423M60000100069 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw