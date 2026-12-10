import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D013
import JpLaw.Data.D052
import JpLaw.Data.D070
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 地方公共団体情報システムの標準化に関する法律第二条第一項に規定する標準化対象事務を定める政令に規定するデジタル庁令・総務省令で定める事務を定める命令 5条1項: 「第二十三条」 → 公職選挙法 -/
theorem fail_504M60004008001_a80f7ef3 : resolve T_325AC1000000100 ⟨[23], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方公共団体情報システムの標準化に関する法律第二条第一項に規定する標準化対象事務を定める政令に規定するデジタル庁令・総務省令で定める事務を定める命令 5条1項: 「第三十条の七」 → 公職選挙法 -/
theorem fail_504M60004008001_a163cb9e : resolve T_325AC1000000100 ⟨[30,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方公共団体情報システムの標準化に関する法律第二条第一項に規定する標準化対象事務を定める政令に規定するデジタル庁令・総務省令で定める事務を定める命令 5条1項: 「第二十四条」 → 日本国憲法の改正手続に関する法律 -/
theorem fail_504M60004008001_fa07ea5e : resolve T_419AC1000000051 ⟨[24], none, none⟩ = .deletedArticle := by decide +kernel
/-- 地方公共団体情報システムの標準化に関する法律第二条第一項に規定する標準化対象事務を定める政令に規定するデジタル庁令・総務省令で定める事務を定める命令 5条1項: 「第三十八条」 → 日本国憲法の改正手続に関する法律 -/
theorem fail_504M60004008001_7fc9009a : resolve T_419AC1000000051 ⟨[38], none, none⟩ = .deletedArticle := by decide +kernel
/-- 性的な姿態を撮影する行為等の処罰及び押収物に記録された性的な姿態の影像に係る電磁的記録の消去等に関する法律 13条2項: 「第百二十三条第三項」 → 少年法 -/
theorem fail_505AC0000000067_8228c625 : resolve T_323AC0000000168 ⟨[123], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 27条3項: 「第百二十四条」 → 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 -/
theorem fail_505AC0000000069_8aa0e4d1 : resolve T_505AC0000000069 ⟨[124], none, none⟩ = .missingArticle := by decide +kernel
/-- 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 43条12項: 「第五十二条第一項」 → 租税特別措置法 -/
theorem fail_505AC0000000069_670a90dd : resolve T_332AC0000000026 ⟨[52], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 43条12項: 「同条第十号」 → 租税特別措置法 -/
theorem fail_505AC0000000069_586053ae : resolve T_332AC0000000026 ⟨[52], none, some [10]⟩ = .deletedArticle := by decide +kernel
/-- 我が国の防衛力の抜本的な強化等のために必要な財源の確保に関する特別措置法 43条25項: 「第四十二条の五第三項第二号」 → 租税特別措置法 -/
theorem fail_505AC0000000069_82e71603 : resolve T_332AC0000000026 ⟨[42,5], some 3, some [2]⟩ = .deletedArticle := by decide +kernel

end JpLaw