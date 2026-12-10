import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D013
import JpLaw.Data.D037
import JpLaw.Data.D043
import JpLaw.Data.D050
import JpLaw.Data.D054
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 10条1項: 「第六十八条の六十七第一項」 → 租税特別措置法 -/
theorem fail_420CO0000000164_f2ea626f : resolve T_332AC0000000026 ⟨[68,67], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 11条1項: 「第六十八条の九十八第一項」 → 租税特別措置法 -/
theorem fail_420CO0000000164_a9f22524 : resolve T_332AC0000000026 ⟨[68,98], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 12条2項: 「第八十一条第九項」 → 租税特別措置法 -/
theorem fail_420CO0000000164_ffac5513 : resolve T_332AC0000000026 ⟨[81], some 9, none⟩ = .missingPara := by decide +kernel
/-- 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 14条1項: 「第八十九条第二項」 → 租税特別措置法 -/
theorem fail_420CO0000000164_4601ba07 : resolve T_332AC0000000026 ⟨[89], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 14条2項: 「第十五条第三項」 → 揮発油税法 -/
theorem fail_420CO0000000164_50f35f89 : resolve T_332AC0000000055 ⟨[15], some 3, none⟩ = .missingPara := by decide +kernel
/-- 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 14条2項: 「第八十九条第一項」 → 租税特別措置法 -/
theorem fail_420CO0000000164_98857f65 : resolve T_332AC0000000026 ⟨[89], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 電子情報処理組織による税関手続の特例等に関する法律の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 15条1項: 「第三十四条」 → 独立行政法人通則法 -/
theorem fail_420CO0000000210_4bed6749 : resolve T_411AC0000000103 ⟨[34], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地域における歴史的風致の維持及び向上に関する法律施行令 7条1項: 「同項第三号」 → 都市再生特別措置法 -/
theorem fail_420CO0000000337_70f3f57f : resolve T_414AC0000000022 ⟨[46], some 17, some [3]⟩ = .missingItem := by decide +kernel
/-- 地域における歴史的風致の維持及び向上に関する法律施行令 7条1項: 「第四号」 → 都市再生特別措置法 -/
theorem fail_420CO0000000337_16c670f2 : resolve T_414AC0000000022 ⟨[46], some 17, some [4]⟩ = .missingItem := by decide +kernel
/-- 地方公共団体の財政の健全化に関する法律施行規則 17条1項: 「第三十三条の五の十二」 → 地方財政法 -/
theorem fail_420M60000008008_b8e408b2 : resolve T_323AC0000000109 ⟨[33,5,12], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公共団体金融機構の財務及び会計に関する省令 41条2項: 「第三十三条の五の二第一項」 → 地方財政法 -/
theorem fail_420M60000008087_3a0997b0 : resolve T_323AC0000000109 ⟨[33,5,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方公共団体金融機構の財務及び会計に関する省令 5条1項: 「同条第三項」 → 地方公共団体金融機構の財務及び会計に関する省令 -/
theorem fail_420M60000008087_561637b5 : resolve T_420M60000008087 ⟨[41], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方税等減収補てん臨時交付金に関する省令 1条1項: 「第六百九十九条の八」 → 地方税法 -/
theorem fail_420M60000008116_3c71cad6 : resolve T_325AC0000000226 ⟨[699,8], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税等減収補てん臨時交付金に関する省令 2条1項: 「第七百条の七」 → 地方税法 -/
theorem fail_420M60000008116_cf4168f0 : resolve T_325AC0000000226 ⟨[700,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方税等減収補てん臨時交付金に関する省令 2条3項: 「第七百条の四十九第一項」 → 地方税法 -/
theorem fail_420M60000008116_60bfb74f : resolve T_325AC0000000226 ⟨[700,49], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 一般社団法人及び一般財団法人に関する法律及び公益社団法人及び公益財団法人の認定等に関する法律の施行に伴う関係法律の整備等に関する法律の施行に伴う関係省令の整備及び経過措置に関する省令 13条3項: 「第三百二十五条第二項」 → 一般社団法人及び一般財団法人に関する法律及び公益社団法人及び公益財団法人の認定等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_420M60000010049_5bb493bb : resolve T_418AC0000000050 ⟨[325], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 一般社団法人及び一般財団法人に関する法律及び公益社団法人及び公益財団法人の認定等に関する法律の施行に伴う関係法律の整備等に関する法律の施行に伴う関係省令の整備及び経過措置に関する省令 13条3項: 「第三百三十五条第二項」 → 一般社団法人及び一般財団法人に関する法律及び公益社団法人及び公益財団法人の認定等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_420M60000010049_dd6002f9 : resolve T_418AC0000000050 ⟨[335], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 社会保障協定の実施に伴う国家公務員共済組合法施行規則の特例等に関する省令 4条1項: 「第五条第二項第三号」 → 社会保障協定の実施に伴う国家公務員共済組合法施行規則の特例等に関する省令 -/
theorem fail_420M60000040008_e67ec29c : resolve T_420M60000040008 ⟨[5], some 2, some [3]⟩ = .missingPara := by decide +kernel

end JpLaw