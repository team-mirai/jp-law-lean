import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D027
import JpLaw.Data.D028
import JpLaw.Data.D040
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 銀行法第二十六条第二項に規定する区分等を定める命令 1条12項: 「第七項」 → 銀行法 -/
theorem fail_412M50000042039_7a29ce4e : resolve T_356AC0000000059 ⟨[14,2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 銀行法第二十六条第二項に規定する区分等を定める命令 1条21項: 「第十六項」 → 銀行法 -/
theorem fail_412M50000042039_9fe3db8a : resolve T_356AC0000000059 ⟨[14,2], some 16, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法第八十九条第一項において準用する銀行法第二十六条第二項に規定する区分等を定める命令 3条11項: 「第六項」 → 銀行法 -/
theorem fail_412M50000042041_796e374b : resolve T_356AC0000000059 ⟨[14,2], some 6, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法第八十九条第一項において準用する銀行法第二十六条第二項に規定する区分等を定める命令 3条20項: 「第十五項」 → 銀行法 -/
theorem fail_412M50000042041_402a42b7 : resolve T_356AC0000000059 ⟨[14,2], some 15, none⟩ = .missingPara := by decide +kernel
/-- 農業協同組合法第九十四条の二第三項に規定する区分等を定める命令 5条1項: 「第九十七条の二第十二号」 → 農業協同組合法 -/
theorem fail_412M50000242013_091d2457 : resolve T_322AC0000000132 ⟨[97,2], none, some [12]⟩ = .missingItem := by decide +kernel
/-- 水産業協同組合法第百二十三条の二第三項に規定する区分等を定める命令 3条3項: 「第十一条の六第一項第一号」 → 水産業協同組合法 -/
theorem fail_412M50000242015_38fa899b : resolve T_323AC0000000242 ⟨[11,6], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- ガス工作物の技術上の基準を定める省令 -条2項: 「第五十九条」 → ガス工作物の技術上の基準を定める省令 -/
theorem fail_412M50000400111_5c0a46b5 : resolve T_412M50000400111 ⟨[59], none, none⟩ = .deletedArticle := by decide +kernel
/-- 中小企業診断士の登録等及び試験に関する規則 8条2項: 「同項第二号」 → 中小企業診断士の登録等及び試験に関する規則 -/
theorem fail_412M50000400192_fc2c44c0 : resolve T_412M50000400192 ⟨[14], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 特定家庭用機器再商品化法施行規則 9条1項: 「第三十二条の三第七項」 → 特定家庭用機器再商品化法施行規則 -/
theorem fail_412M50000500001_57a42c4b : resolve T_412M50000500001 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 特定家庭用機器再商品化法施行規則 9条1項: 「第三十二条の十一第一項」 → 特定家庭用機器再商品化法施行規則 -/
theorem fail_412M50000500001_81853a83 : resolve T_412M50000500001 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第三十八条」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_da27cf93 : resolve T_358M50000800039 ⟨[38], none, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第二項」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_c3ebc52b : resolve T_358M50000800039 ⟨[38], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第四十条」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_a8cd0802 : resolve T_358M50000800039 ⟨[40], none, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第四十二条」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_bfa9da10 : resolve T_358M50000800039 ⟨[42], none, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第三十八条第一項」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_ecd0efde : resolve T_358M50000800039 ⟨[38], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第四項」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_ef598000 : resolve T_358M50000800039 ⟨[38], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 海洋汚染及び海上災害の防止に関する法律の一部を改正する法律の一部の施行に伴う経過措置を定める省令 6条1項: 「第四十二条第一項」 → 海洋汚染等及び海上災害の防止に関する法律の規定に基づく船舶の設備等の検査等に関する規則 -/
theorem fail_412M50000800036_65dde6d8 : resolve T_358M50000800039 ⟨[42], some 1, none⟩ = .deletedArticle := by decide +kernel

end JpLaw