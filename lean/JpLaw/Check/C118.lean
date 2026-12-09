import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D008
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D018
import JpLaw.Data.D028
import JpLaw.Data.D057
import JpLaw.Data.D059
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 国家公務員の給与の改定及び臨時特例に関する法律 19条7項: 「附則第十条第一項」 → 国家公務員の給与の改定及び臨時特例に関する法律 -/
theorem fail_424AC1000000002_fcd50050 : resolve S_424AC1000000002 ⟨[10], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別所得税に関する政令 3条2項: 「第百六十五条の五の三」 → 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 -/
theorem fail_424CO0000000016_17bf3b03 : resolve T_423AC0000000117 ⟨[165,5,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別所得税に関する政令 3条2項: 「第百六十五条の六」 → 東日本大震災からの復興のための施策を実施するために必要な財源の確保に関する特別措置法 -/
theorem fail_424CO0000000016_5b33bc1b : resolve T_423AC0000000117 ⟨[165,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 2条1項: 「第十四条の十第一項」 → 法人税法施行令 -/
theorem fail_424CO0000000017_00a5bd0f : resolve T_340CO0000000097 ⟨[14,10], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 2条1項: 「第五項」 → 法人税法施行令 -/
theorem fail_424CO0000000017_9772f8ca : resolve T_340CO0000000097 ⟨[14,10], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 2条1項: 「第七項」 → 法人税法施行令 -/
theorem fail_424CO0000000017_2473acbe : resolve T_340CO0000000097 ⟨[14,10], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 2条1項: 「第十一項」 → 法人税法施行令 -/
theorem fail_424CO0000000017_642290ea : resolve T_340CO0000000097 ⟨[14,10], some 11, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 3条1項: 「第三号」 → 法人税法 -/
theorem fail_424CO0000000017_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 復興特別法人税に関する政令 3条1項: 「同条第四号」 → 法人税法 -/
theorem fail_424CO0000000017_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 復興特別法人税に関する政令 6条1項: 「第四十二条の五第五項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_06a25d80 : resolve T_332AC0000000026 ⟨[42,5], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条1項: 「第四十二条の六第十二項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_d599a922 : resolve T_332AC0000000026 ⟨[42,6], some 12, none⟩ = .missingPara := by decide +kernel
/-- 復興特別法人税に関する政令 6条1項: 「第四十二条の十二の三第五項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_6dc8f256 : resolve T_332AC0000000026 ⟨[42,12,3], some 5, none⟩ = .deletedArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条1項: 「第八項」 → 法人税法施行令 -/
theorem fail_424CO0000000017_999c3258 : resolve T_340CO0000000097 ⟨[142], some 8, none⟩ = .missingPara := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六十八条の十第五項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_33a8a302 : resolve T_332AC0000000026 ⟨[68,10], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六十八条の十一第十二項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_aa702aa8 : resolve T_332AC0000000026 ⟨[68,11], some 12, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六十八条の十三第四項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_bba32a10 : resolve T_332AC0000000026 ⟨[68,13], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六十八条の十四第五項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_b8a80d53 : resolve T_332AC0000000026 ⟨[68,14], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六十八条の十五第五項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_dcb6dfa1 : resolve T_332AC0000000026 ⟨[68,15], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六十八条の十五の四第五項」 → 租税特別措置法 -/
theorem fail_424CO0000000017_b57ea7f3 : resolve T_332AC0000000026 ⟨[68,15,4], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 復興特別法人税に関する政令 6条3項: 「第六項」 → 法人税法施行令 -/
theorem fail_424CO0000000017_4576289a : resolve T_340CO0000000097 ⟨[155,28], some 6, none⟩ = .missingPara := by decide +kernel
/-- 障がい者制度改革推進本部等における検討を踏まえて障害保健福祉施策を見直すまでの間において障害者等の地域生活を支援するための関係法律の整備に関する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 39条3項: 「第二十一条の五の二十三第一項第五号」 → 児童福祉法 -/
theorem fail_424CO0000000026_73d8e4fd : resolve T_322AC0000000164 ⟨[21,5,23], some 1, some [5]⟩ = .missingItem := by decide +kernel
/-- 障がい者制度改革推進本部等における検討を踏まえて障害保健福祉施策を見直すまでの間において障害者等の地域生活を支援するための関係法律の整備に関する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 41条1項: 「第六条の二第四項」 → 児童福祉法 -/
theorem fail_424CO0000000026_2ac01faa : resolve T_322AC0000000164 ⟨[6,2], some 4, none⟩ = .missingPara := by decide +kernel
/-- 防衛省の職員に支給する特地勤務手当及び準特地勤務手当の月額の特例に関する政令 -条1項: 「第十条第三項」 → 防衛省の職員の給与等に関する法律施行令 -/
theorem fail_424CO0000000040_52cc7cef : resolve T_327CO0000000368 ⟨[10], some 3, none⟩ = .missingPara := by decide +kernel
/-- 犯罪による収益の移転防止に関する法律の一部を改正する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 6条1項: 「第一条」 → 犯罪による収益の移転防止に関する法律の一部を改正する法律の施行に伴う関係政令の整備等及び経過措置に関する政令 -/
theorem fail_424CO0000000056_971e5227 : resolve T_424CO0000000056 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 国民健康保険法の一部を改正する法律の施行に伴う国民健康保険の国庫負担金等の算定に関する政令の規定の整備及び経過措置に関する政令 4条1項: 「附則第七条第一項第二号」 → 国民健康保険法 -/
theorem fail_424CO0000000132_68f84221 : resolve S_333AC0000000192 ⟨[7], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 簡易郵便局法第四条第一項に規定する受託者の銀行法第五十二条の三十九第一項又は第二項の規定による届出に関する内閣府令 -条1項: 「第三十四条の三十二第一項第三号」 → 銀行法施行規則 -/
theorem fail_424M60000002067_20d852d0 : resolve T_357M50000040010 ⟨[34,32], some 1, some [3]⟩ = .missingItem := by decide +kernel

end JpLaw