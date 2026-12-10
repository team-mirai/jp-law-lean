import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D008
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D017
import JpLaw.Data.D018
import JpLaw.Data.D019
import JpLaw.Data.D020
import JpLaw.Data.D021
import JpLaw.Data.D053
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 信用金庫法施行令 13条2項: 「第五十二条の四十」 → 信用金庫法施行令 -/
theorem fail_343CO0000000142_9415187b : resolve T_343CO0000000142 ⟨[52,40], none, none⟩ = .missingArticle := by decide +kernel
/-- 小笠原諸島における土地に関する権利の調整等に関する政令 10条1項: 「第二条第六項」 → 農地法 -/
theorem fail_343CO0000000198_ff097deb : resolve T_327AC0000000229 ⟨[2], some 6, none⟩ = .missingPara := by decide +kernel
/-- 小笠原諸島における土地に関する権利の調整等に関する政令 18条1項: 「第二条第六項」 → 電気事業法 -/
theorem fail_343CO0000000198_aff89390 : resolve T_339AC0000000170 ⟨[2], some 6, none⟩ = .missingPara := by decide +kernel
/-- 小笠原諸島の復帰に伴う大蔵省関係法令の適用の暫定措置等に関する政令 1条3項: 「第三号」 → 所得税法 -/
theorem fail_343CO0000000202_f598f491 : resolve T_340AC0000000033 ⟨[164], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 小笠原諸島の復帰に伴う大蔵省関係法令の適用の暫定措置等に関する政令 1条3項: 「第百六十四条第一項第四号」 → 所得税法 -/
theorem fail_343CO0000000202_96f6d375 : resolve T_340AC0000000033 ⟨[164], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 小笠原諸島の復帰に伴う大蔵省関係法令の適用の暫定措置等に関する政令 8条1項: 「第三号」 → 法人税法 -/
theorem fail_343CO0000000202_9eb37cc0 : resolve T_340AC0000000034 ⟨[141], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 小笠原諸島の復帰に伴う大蔵省関係法令の適用の暫定措置等に関する政令 8条1項: 「同条第四号」 → 法人税法 -/
theorem fail_343CO0000000202_6b818fd3 : resolve T_340AC0000000034 ⟨[141], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 小笠原諸島の復帰に伴う大蔵省関係法令の適用の暫定措置等に関する政令 11条2項: 「第七項」 → 印紙税法 -/
theorem fail_343CO0000000202_091cad5a : resolve T_342AC0000000023 ⟨[4], some 7, none⟩ = .missingPara := by decide +kernel
/-- 小笠原諸島の復帰に伴う大蔵省関係法令の適用の暫定措置等に関する政令 21条1項: 「第二条」 → 国有財産法施行令 -/
theorem fail_343CO0000000202_4cd9d2fd : resolve T_323CO0000000246 ⟨[2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 小笠原諸島の復帰に伴う自治省関係法令の適用の暫定措置等に関する政令 15条1項: 「第二条」 → 小笠原諸島の復帰に伴う自治省関係法令の適用の暫定措置等に関する政令 -/
theorem fail_343CO0000000211_aed2456d : resolve T_343CO0000000211 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1_2条2項: 「第十条第四号」 → 地方公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 -/
theorem fail_343CO0000000345_da2a4187 : resolve T_343CO0000000345 ⟨[10], none, some [4]⟩ = .missingArticle := by decide +kernel
/-- 地方公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1_2条2項: 「第五号」 → 地方公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 -/
theorem fail_343CO0000000345_eceb7a58 : resolve T_343CO0000000345 ⟨[10], none, some [5]⟩ = .missingArticle := by decide +kernel
/-- 地方公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1_5条2項: 「第百三十一条第二項第二号」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_343CO0000000345_7496531a : resolve T_337AC0000000153 ⟨[131], some 2, some [2]⟩ = .missingArticle := by decide +kernel
/-- 地方公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 3条1項: 「第八十三条第二項第一号」 → 地方公務員等共済組合法 -/
theorem fail_343CO0000000345_dc6a8662 : resolve T_337AC0000000152 ⟨[83], some 2, some [1]⟩ = .missingPara := by decide +kernel
/-- 国家公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条1項: 「第四十一条第一項第一号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_343CO0000000349_3deb6473 : resolve T_333AC0000000129 ⟨[41], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合の更新組合員等で外国政府職員等の期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 3条1項: 「第八十条第二項第一号」 → 国家公務員共済組合法 -/
theorem fail_343CO0000000349_00b97450 : resolve T_333AC0000000128 ⟨[80], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 液化石油ガス器具等の技術上の基準等に関する省令 20条1項: 「第十号」 → 液化石油ガス器具等の技術上の基準等に関する省令 -/
theorem fail_343M50000400023_2feb740c : resolve T_343M50000400023 ⟨[20], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 社会保険労務士法施行規則 4条1項: 「第六号」 → 社会保険労務士法施行規則 -/
theorem fail_343M50002100001_a2d7f78c : resolve T_343M50002100001 ⟨[4], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 社会保険労務士法施行規則 4条1項: 「第七号」 → 社会保険労務士法施行規則 -/
theorem fail_343M50002100001_a659e503 : resolve T_343M50002100001 ⟨[4], some 1, some [7]⟩ = .missingItem := by decide +kernel
/-- 社会保険労務士法施行規則 4条1項: 「第八号」 → 社会保険労務士法施行規則 -/
theorem fail_343M50002100001_72f40ddd : resolve T_343M50002100001 ⟨[4], some 1, some [8]⟩ = .missingItem := by decide +kernel
/-- 地価公示法 12条1項: 「第十二条」 → 不動産鑑定士特例試験及び不動産鑑定士補特例試験に関する法律 -/
theorem fail_344AC0000000049_d44e556f : resolve T_345AC1000000015 ⟨[12], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 5条3項: 「第二条」 → 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_344AC0000000085_4c3008cd : resolve T_344AC0000000085 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 9条1項: 「第三条」 → 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_344AC0000000085_d227f65d : resolve T_344AC0000000085 ⟨[3], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 9条1項: 「第四条第二項」 → 労働保険の保険料の徴収等に関する法律 -/
theorem fail_344AC0000000085_1514880d : resolve T_344AC0000000084 ⟨[4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 13条1項: 「第六条」 → 労働保険の保険料の徴収等に関する法律 -/
theorem fail_344AC0000000085_f85915ba : resolve T_344AC0000000084 ⟨[6], none, none⟩ = .deletedArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 25条2項: 「第二十条の二第一項」 → 保険法 -/
theorem fail_344AC0000000085_a0c40716 : resolve T_420AC0000000056 ⟨[20,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 27条1項: 「第三十八条の九」 → 保険法 -/
theorem fail_344AC0000000085_a2d87f04 : resolve T_420AC0000000056 ⟨[38,9], none, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 27条1項: 「同条第二項」 → 保険法 -/
theorem fail_344AC0000000085_771dfcaf : resolve T_420AC0000000056 ⟨[38,9], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 29条1項: 「第三十八条の四第一項」 → 保険法 -/
theorem fail_344AC0000000085_a606f512 : resolve T_420AC0000000056 ⟨[38,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 失業保険法及び労働者災害補償保険法の一部を改正する法律及び労働保険の保険料の徴収等に関する法律の施行に伴う関係法律の整備等に関する法律 29条2項: 「第三十八条の五第二項」 → 保険法 -/
theorem fail_344AC0000000085_556a65d2 : resolve T_420AC0000000056 ⟨[38,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十四年度以後における私立学校教職員共済組合からの年金の額の改定に関する法律 4_6条1項: 「第八十八条の五」 → 国家公務員共済組合法 -/
theorem fail_344AC0000000094_6c00ee39 : resolve T_333AC0000000128 ⟨[88,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十四年度以後における私立学校教職員共済組合からの年金の額の改定に関する法律 4_6条1項: 「第三十二条の四」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_344AC0000000094_b3b98a66 : resolve T_333AC0000000129 ⟨[32,4], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw