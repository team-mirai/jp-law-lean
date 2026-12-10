import JpLaw.Basic
import JpLaw.Data.D013
import JpLaw.Data.D015
import JpLaw.Data.D020
import JpLaw.Data.D022
import JpLaw.Data.D047
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 独立行政法人国立病院機構の業務運営、財務及び会計並びに人事管理に関する省令 20条1項: 「第一条第一号」 → 保険医療機関及び保険薬局の指定並びに保険医及び保険薬剤師の登録に関する省令 -/
theorem fail_416M60000100077_bd5d8d47 : resolve T_332M50000100013 ⟨[1], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人国立病院機構の業務運営、財務及び会計並びに人事管理に関する省令 20条1項: 「第一条の三第一号」 → 保険医療機関及び保険薬局の指定並びに保険医及び保険薬剤師の登録に関する省令 -/
theorem fail_416M60000100077_5b7e0f0d : resolve T_332M50000100013 ⟨[1,3], none, some [1]⟩ = .missingArticle := by decide +kernel
/-- 武力攻撃事態等における国民の保護のための措置に関する法律第九十一条第一項の規定による許可を受けようとする外国医療関係者が厚生労働大臣に提出しなければならない書面等を定める省令 1条1項: 「第十九条第三項第三号」 → 武力攻撃事態等における国民の保護のための措置に関する法律施行令 -/
theorem fail_416M60000100130_a06caa46 : resolve T_416CO0000000275 ⟨[19], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 80条3項: 「前項第一号」 → 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 -/
theorem fail_416M60000100169_2dc06b29 : resolve T_416M60000100169 ⟨[80], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 80条3項: 「第二号」 → 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 -/
theorem fail_416M60000100169_725331bb : resolve T_416M60000100169 ⟨[80], some 2, some [2]⟩ = .missingItem := by decide +kernel
/-- 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 80条3項: 「第三号」 → 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 -/
theorem fail_416M60000100169_435b73a2 : resolve T_416M60000100169 ⟨[80], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 80条3項: 「第四号」 → 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 -/
theorem fail_416M60000100169_b1029fa2 : resolve T_416M60000100169 ⟨[80], some 2, some [4]⟩ = .missingItem := by decide +kernel
/-- 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 80条3項: 「第五号」 → 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 -/
theorem fail_416M60000100169_07a60c02 : resolve T_416M60000100169 ⟨[80], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 4条1項: 「第五十条」 → 医療機器及び体外診断用医薬品の製造管理及び品質管理の基準に関する省令 -/
theorem fail_416M60000100169_935bdefc : resolve T_416M60000100169 ⟨[50], none, none⟩ = .deletedArticle := by decide +kernel
/-- 動物用医薬品等取締規則 91_115_4条1項: 「第百十五条の七」 → 動物用医薬品等取締規則 -/
theorem fail_416M60000200107_d9753aef : resolve T_416M60000200107 ⟨[115,7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 動物用医薬品等取締規則 145条2項: 「第二十三条の二の十四第十九項」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律 -/
theorem fail_416M60000200107_58e9b9b1 : resolve T_335AC0000000145 ⟨[23,2,14], some 19, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の五第二項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_6f72dd12 : resolve T_416M60000400009 ⟨[1,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の六第一項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_ad4b05fe : resolve T_416M60000400009 ⟨[1,6], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第四項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_a57693ae : resolve T_416M60000400009 ⟨[1,6], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の七」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_16235ac6 : resolve T_416M60000400009 ⟨[1,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の四第二項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_7140c94b : resolve T_416M60000400009 ⟨[1,4], some 2, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の五第一項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_0aa62723 : resolve T_416M60000400009 ⟨[1,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の六第二項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_46ef7231 : resolve T_416M60000400009 ⟨[1,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 3条1項: 「第一条の八」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_f88e9769 : resolve T_416M60000400009 ⟨[1,8], none, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 5条1項: 「同条第二項」 → 独立行政法人エネルギー・金属鉱物資源機構の業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400009_2e7529c1 : resolve T_416M60000400009 ⟨[9], some 2, none⟩ = .missingPara := by decide +kernel
/-- 独立行政法人中小企業基盤整備機構の産業基盤整備業務を除く業務に係る業務運営、財務及び会計並びに人事管理に関する省令 26条1項: 「第四条第一号」 → 都市計画法 -/
theorem fail_416M60000400074_dfc93b04 : resolve T_343AC0000000100 ⟨[4], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人中小企業基盤整備機構の産業基盤整備業務を除く業務に係る業務運営、財務及び会計並びに人事管理に関する省令 34条1項: 「第八条第一項第四号」 → 独立行政法人中小企業基盤整備機構の産業基盤整備業務を除く業務に係る業務運営、財務及び会計並びに人事管理に関する省令 -/
theorem fail_416M60000400074_428cf83c : resolve T_416M60000400074 ⟨[8], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 鉱山保安法施行規則 24条1項: 「第一条の八第二項」 → 海洋汚染等及び海上災害の防止に関する法律施行令 -/
theorem fail_416M60000400096_a7e2ed3d : resolve T_346CO0000000201 ⟨[1,8], some 2, none⟩ = .missingPara := by decide +kernel
/-- 鉱業上使用する工作物等の技術基準を定める省令 4条1項: 「第九項」 → 鉱業上使用する工作物等の技術基準を定める省令 -/
theorem fail_416M60000400097_301faecd : resolve T_416M60000400097 ⟨[19], some 9, none⟩ = .missingPara := by decide +kernel
/-- 鉱業上使用する工作物等の技術基準を定める省令 4条1項: 「第十一項」 → 鉱業上使用する工作物等の技術基準を定める省令 -/
theorem fail_416M60000400097_e8088598 : resolve T_416M60000400097 ⟨[19], some 11, none⟩ = .missingPara := by decide +kernel
/-- 鉱業上使用する工作物等の技術基準を定める省令 4条1項: 「第十二項」 → 鉱業上使用する工作物等の技術基準を定める省令 -/
theorem fail_416M60000400097_2dcd5bef : resolve T_416M60000400097 ⟨[19], some 12, none⟩ = .missingPara := by decide +kernel
/-- 鉱業上使用する工作物等の技術基準を定める省令 4条1項: 「第十五項」 → 鉱業上使用する工作物等の技術基準を定める省令 -/
theorem fail_416M60000400097_c5484c98 : resolve T_416M60000400097 ⟨[19], some 15, none⟩ = .missingPara := by decide +kernel
/-- 鉱業上使用する工作物等の技術基準を定める省令 4条1項: 「第五十条」 → 鉱業上使用する工作物等の技術基準を定める省令 -/
theorem fail_416M60000400097_83009651 : resolve T_416M60000400097 ⟨[50], none, none⟩ = .missingArticle := by decide +kernel
/-- 鉱業上使用する工作物等の技術基準を定める省令 4条1項: 「第七十一条」 → 鉱業上使用する工作物等の技術基準を定める省令 -/
theorem fail_416M60000400097_8209eee0 : resolve T_416M60000400097 ⟨[71], none, none⟩ = .missingArticle := by decide +kernel
/-- 国際航海船舶及び国際港湾施設の保安の確保等に関する法律施行規則 48条1項: 「第十三項」 → 国際航海船舶及び国際港湾施設の保安の確保等に関する法律施行規則 -/
theorem fail_416M60000800059_526d9aea : resolve T_416M60000800059 ⟨[48], some 13, none⟩ = .missingPara := by decide +kernel
/-- 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -条1項: 「第六条」 → 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -/
theorem fail_416M60001FCA002_8233486c : resolve T_416M60001FCA002 ⟨[6], none, none⟩ = .deletedArticle := by decide +kernel
/-- 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -条1項: 「第七条第二項」 → 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -/
theorem fail_416M60001FCA002_0e89f806 : resolve T_416M60001FCA002 ⟨[7], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -条1項: 「第三項」 → 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -/
theorem fail_416M60001FCA002_cfc191ef : resolve T_416M60001FCA002 ⟨[7], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -条2項: 「第六条第一項」 → 外国為替法令に係る情報通信技術を活用した行政の推進等に関する法律施行規則 -/
theorem fail_416M60001FCA002_e1732ea4 : resolve T_416M60001FCA002 ⟨[6], some 1, none⟩ = .deletedArticle := by decide +kernel

end JpLaw