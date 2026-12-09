import JpLaw.Basic
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D027
import JpLaw.Data.D032
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 平成五年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 2条7項: 「第十一条の七の五」 → 国家公務員共済組合法施行令 -/
theorem fail_405CO0000000190_b1659af7 : resolve T_333CO0000000207 ⟨[11,7,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成五年の北海道南西沖地震についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 3条1項: 「第十五条第一項」 → 激甚災害に対処するための特別の財政援助等に関する法律 -/
theorem fail_405CO0000000280_71ef3740 : resolve T_337AC0000000150 ⟨[15], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 平成五年の北海道南西沖地震についての激甚災害の指定及びこれに対し適用すべき措置の指定に関する政令 3条1項: 「第二十八条」 → 激甚災害に対処するための特別の財政援助等に関する法律施行令 -/
theorem fail_405CO0000000280_7a71dbf2 : resolve T_337CO0000000403 ⟨[28], none, none⟩ = .deletedArticle := by decide +kernel
/-- 水産業協同組合法施行令 24_3条1項: 「第五十二条の五十一第一項」 → 水産業協同組合法施行令 -/
theorem fail_405CO0000000328_1d438005 : resolve T_405CO0000000328 ⟨[52,51], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 協同組織金融機関の優先出資に関する法律施行令 7条1項: 「第二十条第二項」 → 協同組織金融機関の優先出資に関する法律施行令 -/
theorem fail_405CO0000000398_a870f63b : resolve T_405CO0000000398 ⟨[20], some 2, none⟩ = .missingPara := by decide +kernel
/-- 協同組合による金融事業に関する法律施行規則 105条2項: 「第七条の二」 → 協同組合による金融事業に関する法律施行令 -/
theorem fail_405M50000040010_5deed25f : resolve T_357CO0000000044 ⟨[7,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 協同組合による金融事業に関する法律施行規則 113条2項: 「第七条の二第四項」 → 協同組合による金融事業に関する法律施行令 -/
theorem fail_405M50000040010_cffb77b1 : resolve T_357CO0000000044 ⟨[7,2], some 4, none⟩ = .missingArticle := by decide +kernel

end JpLaw