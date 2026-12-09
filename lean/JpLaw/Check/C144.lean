import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D072
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 金融商品取引法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 19条2項: 「第五条」 → 金融商品取引法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_506CO0000000331_423327ba : resolve T_506CO0000000331 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 金融商品取引法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -条1項: 「第一条」 → 金融商品取引法等の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_506CO0000000331_76f1d02c : resolve T_506CO0000000331 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- スマートフォンにおいて利用される特定ソフトウェアに係る競争の促進に関する法律施行令 13条1項: 「第一条第二項」 → 昭和二十二年法律第五十四号（私的独占の禁止及び公正取引の確保に関する法律） -/
theorem fail_506CO0000000376_c12aceff : resolve T_322AC0000000054 ⟨[1], some 2, none⟩ = .missingPara := by decide +kernel
/-- 官報の発行に関する内閣府令 38条1項: 「同条第六項」 → 官報の発行に関する内閣府令 -/
theorem fail_506M60000002080_09294de7 : resolve T_506M60000002080 ⟨[29], some 6, none⟩ = .missingPara := by decide +kernel
/-- 住民基本台帳法第三十条の十五の二に規定する準法定事務及び準法定事務処理者に関する省令 2条1項: 「第二十二項」 → 住民基本台帳法第三十条の十五の二に規定する準法定事務及び準法定事務処理者に関する省令 -/
theorem fail_506M60000008049_2d65f5e5 : resolve T_506M60000008049 ⟨[2], some 22, none⟩ = .missingPara := by decide +kernel

end JpLaw