import JpLaw.Basic
import JpLaw.Data.D073
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 2条1項: 「第四十八条」 → 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 -/
theorem fail_507M60000110004_2fce0a7a : resolve T_507M60000110004 ⟨[48], none, none⟩ = .missingArticle := by decide +kernel
/-- 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 2条1項: 「同条第一項第一号」 → 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 -/
theorem fail_507M60000110004_c680da5b : resolve T_507M60000110004 ⟨[48], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 2条1項: 「同条第三項」 → 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 -/
theorem fail_507M60000110004_9ec772fb : resolve T_507M60000110004 ⟨[48], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 2条1項: 「同条第四項」 → 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 -/
theorem fail_507M60000110004_e9b4e5b1 : resolve T_507M60000110004 ⟨[48], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 2条1項: 「第六項」 → 外国人の育成就労の適正な実施及び育成就労外国人の保護に関する法律施行規則 -/
theorem fail_507M60000110004_f7ae20e7 : resolve T_507M60000110004 ⟨[48], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 防災庁設置法 1条1項: 「第十六条」 → 防災庁設置法 -/
theorem fail_508AC0000000061_b4ba6246 : resolve T_508AC0000000061 ⟨[16], none, none⟩ = .missingArticle := by decide +kernel
/-- ヒトゲノム編集胚等の取扱いの規制に関する法律 5条1項: 「第四条第一項」 → ヒトゲノム編集胚等の取扱いの規制に関する法律 -/
theorem fail_508AC0000000070_4df2465b : resolve T_508AC0000000070 ⟨[4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- ヒトゲノム編集胚等の取扱いの規制に関する法律 5条1項: 「第三項」 → ヒトゲノム編集胚等の取扱いの規制に関する法律 -/
theorem fail_508AC0000000070_52399466 : resolve T_508AC0000000070 ⟨[4], some 3, none⟩ = .missingArticle := by decide +kernel
/-- ヒトゲノム編集胚等の取扱いの規制に関する法律 5条3項: 「第四条」 → ヒトゲノム編集胚等の取扱いの規制に関する法律 -/
theorem fail_508AC0000000070_2a43a8a4 : resolve T_508AC0000000070 ⟨[4], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw