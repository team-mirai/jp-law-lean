import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D007
import JpLaw.Data.D008
import JpLaw.Data.D009
import JpLaw.Data.D011
import JpLaw.Data.D014
import JpLaw.Data.D016
import JpLaw.Data.D018
import JpLaw.Data.D027
import JpLaw.Data.D052
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 農業共済再保険特別会計における農作物共済、畑作物共済及び果樹共済に係る再保険金の支払財源の不足に充てるための一般会計からする繰入金等に関する法律 2条1項: 「第六条第二項」 → 特別会計に関する法律 -/
theorem fail_356AC0000000001_cde2dd40 : resolve T_419AC0000000023 ⟨[6], some 2, none⟩ = .missingPara := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 4条1項: 「第百二十三条」 → 国家公務員共済組合法 -/
theorem fail_356AC0000000093_3f17482d : resolve T_333AC0000000128 ⟨[123], none, none⟩ = .deletedArticle := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 5条1項: 「第六項」 → 地方公務員等共済組合法 -/
theorem fail_356AC0000000093_f645d4d2 : resolve T_337AC0000000152 ⟨[142], some 6, none⟩ = .missingPara := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 5条3項: 「第百四十四条の十第四項第一号」 → 地方公務員等共済組合法 -/
theorem fail_356AC0000000093_8f023fb5 : resolve T_337AC0000000152 ⟨[144,10], some 4, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 5条3項: 「第百三十二条の四十第二項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_356AC0000000093_54b1561c : resolve T_337AC0000000153 ⟨[132,40], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 6条1項: 「第三十五条第一項第一号」 → 私立学校教職員共済法 -/
theorem fail_356AC0000000093_de3b98fe : resolve T_328AC0000000245 ⟨[35], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 9条1項: 「第五十条」 → 自動車損害賠償保障法 -/
theorem fail_356AC0000000093_25498d41 : resolve T_330AC0000000097 ⟨[50], none, none⟩ = .deletedArticle := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 9条1項: 「第五十六条第一項」 → 自動車損害賠償保障法 -/
theorem fail_356AC0000000093_a8f73083 : resolve T_330AC0000000097 ⟨[56], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律 14条2項: 「前二項」に対応する条項が無い -/
theorem noante_356AC0000000093_d296fbba : (parasBefore T_356AC0000000093 [14] 2).any (fun n => decide (n < 2)) = true := by decide +kernel
/-- 農住組合法施行令 3条1項: 「第九十八条第三項」 → 農住組合法 -/
theorem fail_356CO0000000170_355ce4f1 : resolve T_355AC0000000086 ⟨[98], some 3, none⟩ = .missingPara := by decide +kernel
/-- 国家公務員共済組合の更新組合員等で旧特別調達庁の職員期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条1項: 「第四十一条第一項第一号」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_356CO0000000293_3deb6473 : resolve T_333AC0000000129 ⟨[41], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 国家公務員共済組合の更新組合員等で旧特別調達庁の職員期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条2項: 「第五十一条の二第三項」 → 国家公務員共済組合法の長期給付に関する施行法 -/
theorem fail_356CO0000000293_a2831380 : resolve T_333AC0000000129 ⟨[51,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員共済組合の更新組合員等で旧特別調達庁の職員期間を有するものが申出をした場合における長期給付に関する措置等に関する政令 1条2項: 「第百三十一条第一項」 → 地方公務員等共済組合法の長期給付等に関する施行法 -/
theorem fail_356CO0000000296_c208677b : resolve T_337AC0000000153 ⟨[131], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 受信機に係る技術上の規格を定める省令 13_2条1項: 「第四十九条の十七」 → 受信機に係る技術上の規格を定める省令 -/
theorem fail_356M50000008019_84f4d2dc : resolve T_356M50000008019 ⟨[49,17], none, none⟩ = .missingArticle := by decide +kernel
/-- 出入国管理及び難民認定法施行規則 25条1項: 「同条第四項」 → 出入国管理及び難民認定法 -/
theorem fail_356M50000010054_5d485276 : resolve T_326CO0000000319 ⟨[22,3], some 4, none⟩ = .missingPara := by decide +kernel
/-- 特定無線設備の技術基準適合証明等に関する規則 2条1項: 「第五十四条第二号」 → 特定無線設備の技術基準適合証明等に関する規則 -/
theorem fail_356M50001000037_653fd3d3 : resolve T_356M50001000037 ⟨[54], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 農住組合法施行規則 14条1項: 「第十七条第七号」 → 農住組合法施行規則 -/
theorem fail_356M50004202001_3ec9e4a9 : resolve T_356M50004202001 ⟨[17], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人日本高速道路保有・債務返済機構又は鉄道事業者等が締結する退職金支払確保契約に関する省令 1条1項: 「第百八条第一項」 → 法人税法施行令 -/
theorem fail_356M50004800003_1a623f71 : resolve T_340CO0000000097 ⟨[108], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第五十一条」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_351b0328 : resolve T_357AC1000000064 ⟨[51], none, none⟩ = .missingArticle := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第五十三条」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_c8ce695c : resolve T_357AC1000000064 ⟨[53], none, none⟩ = .missingArticle := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第五十七条」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_4c179ac0 : resolve T_357AC1000000064 ⟨[57], none, none⟩ = .missingArticle := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第二十二条第四項」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_510f6392 : resolve T_357AC1000000064 ⟨[22], some 4, none⟩ = .missingPara := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第三項」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_814ff047 : resolve T_357AC1000000064 ⟨[44], some 3, none⟩ = .missingPara := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第四十五条第一号」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_4957f1ff : resolve T_357AC1000000064 ⟨[45], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 深海底鉱業暫定措置法 39条1項: 「第二号」 → 深海底鉱業暫定措置法 -/
theorem fail_357AC1000000064_fdad63dd : resolve T_357AC1000000064 ⟨[45], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 銀行法施行令 4_2_2条1項: 「第三項第二号」 → 銀行法施行令 -/
theorem fail_357CO0000000040_21d805fb : resolve T_357CO0000000040 ⟨[4,2], some 3, some [2]⟩ = .missingItem := by decide +kernel
/-- 長期信用銀行法施行令 5条1項: 「第十二条の三」 → 長期信用銀行法 -/
theorem fail_357CO0000000042_50a1dce6 : resolve T_327AC0000000187 ⟨[12,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 長期信用銀行法施行令 5条3項: 「第五十二条の六十一第二項」 → 銀行法 -/
theorem fail_357CO0000000042_2860bdfd : resolve T_356AC0000000059 ⟨[52,61], some 2, none⟩ = .missingPara := by decide +kernel
/-- 長期信用銀行法施行令 6_6条1項: 「第三十七条の四第二項」 → 金融商品取引法 -/
theorem fail_357CO0000000042_9010976a : resolve T_323AC0000000025 ⟨[37,4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 長期信用銀行法施行令 11_2条1項: 「第五十二条の六十一第三項」 → 銀行法 -/
theorem fail_357CO0000000042_75d8f987 : resolve T_356AC0000000059 ⟨[52,61], some 3, none⟩ = .missingPara := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律に基づく特定地域に係る国の負担、補助等の特例に関する政令 10条1項: 「附則第十八項」 → 土地改良法施行令 -/
theorem fail_357CO0000000050_d9fb6e4e : resolve S_324CO0000000295 ⟨[0], some 18, none⟩ = .missingArticle := by decide +kernel
/-- 行政改革を推進するため当面講ずべき措置の一環としての国の補助金等の縮減その他の臨時の特例措置に関する法律に基づく特定地域に係る国の負担、補助等の特例に関する政令 10条1項: 「第二十一項」 → 土地改良法施行令 -/
theorem fail_357CO0000000050_661e3148 : resolve S_324CO0000000295 ⟨[0], some 21, none⟩ = .missingArticle := by decide +kernel

end JpLaw