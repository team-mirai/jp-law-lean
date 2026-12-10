import JpLaw.Basic
import JpLaw.Data.D010
import JpLaw.Data.D018
import JpLaw.Data.D019
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 砂糖及びでん粉の価格調整に関する法律施行規則 51条1項: 「同条第二項」 → 砂糖及びでん粉の価格調整に関する法律 -/
theorem fail_340M50010000043_62562721 : resolve T_340AC0000000109 ⟨[35], some 2, none⟩ = .missingPara := by decide +kernel
/-- 砂糖及びでん粉の価格調整に関する法律施行規則 51条1項: 「同項第二号」 → 砂糖及びでん粉の価格調整に関する法律 -/
theorem fail_340M50010000043_db65c537 : resolve T_340AC0000000109 ⟨[35], some 2, some [2]⟩ = .missingPara := by decide +kernel
/-- 砂糖及びでん粉の価格調整に関する法律施行規則 51条1項: 「同条第三項」 → 砂糖及びでん粉の価格調整に関する法律 -/
theorem fail_340M50010000043_79be0d17 : resolve T_340AC0000000109 ⟨[35], some 3, none⟩ = .missingPara := by decide +kernel
/-- 交通安全施設等整備事業の推進に関する法律 -条2項: 「第十条第三項」 → 交通安全施設等整備事業の推進に関する法律 -/
theorem fail_341AC0000000045_238fba71 : resolve T_341AC0000000045 ⟨[10], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 首都圏近郊緑地保全法 8条4項: 「第六項」 → 首都圏近郊緑地保全法 -/
theorem fail_341AC0000000101_ef7c91d1 : resolve T_341AC0000000101 ⟨[7], some 6, none⟩ = .missingPara := by decide +kernel
/-- 旧軍人であつた自衛官の退職手当に係る在職期間の計算に関する総理府令 2条1項: 「附則第八項」 → 国家公務員退職手当法施行令 -/
theorem fail_341M50000002006_2d83b6bb : resolve S_328CO0000000215 ⟨[0], some 8, none⟩ = .missingPara := by decide +kernel
/-- 旧軍人であつた自衛官の退職手当に係る在職期間の計算に関する総理府令 2条1項: 「第九項」 → 国家公務員退職手当法施行令 -/
theorem fail_341M50000002006_382e02c7 : resolve S_328CO0000000215 ⟨[0], some 9, none⟩ = .missingPara := by decide +kernel

end JpLaw