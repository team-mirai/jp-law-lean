import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D005
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D021
import JpLaw.Data.D022
import JpLaw.Data.D048
import JpLaw.Data.D061
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 預金保険法 2条2項: 「第百九十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_346AC0000000034_0d1012a6 : resolve T_417AC0000000087 ⟨[199], none, none⟩ = .missingArticle := by decide +kernel
/-- 預金保険法 108_3条4項: 「第八項」 → 預金保険法 -/
theorem fail_346AC0000000034_c1caafd6 : resolve T_346AC0000000034 ⟨[108,2], some 8, none⟩ = .missingPara := by decide +kernel
/-- 預金保険法 126_26条4項: 「第八項」 → 預金保険法 -/
theorem fail_346AC0000000034_ae1efba1 : resolve T_346AC0000000034 ⟨[126,25], some 8, none⟩ = .missingPara := by decide +kernel
/-- 民事訴訟費用等に関する法律及び刑事訴訟費用等に関する法律施行法 3条5項: 「第七条」 → 民事訴訟費用等に関する法律及び刑事訴訟費用等に関する法律施行法 -/
theorem fail_346AC0000000042_9af28a3e : resolve T_346AC0000000042 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 27条2項: 「第三百七十九条第三項」 → 刑事訴訟法 -/
theorem fail_346AC0000000129_87c79dae : resolve T_323AC0000000131 ⟨[379], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 27条2項: 「第三百九十五条第二項」 → 刑事訴訟法 -/
theorem fail_346AC0000000129_6f0a0ca9 : resolve T_323AC0000000131 ⟨[395], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 27条2項: 「第三百九十六条第二項」 → 刑事訴訟法 -/
theorem fail_346AC0000000129_8dc83bad : resolve T_323AC0000000131 ⟨[396], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 27条2項: 「第四百十三条第二項」 → 刑事訴訟法 -/
theorem fail_346AC0000000129_e902e993 : resolve T_323AC0000000131 ⟨[413], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 27条2項: 「第三百七十条第三項」 → 刑事訴訟法 -/
theorem fail_346AC0000000129_82cd97aa : resolve T_323AC0000000131 ⟨[370], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 44条1項: 「第二条第二項第二号」 → 行政執行法人の労働関係に関する法律 -/
theorem fail_346AC0000000129_b61136a3 : resolve T_323AC0000000257 ⟨[2], some 2, some [2]⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 59条1項: 「同条第二項」 → 道路交通法 -/
theorem fail_346AC0000000129_b7f06eb7 : resolve T_335AC0000000105 ⟨[115], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 59条1項: 「同条第三項」 → 道路交通法 -/
theorem fail_346AC0000000129_2630e48e : resolve T_335AC0000000105 ⟨[115], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 60条1項: 「第二条第二項」 → 行政不服審査法 -/
theorem fail_346AC0000000129_05bfdb33 : resolve T_426AC0000000068 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 60条2項: 「第十四条第三項」 → 行政不服審査法 -/
theorem fail_346AC0000000129_81bfd05f : resolve T_426AC0000000068 ⟨[14], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 65条1項: 「附則第五条」 → 弁護士法 -/
theorem fail_346AC0000000129_aad091c2 : resolve S_324AC1000000205 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 74条2項: 「第二条の四」 → 租税特別措置法 -/
theorem fail_346AC0000000129_99d0cc45 : resolve T_332AC0000000026 ⟨[2,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 99条4項: 「第三項」 → 著作権法 -/
theorem fail_346AC0000000129_911e88b3 : resolve T_345AC0000000048 ⟨[13], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 100条6項: 「第六条の三」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_346AC0000000129_356d2092 : resolve T_346AC0000000129 ⟨[6,3], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 100条6項: 「第六条の四」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_346AC0000000129_aa5457f9 : resolve T_346AC0000000129 ⟨[6,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 119条5項: 「第九十九条第二項」 → 特許法 -/
theorem fail_346AC0000000129_e99460e9 : resolve T_334AC0000000121 ⟨[99], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 127条1項: 「第十六条の二」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_346AC0000000129_129ab85f : resolve T_346AC0000000129 ⟨[16,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 127条1項: 「第十九条の二」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_346AC0000000129_486590d4 : resolve T_346AC0000000129 ⟨[19,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 127条1項: 「第八十二条の二」 → 沖縄の復帰に伴う特別措置に関する法律 -/
theorem fail_346AC0000000129_537e9c60 : resolve T_346AC0000000129 ⟨[82,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 129条2項: 「第五十三条第四項」 → 海難審判法 -/
theorem fail_346AC0000000129_436c49ff : resolve T_322AC0000000135 ⟨[53], some 4, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 129条7項: 「第五十六条第三項」 → 海難審判法 -/
theorem fail_346AC0000000129_7889b506 : resolve T_322AC0000000135 ⟨[56], some 3, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 129条9項: 「第五十三条第二項」 → 海難審判法 -/
theorem fail_346AC0000000129_993927d6 : resolve T_322AC0000000135 ⟨[53], some 2, none⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 133条1項: 「第十一号」 → 電波法 -/
theorem fail_346AC0000000129_c729fbc1 : resolve T_325AC0000000131 ⟨[14], some 2, some [11]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 133条1項: 「第六号」 → 電波法 -/
theorem fail_346AC0000000129_30b85a19 : resolve T_325AC0000000131 ⟨[14], some 2, some [6]⟩ = .missingItem := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 133条1項: 「同条第三項第二号」 → 電波法 -/
theorem fail_346AC0000000129_acd570cd : resolve T_325AC0000000131 ⟨[14], some 3, some [2]⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 133条1項: 「第三号」 → 電波法 -/
theorem fail_346AC0000000129_dbcd582d : resolve T_325AC0000000131 ⟨[14], some 3, some [3]⟩ = .missingPara := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 137条1項: 「第八条」 → 労働基準法 -/
theorem fail_346AC0000000129_bee57ce7 : resolve T_322AC0000000049 ⟨[8], none, none⟩ = .deletedArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 147条1項: 「第九条」 → 土地区画整理法施行法 -/
theorem fail_346AC0000000129_c1822e20 : resolve T_329AC0000000120 ⟨[9], none, none⟩ = .missingArticle := by decide +kernel
/-- 沖縄の復帰に伴う特別措置に関する法律 155条3項: 「第四百九十条第一項」 → 地方税法 -/
theorem fail_346AC0000000129_01834596 : resolve T_325AC0000000226 ⟨[490], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 預金保険法施行令 2_13条1項: 「第二条の十五」 → 預金保険法施行令 -/
theorem fail_346CO0000000111_50527868 : resolve T_346CO0000000111 ⟨[2,15], none, none⟩ = .missingArticle := by decide +kernel
/-- 預金保険法施行令 2_15条1項: 「第二条の十三第一項第二号」 → 預金保険法施行令 -/
theorem fail_346CO0000000111_0c362aac : resolve T_346CO0000000111 ⟨[2,13], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 預金保険法施行令 2_15条1項: 「同項第一号」 → 預金保険法施行令 -/
theorem fail_346CO0000000111_0393e93a : resolve T_346CO0000000111 ⟨[2,13], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 預金保険法施行令 7条1項: 「第三十七条第二項」 → 預金保険法施行令 -/
theorem fail_346CO0000000111_a65ff004 : resolve T_346CO0000000111 ⟨[37], some 2, none⟩ = .missingPara := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行令 2_4条1項: 「第十五号」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_346CO0000000300_d194aca9 : resolve T_345AC0000000137 ⟨[2], some 4, some [15]⟩ = .missingItem := by decide +kernel
/-- 廃棄物の処理及び清掃に関する法律施行令 2条4項: 「第二項第三号」 → 廃棄物の処理及び清掃に関する法律施行令 -/
theorem fail_346CO0000000300_c5adf5dd : resolve T_346CO0000000300 ⟨[6], some 2, some [3]⟩ = .missingItem := by decide +kernel
/-- 勤労者財産形成促進法施行令 2条3項: 「第二百条第一項」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_346CO0000000332_d3d53302 : resolve T_417AC0000000087 ⟨[200], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 勤労者財産形成促進法施行令 2条3項: 「第百九十九条」 → 会社法の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_346CO0000000332_0d1012a6 : resolve T_417AC0000000087 ⟨[199], none, none⟩ = .missingArticle := by decide +kernel
/-- 昭和四十五年国富調査のための個人企業資産調査規則 1条1項: 「第八十五号」 → 昭和四十五年国富調査のための個人企業資産調査規則 -/
theorem fail_346M50000002028_23ed6c84 : resolve T_346M50000002028 ⟨[1], some 1, some [85]⟩ = .missingItem := by decide +kernel
/-- 昭和四十五年国富調査のための法人資産調査規則 1条1項: 「第八十一号」 → 昭和四十五年国富調査のための法人資産調査規則 -/
theorem fail_346M50000002036_332ae319 : resolve T_346M50000002036 ⟨[1], some 1, some [81]⟩ = .missingItem := by decide +kernel

end JpLaw