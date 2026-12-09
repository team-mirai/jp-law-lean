import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D003
import JpLaw.Data.D028
import JpLaw.Data.D039
import JpLaw.Data.D043
import JpLaw.Data.D044
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 自転車競技法施行規則 17条1項: 「第四号」 → 自転車競技法施行規則 -/
theorem fail_414M60000400097_722d1798 : resolve T_414M60000400097 ⟨[16], some 1, some [4]⟩ = .deletedItem := by decide +kernel
/-- 自転車競技法施行規則 26条2項: 「第三十三条」 → 地方財政法 -/
theorem fail_414M60000400097_8f90910c : resolve T_323AC0000000109 ⟨[33], none, none⟩ = .missingArticle := by decide +kernel
/-- 小型自動車競走法施行規則 24条2項: 「第三十三条」 → 地方財政法 -/
theorem fail_414M60000400098_8f90910c : resolve T_323AC0000000109 ⟨[33], none, none⟩ = .missingArticle := by decide +kernel
/-- 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 5条2項: 「第四条の二」 → 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 -/
theorem fail_414M60000402004_4b18a779 : resolve T_414M60000402004 ⟨[4,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 9条2項: 「第四条の二第一項第一号」 → 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 -/
theorem fail_414M60000402004_6139d19f : resolve T_414M60000402004 ⟨[4,2], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 9条2項: 「第二号」 → 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 -/
theorem fail_414M60000402004_1cb1e03f : resolve T_414M60000402004 ⟨[4,2], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 9条2項: 「第四条の二第二項」 → 国際物流拠点産業集積措置実施計画及び特定国際物流拠点事業の認定申請及び実施状況の報告等に関する命令 -/
theorem fail_414M60000402004_6ce3936d : resolve T_414M60000402004 ⟨[4,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 特定建設資材に係る分別解体等に関する省令 6条1項: 「第四号」 → 特定建設資材に係る分別解体等に関する省令 -/
theorem fail_414M60000800017_87063849 : resolve T_414M60000800017 ⟨[5], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 特定建設資材に係る分別解体等に関する省令 6条1項: 「第九号」 → 特定建設資材に係る分別解体等に関する省令 -/
theorem fail_414M60000800017_9b0a6385 : resolve T_414M60000800017 ⟨[5], some 1, some [9]⟩ = .missingItem := by decide +kernel
/-- 特定建設資材に係る分別解体等に関する省令 10条1項: 「第五条の五第一項」 → 建設工事に係る資材の再資源化等に関する法律施行令 -/
theorem fail_414M60000800017_12e3664b : resolve T_412CO0000000495 ⟨[5,5], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 特定建設資材に係る分別解体等に関する省令 10条1項: 「同条第二項」 → 建設工事に係る資材の再資源化等に関する法律施行令 -/
theorem fail_414M60000800017_d1195d4e : resolve T_412CO0000000495 ⟨[5,5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 特定建設資材に係る分別解体等に関する省令 10条3項: 「前項第一号」 → 特定建設資材に係る分別解体等に関する省令 -/
theorem fail_414M60000800017_f8b92d06 : resolve T_414M60000800017 ⟨[10], some 2, some [1]⟩ = .missingItem := by decide +kernel
/-- 都市再生特別措置法施行規則 12_11条1項: 「第四十六条第二十八項第一号」 → 都市再生特別措置法 -/
theorem fail_414M60000800066_dd3b1afd : resolve T_414AC0000000022 ⟨[46], some 28, some [1]⟩ = .missingItem := by decide +kernel
/-- 都市再生特別措置法施行規則 13条1項: 「第四十六条第二十八項第二号」 → 都市再生特別措置法 -/
theorem fail_414M60000800066_c8aab25b : resolve T_414AC0000000022 ⟨[46], some 28, some [2]⟩ = .missingItem := by decide +kernel
/-- 都市再生特別措置法施行規則 30_3条1項: 「第八十一条第十六項第二号」 → 都市再生特別措置法 -/
theorem fail_414M60000800066_428ae991 : resolve T_414AC0000000022 ⟨[81], some 16, some [2]⟩ = .missingItem := by decide +kernel
/-- 都市再生特別措置法施行規則 31条1項: 「第六号」 → 都市再生特別措置法施行規則 -/
theorem fail_414M60000800066_a624b142 : resolve T_414M60000800066 ⟨[31], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 鳥獣の保護及び管理並びに狩猟の適正化に関する法律施行規則 19_8条1項: 「第三十二条の三第七項」 → 鳥獣の保護及び管理並びに狩猟の適正化に関する法律施行規則 -/
theorem fail_414M60001000028_4344a925 : resolve T_414M60001000028 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 鳥獣の保護及び管理並びに狩猟の適正化に関する法律施行規則 19_8条1項: 「第三十二条の十一第一項」 → 鳥獣の保護及び管理並びに狩猟の適正化に関する法律施行規則 -/
theorem fail_414M60001000028_3940cb1e : resolve T_414M60001000028 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 鳥獣の保護及び管理並びに狩猟の適正化に関する法律施行規則 38条1項: 「第二条第十八号」 → 電気通信事業法 -/
theorem fail_414M60001000028_149b1a37 : resolve T_359AC0000000086 ⟨[2], none, some [18]⟩ = .missingItem := by decide +kernel
/-- 使用済自動車の再資源化等に関する法律施行規則 30条1項: 「第三十二条の三第七項」 → 使用済自動車の再資源化等に関する法律施行規則 -/
theorem fail_414M60001400007_9112027f : resolve T_414M60001400007 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 使用済自動車の再資源化等に関する法律施行規則 30条1項: 「第三十二条の十一第一項」 → 使用済自動車の再資源化等に関する法律施行規則 -/
theorem fail_414M60001400007_4ddbfd30 : resolve T_414M60001400007 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 少年警察活動規則 21条1項: 「第百二条の二第一項」 → 少年法 -/
theorem fail_414M60400000020_1e3ba169 : resolve T_323AC0000000168 ⟨[102,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 少年警察活動規則 21条1項: 「同条第一項第一号」 → 少年法 -/
theorem fail_414M60400000020_27e20b46 : resolve T_323AC0000000168 ⟨[102,2], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 少年警察活動規則 21条1項: 「第二百二十四条」 → 少年法 -/
theorem fail_414M60400000020_2b987a4c : resolve T_323AC0000000168 ⟨[224], none, none⟩ = .missingArticle := by decide +kernel
/-- 少年警察活動規則 21条1項: 「第百九十九条第二項」 → 少年法 -/
theorem fail_414M60400000020_1a2bbf6e : resolve T_323AC0000000168 ⟨[199], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 株式会社産業再生機構法 8条1項: 「第百六十六条第三項」 → 商法 -/
theorem fail_415AC0000000027_da22c368 : resolve T_132AC0000000048 ⟨[166], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 株式会社産業再生機構法 8条1項: 「第三十三条ノ二第二項」 → 商法 -/
theorem fail_415AC0000000027_0131c25d : resolve T_132AC0000000048 ⟨[33,2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 株式会社産業再生機構法 10条1項: 「第百六十七条」 → 商法 -/
theorem fail_415AC0000000027_af484b14 : resolve T_132AC0000000048 ⟨[167], none, none⟩ = .deletedArticle := by decide +kernel
/-- 株式会社産業再生機構法 10条2項: 「第百七十三条」 → 商法 -/
theorem fail_415AC0000000027_131ed312 : resolve T_132AC0000000048 ⟨[173], none, none⟩ = .deletedArticle := by decide +kernel
/-- 株式会社産業再生機構法 10条2項: 「第百六十八条第一項第八号」 → 商法 -/
theorem fail_415AC0000000027_9a4f4f02 : resolve T_132AC0000000048 ⟨[168], some 1, some [8]⟩ = .deletedArticle := by decide +kernel
/-- 株式会社産業再生機構法 20条2項: 「第七条ノ二」 → 金融機関の信託業務の兼営等に関する法律 -/
theorem fail_415AC0000000027_50a7a458 : resolve T_318AC0000000043 ⟨[7,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 株式会社産業再生機構法 20条2項: 「第七号」 → 金融機関の信託業務の兼営等に関する法律 -/
theorem fail_415AC0000000027_a2f3b99d : resolve T_318AC0000000043 ⟨[15], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 独立行政法人環境再生保全機構法 11条1項: 「第二条第七項」 → 独立行政法人環境再生保全機構法 -/
theorem fail_415AC0000000043_8271adcd : resolve T_415AC0000000043 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 中間貯蔵・環境安全事業株式会社法 2条2項: 「第一条第二項」 → 中間貯蔵・環境安全事業株式会社法 -/
theorem fail_415AC0000000044_81758d96 : resolve T_415AC0000000044 ⟨[1], some 2, none⟩ = .missingPara := by decide +kernel
/-- 個人情報の保護に関する法律 148条1項: 「第五項」 → 個人情報の保護に関する法律 -/
theorem fail_415AC0000000057_6f023ab8 : resolve T_415AC0000000057 ⟨[148], some 5, none⟩ = .missingPara := by decide +kernel
/-- 個人情報の保護に関する法律 148条1項: 「第六項」 → 個人情報の保護に関する法律 -/
theorem fail_415AC0000000057_910d6f1f : resolve T_415AC0000000057 ⟨[148], some 6, none⟩ = .missingPara := by decide +kernel
/-- 個人情報の保護に関する法律 4条1項: 「第二十三条第二項」 → 個人情報の保護に関する法律 -/
theorem fail_415AC0000000057_e736fa34 : resolve T_415AC0000000057 ⟨[23], some 2, none⟩ = .missingPara := by decide +kernel
/-- 個人情報の保護に関する法律 5条1項: 「第二十三条第五項第三号」 → 個人情報の保護に関する法律 -/
theorem fail_415AC0000000057_0a797afe : resolve T_415AC0000000057 ⟨[23], some 5, some [3]⟩ = .missingPara := by decide +kernel
/-- 独立行政法人日本学生支援機構法 24条1項: 「第二条第七項」 → 独立行政法人日本学生支援機構法 -/
theorem fail_415AC0000000094_b44e805c : resolve T_415AC0000000094 ⟨[2], some 7, none⟩ = .missingPara := by decide +kernel

end JpLaw