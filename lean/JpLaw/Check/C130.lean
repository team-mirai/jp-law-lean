import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D011
import JpLaw.Data.D014
import JpLaw.Data.D040
import JpLaw.Data.D063
import JpLaw.Data.D065
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 個人情報の保護に関する法律施行規則 3条1項: 「第十三条第二項」 → 個人情報の保護に関する法律施行規則 -/
theorem fail_428M60020000003_d4a4ad1e : resolve T_428M60020000003 ⟨[13], some 2, none⟩ = .missingPara := by decide +kernel
/-- 天皇の退位等に関する皇室典範特例法 3条4項: 「第二十八条第二項」 → 天皇の退位等に関する皇室典範特例法 -/
theorem fail_429AC0000000063_10e0335b : resolve T_429AC0000000063 ⟨[28], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 天皇の退位等に関する皇室典範特例法 3条4項: 「第三項」 → 天皇の退位等に関する皇室典範特例法 -/
theorem fail_429AC0000000063_64ef4080 : resolve T_429AC0000000063 ⟨[28], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 天皇の退位等に関する皇室典範特例法 3条4項: 「第三十条第二項」 → 天皇の退位等に関する皇室典範特例法 -/
theorem fail_429AC0000000063_235967f4 : resolve T_429AC0000000063 ⟨[30], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 公的年金制度の財政基盤及び最低保障機能の強化等のための国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 1条1項: 「第五条第一号」 → 公的年金制度の財政基盤及び最低保障機能の強化等のための国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_429CO0000000028_53ee90d7 : resolve T_429CO0000000028 ⟨[5], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 公的年金制度の財政基盤及び最低保障機能の強化等のための国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 1条1項: 「第五条第二号」 → 公的年金制度の財政基盤及び最低保障機能の強化等のための国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_429CO0000000028_83d49fe3 : resolve T_429CO0000000028 ⟨[5], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 公的年金制度の財政基盤及び最低保障機能の強化等のための国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 13条1項: 「第九条」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律及び私立学校教職員共済法等の一部を改正する法律の施行に伴う文部科学省関係政令等の整備及び私立学校教職員共済法による長期給付等に関する経過措置に関する政令 -/
theorem fail_429CO0000000028_8d0980a8 : resolve T_427CO0000000348 ⟨[9], none, none⟩ = .missingArticle := by decide +kernel
/-- 農業保険法施行令 1条2項: 「第九十八条第一項第七号」 → 農業保険法 -/
theorem fail_429CO0000000263_68d53ced : resolve T_322AC0000000185 ⟨[98], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行令 7条1項: 「第九十八条第一項第一号」 → 農業保険法 -/
theorem fail_429CO0000000263_ca66da92 : resolve T_322AC0000000185 ⟨[98], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行令 8条1項: 「第九十八条第一項第四号」 → 農業保険法 -/
theorem fail_429CO0000000263_e9062bd0 : resolve T_322AC0000000185 ⟨[98], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行令 9条1項: 「第九十八条第一項第六号」 → 農業保険法 -/
theorem fail_429CO0000000263_f197430e : resolve T_322AC0000000185 ⟨[98], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 農業保険法施行令 17条1項: 「第九十八条第一項第二号」 → 農業保険法 -/
theorem fail_429CO0000000263_37bca250 : resolve T_322AC0000000185 ⟨[98], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 確定拠出年金法等の一部を改正する法律の一部の施行に伴う関係政令の整備等及び経過措置に関する政令 8条1項: 「第三条第三項第二号の二」 → 確定拠出年金法 -/
theorem fail_429CO0000000292_3aa7727a : resolve T_413AC0000000088 ⟨[3], some 3, some [2,2]⟩ = .missingItem := by decide +kernel
/-- 公的年金制度の持続可能性の向上を図るための国民年金法等の一部を改正する法律の一部の施行に伴う総務省関係省令の整備及び経過措置に関する省令 2条1項: 「第三十条第一項第九号」 → 厚生年金保険法施行規則 -/
theorem fail_429M60000008018_2cf0563e : resolve T_329M50000100037 ⟨[30], some 1, some [9]⟩ = .deletedItem := by decide +kernel
/-- 地方独立行政法人法別表及び地方独立行政法人法施行令第五条第一項の総務省令で定める事務を定める省令 9条1項: 「第二十七条の十四の四第六項」 → 国民健康保険法施行規則 -/
theorem fail_429M60000008079_c548d399 : resolve T_333M50000100053 ⟨[27,14,4], some 6, none⟩ = .missingPara := by decide +kernel

end JpLaw