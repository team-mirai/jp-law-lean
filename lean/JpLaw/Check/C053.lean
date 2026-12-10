import JpLaw.Basic
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D026
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 核燃料物質等の工場又は事業所の外における運搬に関する規則 10条2項: 「第六号」 → 核燃料物質等の工場又は事業所の外における運搬に関する規則 -/
theorem fail_353M50000002057_096ed7bb : resolve T_353M50000002057 ⟨[10], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 日本国と大韓民国との間の両国に隣接する大陸棚の南部の共同開発に関する協定の実施に伴う石油及び可燃性天然ガス資源の開発に関する特別措置法の施行に伴う鉱山保安法に基づく省令の適用の特別措置等に関する省令 3条1項: 「第四十八条」 → 日本国と大韓民国との間の両国に隣接する大陸棚の南部の共同開発に関する協定の実施に伴う石油及び可燃性天然ガス資源の開発に関する特別措置法の施行に伴う鉱山保安法に基づく省令の適用の特別措置等に関する省令 -/
theorem fail_353M50000400070_bb75c5d7 : resolve T_353M50000400070 ⟨[48], none, none⟩ = .missingArticle := by decide +kernel
/-- 船舶に設置する原子炉（研究開発段階にあるものを除く。）の設置、運転等に関する規則 27_2条5項: 「第八号」 → 船舶に設置する原子炉（研究開発段階にあるものを除く。）の設置、運転等に関する規則 -/
theorem fail_353M50000800070_a2afe1b5 : resolve T_353M50000800070 ⟨[27,2], some 4, some [8]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合の更新組合員等で代用教員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条1項: 「第四十一条第一項第一号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_354CO0000000314_3deb6473 : resolve T_333AC0000000129 ⟨[41], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合の更新組合員等で代用教員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条2項: 「第五十一条の二第三項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_354CO0000000314_a2831380 : resolve T_333AC0000000129 ⟨[51,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員共済組合の更新組合員等で代用教員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条2項: 「第百三十一条第一項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_354CO0000000321_c208677b : resolve T_337AC0000000153 ⟨[131], some 1, none⟩ = .missingArticle := by decide +kernel

end JpLaw