import JpLaw.Basic
import JpLaw.Data.D001
import JpLaw.Data.D005
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D015
import JpLaw.Data.D016
import JpLaw.Data.D019
import JpLaw.Data.D023
import JpLaw.Data.D029
import JpLaw.Data.D031
import JpLaw.Data.D047
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 東京湾横断道路の建設に関する特別措置法 2条1項: 「第五十七条第一項」 → 日本道路公団等民営化関係法施行法 -/
theorem fail_361AC0000000045_31c62db0 : resolve T_416AC0000000102 ⟨[57], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和六十一年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第七十条ノ三第一項」 → 健康保険法 -/
theorem fail_361AC0000000061_92babfbf : resolve T_211AC0000000070 ⟨[70,3], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 昭和六十一年度の財政運営に必要な財源の確保を図るための特別措置に関する法律 4条1項: 「第二項」 → 健康保険法 -/
theorem fail_361AC0000000061_0b7480d6 : resolve T_211AC0000000070 ⟨[70,3], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法 27条6項: 「附則第六条」 → 会社法 -/
theorem fail_361AC0000000093_2589ce52 : resolve S_417AC0000000086 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法 27条6項: 「第七百条の六第三号」 → 地方税法 -/
theorem fail_361AC0000000093_1e38199d : resolve T_325AC0000000226 ⟨[700,6], none, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法 27条6項: 「第七百条の四第一項第三号」 → 地方税法 -/
theorem fail_361AC0000000093_4357f7f9 : resolve T_325AC0000000226 ⟨[700,4], some 1, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法 27条11項: 「附則第十条」 → 会社法 -/
theorem fail_361AC0000000093_9a1fe533 : resolve S_417AC0000000086 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 日本国有鉄道改革法等施行法 27条13項: 「第六十八条の二第四項第四号」 → 租税特別措置法 -/
theorem fail_361AC0000000093_54b1e4e4 : resolve T_332AC0000000026 ⟨[68,2], some 4, some [4]⟩ = .missingPara := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 12条1項: 「附則第七条」 → 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 -/
theorem fail_361CO0000000054_6f5d3c56 : resolve S_403AC0000000071 ⟨[7], none, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 12条1項: 「附則第十条」 → 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 -/
theorem fail_361CO0000000054_e935a531 : resolve S_403AC0000000071 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 12条1項: 「附則第六条」 → 日本国との平和条約に基づき日本の国籍を離脱した者等の出入国管理に関する特例法 -/
theorem fail_361CO0000000054_93fdddbc : resolve S_403AC0000000071 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 93条2項: 「第三十四条第四項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_e8b33da2 : resolve T_361CO0000000054 ⟨[34], some 4, none⟩ = .missingPara := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 93条2項: 「附則第五条第二項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_053a310d : resolve S_361CO0000000054 ⟨[5], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 93条2項: 「附則第三十五条第二号」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_3db3d51e : resolve S_361CO0000000054 ⟨[35], none, some [2]⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 116条2項: 「附則第十条第二項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_7aa351da : resolve S_361CO0000000054 ⟨[10], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 116_2条1項: 「附則第十九条第一項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_6981f009 : resolve S_361CO0000000054 ⟨[19], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 116_2条1項: 「附則第十九条第二項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_1a79d1e5 : resolve S_361CO0000000054 ⟨[19], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 116_2条1項: 「附則第三十二条第二項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_b515e263 : resolve S_361CO0000000054 ⟨[32], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 116_2条1項: 「附則第八条第五項」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000054_8a832029 : resolve S_361CO0000000054 ⟨[8], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 7条1項: 「同条第四号」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000056_15426f6b : resolve T_337CO0000000352 ⟨[25,6], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 国家公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 9条1項: 「第二号の二」 → 国民年金法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000056_ae85fe44 : resolve T_361CO0000000054 ⟨[9], none, some [2,2]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 6条1項: 「同条第三項」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000058_8c2403d7 : resolve T_337CO0000000352 ⟨[23], some 3, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 7条1項: 「第十一条の七の四」 → 国家公務員共済組合法施行令 -/
theorem fail_361CO0000000058_b062f9a3 : resolve T_333CO0000000207 ⟨[11,7,4], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 7条1項: 「同条第五号」 → 国家公務員共済組合法施行令 -/
theorem fail_361CO0000000058_321c1b0b : resolve T_333CO0000000207 ⟨[11,7,4], none, some [5]⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 7条1項: 「同条第五号」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000058_db6b13bc : resolve T_337CO0000000352 ⟨[25,6], none, some [5]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 17_4条1項: 「第九十九条の四の二」 → 地方公務員等共済組合法 -/
theorem fail_361CO0000000058_3d6a254c : resolve T_337AC0000000152 ⟨[99,4,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 17_4条1項: 「第九十一条の二」 → 国家公務員共済組合法 -/
theorem fail_361CO0000000058_e6527471 : resolve T_333AC0000000128 ⟨[91,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 17_5条1項: 「第二十六条の二第一項」 → 国家公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000058_0f523bb3 : resolve T_361CO0000000056 ⟨[26,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 17_5条1項: 「第二項」 → 国家公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000058_be492777 : resolve T_361CO0000000056 ⟨[26,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 17_6条1項: 「第九十九条の六」 → 地方公務員等共済組合法 -/
theorem fail_361CO0000000058_9d29410f : resolve T_337AC0000000152 ⟨[99,6], none, none⟩ = .missingArticle := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_2条1項: 「第九十九条第一項第一号」 → 地方公務員等共済組合法 -/
theorem fail_361CO0000000058_c6915cca : resolve T_337AC0000000152 ⟨[99], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_2条1項: 「第三号」 → 地方公務員等共済組合法 -/
theorem fail_361CO0000000058_f2afb95d : resolve T_337AC0000000152 ⟨[99], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_4条1項: 「第八十一条第七項」 → 地方公務員等共済組合法 -/
theorem fail_361CO0000000058_9c654e64 : resolve T_337AC0000000152 ⟨[81], some 7, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_4条1項: 「第八項」 → 地方公務員等共済組合法 -/
theorem fail_361CO0000000058_a3220677 : resolve T_337AC0000000152 ⟨[81], some 8, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_4条1項: 「第七項」 → 国家公務員共済組合法 -/
theorem fail_361CO0000000058_fe205e75 : resolve T_333AC0000000128 ⟨[79], some 7, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_7条1項: 「第四項」 → 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000058_141878c0 : resolve T_361CO0000000058 ⟨[31,7], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 31_8条1項: 「第四項」 → 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 -/
theorem fail_361CO0000000058_d48ff7dc : resolve T_361CO0000000058 ⟨[31,8], some 4, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 68条2項: 「第二十五条の五第二項」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000058_d502d3bd : resolve T_337CO0000000352 ⟨[25,5], some 2, none⟩ = .missingPara := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 70条1項: 「第二十五条第一項第一号」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000058_5a927ece : resolve T_337CO0000000352 ⟨[25], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 70条2項: 「第二十五条第一項第二号」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000058_4ef44130 : resolve T_337CO0000000352 ⟨[25], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 地方公務員等共済組合法等の一部を改正する法律の施行に伴う経過措置に関する政令 78_8条1項: 「第二十六条の二十四」 → 地方公務員等共済組合法施行令 -/
theorem fail_361CO0000000058_3af87dfd : resolve T_337CO0000000352 ⟨[26,24], none, none⟩ = .missingArticle := by decide +kernel
/-- 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律施行令 2条1項: 「同条第二十九項」 → 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律施行令 -/
theorem fail_361CO0000000095_e2e94a92 : resolve T_361CO0000000095 ⟨[4], some 29, none⟩ = .missingPara := by decide +kernel
/-- 昭和六十一年度における旧令による共済組合等からの年金受給者のための特別措置法等の規定による年金の額の改定に関する政令 1条7項: 「第十五条第三項」 → 沖縄の復帰に伴う農林水産省関係法令の適用の特別措置等に関する政令 -/
theorem fail_361CO0000000247_8ee84247 : resolve T_347CO0000000158 ⟨[15], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 航空機工業振興法施行規則 5条1項: 「第八条第一号」 → 航空機工業振興法 -/
theorem fail_361M50000400027_53c49709 : resolve T_333AC0000000150 ⟨[8], none, some [1]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 5条1項: 「第三十七号」 → 液化石油ガス保安規則 -/
theorem fail_361M50000400088_4d92df9a : resolve T_341M50000400052 ⟨[6], some 1, some [37]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 49_9条1項: 「第六条第一項第十一号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_94b6aa7f : resolve T_361M50000400088 ⟨[6], some 1, some [11]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 49_9条1項: 「第十三号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_837cec2c : resolve T_361M50000400088 ⟨[6], some 1, some [13]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 56条3項: 「第五十七号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_4b3ad89c : resolve T_361M50000400088 ⟨[5], some 1, some [57]⟩ = .deletedItem := by decide +kernel
/-- コンビナート等保安規則 1条1項: 「第十八条第二項第九号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_9ff62455 : resolve T_361M50000400088 ⟨[18], some 2, some [9]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 1条1項: 「第三十条第八号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_63867e08 : resolve T_361M50000400088 ⟨[30], none, some [8]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 2条1項: 「第八条第八号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_710ab62d : resolve T_361M50000400088 ⟨[8], none, some [8]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 2条1項: 「第十号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_7388c215 : resolve T_361M50000400088 ⟨[8], none, some [10]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 2条1項: 「第十二号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_f521091e : resolve T_361M50000400088 ⟨[8], none, some [12]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 2条1項: 「第十三号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_2f627d90 : resolve T_361M50000400088 ⟨[8], none, some [13]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 2条1項: 「第十二条第五号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_99b5caaf : resolve T_361M50000400088 ⟨[12], none, some [5]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 3条1項: 「第十二条第四号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_00df5e69 : resolve T_361M50000400088 ⟨[12], none, some [4]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 3条1項: 「第七号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_cd74eee9 : resolve T_361M50000400088 ⟨[12], none, some [7]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 3条1項: 「第二十五号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_a086eb2a : resolve T_361M50000400088 ⟨[12], none, some [25]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 3条1項: 「第二十九号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_7254beaa : resolve T_361M50000400088 ⟨[12], none, some [29]⟩ = .missingItem := by decide +kernel
/-- コンビナート等保安規則 3条1項: 「第九条第一項第二十六号」 → コンビナート等保安規則 -/
theorem fail_361M50000400088_7889868d : resolve T_361M50000400088 ⟨[9], some 1, some [26]⟩ = .missingItem := by decide +kernel
/-- 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律施行規則 45条2項: 「同条第十四項」 → じん肺法 -/
theorem fail_361M50002000020_73ed4a74 : resolve T_335AC0000000030 ⟨[2], some 14, none⟩ = .missingPara := by decide +kernel
/-- 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律施行規則 45条3項: 「第八条第二項」 → 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律施行令 -/
theorem fail_361M50002000020_32549269 : resolve T_361CO0000000095 ⟨[8], some 2, none⟩ = .missingPara := by decide +kernel

end JpLaw