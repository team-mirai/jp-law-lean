import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D013
import JpLaw.Data.D018
import JpLaw.Data.D046
import JpLaw.Data.D047
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 地域再生法 17_36条12項: 「第二項」 → 地域再生法 -/
theorem fail_417AC0000000024_aaf11d77 : resolve T_417AC0000000024 ⟨[17], some 2, none⟩ = .missingPara := by decide +kernel
/-- 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 1条1項: 「第三項」 → 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 -/
theorem fail_417AC0000000048_42dfe30b : resolve T_417AC0000000048 ⟨[19], some 3, none⟩ = .missingPara := by decide +kernel
/-- 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 1条1項: 「第四項」 → 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 -/
theorem fail_417AC0000000048_92b72c03 : resolve T_417AC0000000048 ⟨[19], some 4, none⟩ = .missingPara := by decide +kernel
/-- 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 1条1項: 「第二十二条第一号」 → 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 -/
theorem fail_417AC0000000048_182c54b9 : resolve T_417AC0000000048 ⟨[22], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 1条1項: 「第三号」 → 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 -/
theorem fail_417AC0000000048_8d6fc94d : resolve T_417AC0000000048 ⟨[22], none, some [3]⟩ = .missingItem := by decide +kernel
/-- 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 1条1項: 「第四号」 → 原子力発電における使用済燃料の再処理等の実施及び廃炉の推進に関する法律 -/
theorem fail_417AC0000000048_9910c630 : resolve T_417AC0000000048 ⟨[22], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第九十八条の十七第一項」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_23284744 : resolve T_323AC0000000131 ⟨[98,17], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第一号」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_de0ebc8f : resolve T_323AC0000000131 ⟨[98,17], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第二号」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_0f5cdb3c : resolve T_323AC0000000131 ⟨[98,17], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第四項」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_046dd520 : resolve T_323AC0000000131 ⟨[98,17], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第九十八条の二十第五項」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_272b6949 : resolve T_323AC0000000131 ⟨[98,20], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第二号」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_b111be7c : resolve T_323AC0000000131 ⟨[98,20], some 5, some [2]⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第九十八条の二十一第三項」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_10817bbd : resolve T_323AC0000000131 ⟨[98,21], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 刑事収容施設及び被収容者等の処遇に関する法律 286条1項: 「第二号」 → 刑事訴訟法 -/
theorem fail_417AC0000000050_466c318d : resolve T_323AC0000000131 ⟨[98,21], some 3, some [2]⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人地域医療機能推進機構法 5条1項: 「第三項」 → 独立行政法人地域医療機能推進機構法 -/
theorem fail_417AC0000000071_e7b9f2a7 : resolve T_417AC0000000071 ⟨[5], some 3, none⟩ = .missingPara := by decide +kernel
/-- 会社法 33条7項: 「第二項」 → 会社法 -/
theorem fail_417AC0000000086_ec50e249 : resolve T_417AC0000000086 ⟨[28], some 2, none⟩ = .missingPara := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 19条2項: 「第九十四条第二項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417AC0000000087_33e7fe55 : resolve T_417AC0000000087 ⟨[94], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 19条2項: 「第二百十一条第三項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417AC0000000087_fc318607 : resolve T_417AC0000000087 ⟨[211], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 19条2項: 「第六項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417AC0000000087_20413d88 : resolve T_417AC0000000087 ⟨[211], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 20条1項: 「第六十四条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417AC0000000087_2c7e97b0 : resolve T_417AC0000000087 ⟨[64], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 41条1項: 「第百十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417AC0000000087_8b13dad0 : resolve T_417AC0000000087 ⟨[119], none, none⟩ = .missingArticle := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 42条7項: 「第九百十一条第三項第三十号」 → 会社法 -/
theorem fail_417AC0000000087_8dec8984 : resolve T_417AC0000000086 ⟨[911], some 3, some [30]⟩ = .missingItem := by decide +kernel
/-- 会社法の施行に伴う関係法律の整備等に関する法律 48条1項: 「第六十六条第一項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_417AC0000000087_7c99766d : resolve T_417AC0000000087 ⟨[66], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 19条1項: 「第三十三条第二項」 → 郵政民営化法 -/
theorem fail_417AC0000000097_73c0260d : resolve T_417AC0000000097 ⟨[33], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 42条1項: 「第三十二条」 → 郵政民営化法 -/
theorem fail_417AC0000000097_2d70b585 : resolve T_417AC0000000097 ⟨[32], none, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 172条1項: 「第五条第二項第八号」 → 郵政民営化法 -/
theorem fail_417AC0000000097_27ffc61d : resolve T_417AC0000000097 ⟨[5], some 2, some [8]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法 172条1項: 「第二十四条の二第一項」 → 郵政民営化法 -/
theorem fail_417AC0000000097_f02be4a7 : resolve T_417AC0000000097 ⟨[24,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 172条1項: 「第二項」 → 郵政民営化法 -/
theorem fail_417AC0000000097_2d4f6534 : resolve T_417AC0000000097 ⟨[24,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 179条1項: 「第七十条第七項」 → 郵政民営化法 -/
theorem fail_417AC0000000097_3da41695 : resolve T_417AC0000000097 ⟨[70], some 7, none⟩ = .deletedArticle := by decide +kernel
/-- 郵政民営化法 179条17項: 「第八十一条の三第一項」 → 法人税法 -/
theorem fail_417AC0000000097_809e30d2 : resolve T_340AC0000000034 ⟨[81,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 179条18項: 「第八十一条の二十第一項第一号」 → 法人税法 -/
theorem fail_417AC0000000097_05f6ce09 : resolve T_340AC0000000034 ⟨[81,20], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 179条23項: 「第二条第二項第二十七号の二」 → 租税特別措置法 -/
theorem fail_417AC0000000097_ee5afc5c : resolve T_332AC0000000026 ⟨[2], some 2, some [27,2]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法 179条25項: 「第二条第十八号の四」 → 法人税法 -/
theorem fail_417AC0000000097_5d6c40cb : resolve T_340AC0000000034 ⟨[2], none, some [18,4]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法 186条1項: 「第二十九条第二項」 → 郵政民営化法 -/
theorem fail_417AC0000000097_e95372f2 : resolve T_417AC0000000097 ⟨[29], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 186条1項: 「第三十条」 → 郵政民営化法 -/
theorem fail_417AC0000000097_f2d09fc5 : resolve T_417AC0000000097 ⟨[30], none, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 186条1項: 「第二十九条第一項」 → 郵政民営化法 -/
theorem fail_417AC0000000097_9afeeb5b : resolve T_417AC0000000097 ⟨[29], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 郵政民営化法 1条1項: 「第十二号」 → 郵政民営化法 -/
theorem fail_417AC0000000097_1e042451 : resolve T_417AC0000000097 ⟨[196], none, some [12]⟩ = .missingItem := by decide +kernel
/-- 郵政民営化法 1条1項: 「第百九十七条」 → 郵政民営化法 -/
theorem fail_417AC0000000097_7a07c48f : resolve T_417AC0000000097 ⟨[197], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本郵政株式会社法 1条1項: 「第二十三条」 → 日本郵政株式会社法 -/
theorem fail_417AC0000000098_c9636d82 : resolve T_417AC0000000098 ⟨[23], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本郵政株式会社法 3_3条2項: 「同条第六号の二」 → 日本郵政株式会社法 -/
theorem fail_417AC0000000098_d878f62c : resolve T_417AC0000000098 ⟨[12,2], none, some [6,2]⟩ = .missingItem := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五条の十」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_3122fd70 : resolve T_416AC0000000059 ⟨[5,10], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7d10fad4 : resolve T_416AC0000000059 ⟨[12], some 4, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_99ee48e3 : resolve T_416AC0000000059 ⟨[19], some 3, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a01fdf92 : resolve T_416AC0000000059 ⟨[40], some 2, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7697b26a : resolve T_416AC0000000059 ⟨[41,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律施行令 -/
theorem fail_417CO0000000055_93727995 : resolve T_417CO0000000055 ⟨[46], some 3, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十六条の二第一項」 → 市町村の合併の特例に関する法律施行令 -/
theorem fail_417CO0000000055_60185a5c : resolve T_417CO0000000055 ⟨[46,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百三十二条」 → 市町村の合併の特例に関する法律施行令 -/
theorem fail_417CO0000000055_1e9b2c85 : resolve T_417CO0000000055 ⟨[132], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十四条第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_fa67973b : resolve T_416AC0000000059 ⟨[44], some 3, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十六条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_b1db3c97 : resolve T_416AC0000000059 ⟨[46], some 2, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_467f2792 : resolve T_416AC0000000059 ⟨[46], some 3, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十六条の二第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_9e55dbc0 : resolve T_416AC0000000059 ⟨[46,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第六十八条第一項第二号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_d319eb9c : resolve T_416AC0000000059 ⟨[68], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_537fb9dd : resolve T_416AC0000000059 ⟨[68], some 1, some [5]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八十六条の四」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_87cfa20e : resolve T_416AC0000000059 ⟨[86,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百二十六条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_9db64724 : resolve T_416AC0000000059 ⟨[126], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_181dcbbb : resolve T_416AC0000000059 ⟨[46,2], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十八条の二第五項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_722bd680 : resolve T_416AC0000000059 ⟨[48,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十九条第七項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8c17a492 : resolve T_416AC0000000059 ⟨[49], some 7, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第九項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ea3cc430 : resolve T_416AC0000000059 ⟨[49], some 9, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四十九条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_81f31cb1 : resolve T_416AC0000000059 ⟨[49,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五十七条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_5e5cc829 : resolve T_416AC0000000059 ⟨[57], some 2, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a8f04615 : resolve T_416AC0000000059 ⟨[61], some 4, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a50c837a : resolve T_416AC0000000059 ⟨[62], some 8, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第九項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_77e5f112 : resolve T_416AC0000000059 ⟨[62], some 9, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_16394fda : resolve T_416AC0000000059 ⟨[68], some 1, some [3]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第六号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7ed56fb8 : resolve T_416AC0000000059 ⟨[68], some 1, some [6]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_1a1bf1dd : resolve T_416AC0000000059 ⟨[68], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_4931e88f : resolve T_416AC0000000059 ⟨[68], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第六十八条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_e943652c : resolve T_416AC0000000059 ⟨[68,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第六十八条の三」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8ff2d97c : resolve T_416AC0000000059 ⟨[68,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七十二条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_518ba3d0 : resolve T_416AC0000000059 ⟨[72], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七十三条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_060056c4 : resolve T_416AC0000000059 ⟨[73], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七十五条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_4dc9e252 : resolve T_416AC0000000059 ⟨[75], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七十六条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_88cf180a : resolve T_416AC0000000059 ⟨[76], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_1bab65a2 : resolve T_416AC0000000059 ⟨[62], some 7, none⟩ = .missingPara := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七十七条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_c6923324 : resolve T_416AC0000000059 ⟨[77], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八十条第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_9b889b36 : resolve T_416AC0000000059 ⟨[80], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八十一条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_44719d2f : resolve T_416AC0000000059 ⟨[81], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八十四条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_0b2a4e78 : resolve T_416AC0000000059 ⟨[84], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八十六条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_096a7bbd : resolve T_416AC0000000059 ⟨[86], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_b5fcacb4 : resolve T_416AC0000000059 ⟨[106], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百八条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a86899a4 : resolve T_416AC0000000059 ⟨[108], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百二十九条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_74fca1c2 : resolve T_416AC0000000059 ⟨[129], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百三十四条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_59d1287c : resolve T_416AC0000000059 ⟨[134], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百三十六条の二第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_f83024f8 : resolve T_416AC0000000059 ⟨[136,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百三十九条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_593da253 : resolve T_416AC0000000059 ⟨[139], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百四十一条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_958614f3 : resolve T_416AC0000000059 ⟨[141], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百四十七条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_58ed32a3 : resolve T_416AC0000000059 ⟨[147,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百四十八条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_d8c7a478 : resolve T_416AC0000000059 ⟨[148], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_818bbe61 : resolve T_416AC0000000059 ⟨[148], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百四十八条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_1973c4fe : resolve T_416AC0000000059 ⟨[148,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百五十一条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_5abf0814 : resolve T_416AC0000000059 ⟨[151,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百五十一条の五」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8bb4b55c : resolve T_416AC0000000059 ⟨[151,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百五十二条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a986a5b2 : resolve T_416AC0000000059 ⟨[152], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六十一条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_b13e8671 : resolve T_416AC0000000059 ⟨[161], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六十四条の五」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_2debfd63 : resolve T_416AC0000000059 ⟨[164,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六十四条の七」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7e535fda : resolve T_416AC0000000059 ⟨[164,7], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六十五条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a1dfb945 : resolve T_416AC0000000059 ⟨[165,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六十六条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_f6d4de40 : resolve T_416AC0000000059 ⟨[166], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百六十七条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_3977e9f0 : resolve T_416AC0000000059 ⟨[167], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百七十二条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a27a7dbf : resolve T_416AC0000000059 ⟨[172,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百七十五条第一項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_bee1ada7 : resolve T_416AC0000000059 ⟨[175], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_271e3c92 : resolve T_416AC0000000059 ⟨[175], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第十項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_cbd0e093 : resolve T_416AC0000000059 ⟨[175], some 10, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百七十六条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_2788b11e : resolve T_416AC0000000059 ⟨[176], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百七十八条の三」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_f3b1c1e2 : resolve T_416AC0000000059 ⟨[178,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百七十九条第一項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8936f61e : resolve T_416AC0000000059 ⟨[179], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_47ecca32 : resolve T_416AC0000000059 ⟨[179], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百七十九条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_0dbadd8f : resolve T_416AC0000000059 ⟨[179,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百九十七条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7201b85a : resolve T_416AC0000000059 ⟨[197], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百九十七条の二第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_6f234e79 : resolve T_416AC0000000059 ⟨[197,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_05c06206 : resolve T_416AC0000000059 ⟨[197,2], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百九十九条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_81678d18 : resolve T_416AC0000000059 ⟨[199,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第百九十九条の五」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_f2c9a816 : resolve T_416AC0000000059 ⟨[199,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_857fa1dd : resolve T_416AC0000000059 ⟨[204], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7d6599a8 : resolve T_416AC0000000059 ⟨[205], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_d15d3914 : resolve T_416AC0000000059 ⟨[205], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百八条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_9d1da774 : resolve T_416AC0000000059 ⟨[208], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百九条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_5d6b5b0f : resolve T_416AC0000000059 ⟨[209], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百九条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_5b92dff3 : resolve T_416AC0000000059 ⟨[209,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百十一条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_80543f47 : resolve T_416AC0000000059 ⟨[211], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百十四条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_383e1919 : resolve T_416AC0000000059 ⟨[214], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百十七条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_eb595841 : resolve T_416AC0000000059 ⟨[217], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百十九条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8edcb5fc : resolve T_416AC0000000059 ⟨[219], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十条第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_21861321 : resolve T_416AC0000000059 ⟨[220], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_4e1b6f26 : resolve T_416AC0000000059 ⟨[220], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第四項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7f9bc1a3 : resolve T_416AC0000000059 ⟨[220], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十一条第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_1689a33a : resolve T_416AC0000000059 ⟨[221], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十二条第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_f4dd060c : resolve T_416AC0000000059 ⟨[222], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十三条第三項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_4ee1e98c : resolve T_416AC0000000059 ⟨[223], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十三条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_628223b6 : resolve T_416AC0000000059 ⟨[223,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十四条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a72a6a72 : resolve T_416AC0000000059 ⟨[224,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百二十四条の三」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_dc17e67a : resolve T_416AC0000000059 ⟨[224,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十四条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_82776401 : resolve T_416AC0000000059 ⟨[234], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十五条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_dc94c8db : resolve T_416AC0000000059 ⟨[235], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十五条の二第一号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_30634f94 : resolve T_416AC0000000059 ⟨[235,2], none, some [1]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百一条の十五」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_1faaf607 : resolve T_416AC0000000059 ⟨[201,15], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_2657e7a9 : resolve T_416AC0000000059 ⟨[235,2], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第三号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_2f6df094 : resolve T_416AC0000000059 ⟨[235,2], none, some [3]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十五条の三」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a3c9fed0 : resolve T_416AC0000000059 ⟨[235,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十五条の四第二号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_34671c77 : resolve T_416AC0000000059 ⟨[235,4], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十五条の六」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7710deb0 : resolve T_416AC0000000059 ⟨[235,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十六条第一項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_0b0f9d34 : resolve T_416AC0000000059 ⟨[236], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ae2a0952 : resolve T_416AC0000000059 ⟨[236], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十六条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_4d0dc6aa : resolve T_416AC0000000059 ⟨[236,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十八条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ede12182 : resolve T_416AC0000000059 ⟨[238,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十九条第一項第二号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_08d27879 : resolve T_416AC0000000059 ⟨[239], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_6e97d89f : resolve T_416AC0000000059 ⟨[239], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百三十九条の二第一項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_e97ee835 : resolve T_416AC0000000059 ⟨[239,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_62dabcd5 : resolve T_416AC0000000059 ⟨[240], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十一条第一号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_c0b7c0b9 : resolve T_416AC0000000059 ⟨[241], none, some [1]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十二条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_991e4893 : resolve T_416AC0000000059 ⟨[242], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十三条第一項第二号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_b4358021 : resolve T_416AC0000000059 ⟨[243], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第九号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_d288740f : resolve T_416AC0000000059 ⟨[243], some 1, some [9]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_f3d51b3e : resolve T_416AC0000000059 ⟨[243], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十四条第一項第二号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_442c4062 : resolve T_416AC0000000059 ⟨[244], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第五号の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_75bb1347 : resolve T_416AC0000000059 ⟨[244], some 1, some [5,2]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第七号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_e5472f26 : resolve T_416AC0000000059 ⟨[244], some 1, some [7]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第八号」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_a7696dc1 : resolve T_416AC0000000059 ⟨[244], some 1, some [8]⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ab6951ba : resolve T_416AC0000000059 ⟨[244], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十五条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ce73ea0c : resolve T_416AC0000000059 ⟨[245], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十七条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_5662cb7f : resolve T_416AC0000000059 ⟨[247], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十九条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_70f1185e : resolve T_416AC0000000059 ⟨[249,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十九条の五」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_472d4018 : resolve T_416AC0000000059 ⟨[249,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_0ee78bef : resolve T_416AC0000000059 ⟨[250], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十八条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_b31ba2aa : resolve T_416AC0000000059 ⟨[248], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百四十九条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_393fe1a8 : resolve T_416AC0000000059 ⟨[249], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十一条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_7d7162f3 : resolve T_416AC0000000059 ⟨[251], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十二条の三」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_878cb66d : resolve T_416AC0000000059 ⟨[252,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十三条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_e52675ef : resolve T_416AC0000000059 ⟨[253,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十四条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_199647c5 : resolve T_416AC0000000059 ⟨[254,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十五条第四項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_21c26a5e : resolve T_416AC0000000059 ⟨[255], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第六項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_97be1822 : resolve T_416AC0000000059 ⟨[255], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百五十五条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8ea1868a : resolve T_416AC0000000059 ⟨[255,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百六十四条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_6beb1cb6 : resolve T_416AC0000000059 ⟨[264], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百六十六条第一項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_6083436c : resolve T_416AC0000000059 ⟨[266], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_31c8fe32 : resolve T_416AC0000000059 ⟨[266], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百六十七条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8c80023e : resolve T_416AC0000000059 ⟨[267], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百六十八条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ff35cfa3 : resolve T_416AC0000000059 ⟨[268], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百六十九条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_954e5656 : resolve T_416AC0000000059 ⟨[269], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百六十九条の二」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_4d7fa1be : resolve T_416AC0000000059 ⟨[269,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百七十条第一項」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_ffe09cd7 : resolve T_416AC0000000059 ⟨[270], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百七十一条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_8fbf0640 : resolve T_416AC0000000059 ⟨[271], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百七十一条の五」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_beebb922 : resolve T_416AC0000000059 ⟨[271,5], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 19条1項: 「第二百七十五条」 → 市町村の合併の特例に関する法律 -/
theorem fail_417CO0000000055_df4113e7 : resolve T_416AC0000000059 ⟨[275], none, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 44条1項: 「第二百四十二条第十項」 → 市町村の合併の特例に関する法律施行令 -/
theorem fail_417CO0000000055_9e724364 : resolve T_417CO0000000055 ⟨[242], some 10, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 44条1項: 「第二百四十三条の二の七第八項」 → 市町村の合併の特例に関する法律施行令 -/
theorem fail_417CO0000000055_7087d830 : resolve T_417CO0000000055 ⟨[243,2,7], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 市町村の合併の特例に関する法律施行令 44条1項: 「第二百四十三条の二の八第一項」 → 市町村の合併の特例に関する法律施行令 -/
theorem fail_417CO0000000055_5b99740e : resolve T_417CO0000000055 ⟨[243,2,8], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 特定障害者に対する特別障害給付金の支給に関する法律施行令 9条1項: 「第百一条」 → 特定障害者に対する特別障害給付金の支給に関する法律 -/
theorem fail_417CO0000000056_935d7732 : resolve T_416AC1000000166 ⟨[101], none, none⟩ = .missingArticle := by decide +kernel
/-- 特定障害者に対する特別障害給付金の支給に関する法律施行令 9条1項: 「同条第一項」 → 特定障害者に対する特別障害給付金の支給に関する法律 -/
theorem fail_417CO0000000056_b8bc2cfc : resolve T_416AC1000000166 ⟨[101], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 特定障害者に対する特別障害給付金の支給に関する法律施行令 9条1項: 「第三条第一項第三号」 → 特定障害者に対する特別障害給付金の支給に関する法律 -/
theorem fail_417CO0000000056_ad465e3b : resolve T_416AC1000000166 ⟨[3], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律関係手数料令 3条1項: 「第六項」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律関係手数料令 -/
theorem fail_417CO0000000091_e4aab531 : resolve T_417CO0000000091 ⟨[9], some 6, none⟩ = .missingPara := by decide +kernel
/-- 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律関係手数料令 3条1項: 「第六項第二号」 → 医薬品、医療機器等の品質、有効性及び安全性の確保等に関する法律関係手数料令 -/
theorem fail_417CO0000000091_51813b6f : resolve T_417CO0000000091 ⟨[9], some 6, some [2]⟩ = .missingPara := by decide +kernel
/-- 日本道路公団等の民営化に伴う経過措置及び関係政令の整備等に関する政令 13条1項: 「第四十八条第一号」 → 日本道路公団等民営化関係法施行法 -/
theorem fail_417CO0000000203_20c55269 : resolve T_416AC0000000102 ⟨[48], none, some [1]⟩ = .missingArticle := by decide +kernel
/-- 日本道路公団等の民営化に伴う経過措置及び関係政令の整備等に関する政令 14条1項: 「第四十八条第六号」 → 日本道路公団等民営化関係法施行法 -/
theorem fail_417CO0000000203_e06473b1 : resolve T_416AC0000000102 ⟨[48], none, some [6]⟩ = .missingArticle := by decide +kernel

end JpLaw