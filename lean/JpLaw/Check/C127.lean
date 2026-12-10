import JpLaw.Basic
import JpLaw.Data.D006
import JpLaw.Data.D017
import JpLaw.Data.D021
import JpLaw.Data.D061
import JpLaw.Data.D063
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第二十七条第二項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_7cecf82a : resolve T_427M60000100135 ⟨[27], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第三項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_da22e832 : resolve T_427M60000100135 ⟨[27], some 3, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第二十八条第二項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_3ff01eda : resolve T_427M60000100135 ⟨[28], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第三項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_8a528602 : resolve T_427M60000100135 ⟨[28], some 3, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第二十九条第二項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_69886b67 : resolve T_427M60000100135 ⟨[29], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第三十条第二項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_9ee1a1ff : resolve T_427M60000100135 ⟨[30], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第二十八条第三項第二号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_f390c64b : resolve T_427M60000100135 ⟨[28], some 3, some [2]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 10条1項: 「第三十一条第二項第一号」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_8e35696d : resolve T_427M60000100135 ⟨[31], some 2, some [1]⟩ = .missingArticle := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -条1項: 「第一条第五項」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_f135c850 : resolve T_427M60000100135 ⟨[1], some 5, none⟩ = .missingPara := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -条1項: 「第二条第三項」 → 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 -/
theorem fail_427M60000100135_67ad3beb : resolve T_427M60000100135 ⟨[2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 被用者年金制度の一元化等を図るための厚生年金保険法等の一部を改正する法律の施行に伴う経過措置に関する省令 11条1項: 「前項」に対応する条項が無い -/
theorem noante_427M60000100135_30d6ebd5 : (parasBefore T_427M60000100135 [11] 1).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律等の一部を改正する法律の施行に伴う厚生労働省関係省令の整備等及び経過措置に関する省令 15条1項: 「第十条」 → 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律等の一部を改正する法律の施行に伴う厚生労働省関係省令の整備等及び経過措置に関する省令 -/
theorem fail_427M60000100149_963c97be : resolve T_427M60000100149 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 国立研究開発法人医薬基盤・健康・栄養研究所の業務運営、財務及び会計並びに人事管理に関する命令 9条1項: 「第十五条第三項」 → 国立研究開発法人医薬基盤・健康・栄養研究所の業務運営、財務及び会計並びに人事管理に関する命令 -/
theorem fail_427M60000102004_b5f8cb64 : resolve T_427M60000102004 ⟨[15], some 3, none⟩ = .missingPara := by decide +kernel
/-- 特定農林水産物等の名称の保護に関する法律施行規則 18条3項: 「同条第七号」 → 特定農林水産物等の名称の保護に関する法律 -/
theorem fail_427M60000200058_c2c81325 : resolve T_426AC0000000084 ⟨[16], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 広域的運営推進機関の財務及び会計に関する省令 2条2項: 「第二十八条の四十第一項第八号の二」 → 電気事業法 -/
theorem fail_427M60000400012_1a1137c1 : resolve T_339AC0000000170 ⟨[28,40], some 1, some [8,2]⟩ = .missingItem := by decide +kernel
/-- 広域的運営推進機関の財務及び会計に関する省令 2条2項: 「第二十八条の四十第一項第八号の三」 → 電気事業法 -/
theorem fail_427M60000400012_948b4868 : resolve T_339AC0000000170 ⟨[28,40], some 1, some [8,3]⟩ = .missingItem := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 2条1項: 「第十七条の十八第一項」 → 道路運送法 -/
theorem fail_427M60000800058_92a72609 : resolve T_326AC0000000183 ⟨[17,18], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 2条1項: 「第十七条の十八第一項第一号」 → 道路運送法 -/
theorem fail_427M60000800058_0b82d838 : resolve T_326AC0000000183 ⟨[17,18], some 1, some [1]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 2条1項: 「第十七条の十七第一項」 → 道路運送法 -/
theorem fail_427M60000800058_4a8d6510 : resolve T_326AC0000000183 ⟨[17,17], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 2条1項: 「第十七条の十七第三項第二号」 → 道路運送法 -/
theorem fail_427M60000800058_89a6caf5 : resolve T_326AC0000000183 ⟨[17,17], some 3, some [2]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 2条1項: 「第十七条の十八第一項第二号」 → 道路運送法 -/
theorem fail_427M60000800058_5d1c3b85 : resolve T_326AC0000000183 ⟨[17,18], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 6条1項: 「第十七条の十八第三項」 → 道路運送法 -/
theorem fail_427M60000800058_19c9beb1 : resolve T_326AC0000000183 ⟨[17,18], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 6条1項: 「同条第二項」 → 道路運送法 -/
theorem fail_427M60000800058_787415d0 : resolve T_326AC0000000183 ⟨[17,18], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 8条1項: 「第十七条の三十六第五項第十六号」 → 道路運送法 -/
theorem fail_427M60000800058_d5b899fd : resolve T_326AC0000000183 ⟨[17,36], some 5, some [16]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 11条1項: 「第十七条の三十六第九項」 → 道路運送法 -/
theorem fail_427M60000800058_5609ab7e : resolve T_326AC0000000183 ⟨[17,36], some 9, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 11条1項: 「同条第五項第四号」 → 道路運送法 -/
theorem fail_427M60000800058_c94a130c : resolve T_326AC0000000183 ⟨[17,36], some 5, some [4]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 11条1項: 「第十七条の七第一項」 → 道路運送法 -/
theorem fail_427M60000800058_c395d352 : resolve T_326AC0000000183 ⟨[17,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 12条1項: 「第十七条の三十六第十三項」 → 道路運送法 -/
theorem fail_427M60000800058_2c773dea : resolve T_326AC0000000183 ⟨[17,36], some 13, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 12条1項: 「同条第五項第五号」 → 道路運送法 -/
theorem fail_427M60000800058_67c94da8 : resolve T_326AC0000000183 ⟨[17,36], some 5, some [5]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 12条1項: 「同項第六号」 → 道路運送法 -/
theorem fail_427M60000800058_6f11e068 : resolve T_326AC0000000183 ⟨[17,36], some 5, some [6]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 13条1項: 「第十七条の三十六第二十七項」 → 道路運送法 -/
theorem fail_427M60000800058_580a3186 : resolve T_326AC0000000183 ⟨[17,36], some 27, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 13条1項: 「第十七条の三十六第五項第七号」 → 道路運送法 -/
theorem fail_427M60000800058_489c079a : resolve T_326AC0000000183 ⟨[17,36], some 5, some [7]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 14条1項: 「第十七条の三十六第三十項」 → 道路運送法 -/
theorem fail_427M60000800058_ea28d604 : resolve T_326AC0000000183 ⟨[17,36], some 30, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 14条2項: 「第十七条の五十三」 → 道路運送法 -/
theorem fail_427M60000800058_97725926 : resolve T_326AC0000000183 ⟨[17,53], none, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 15条1項: 「第十七条の四十三」 → 道路運送法 -/
theorem fail_427M60000800058_da47cfe4 : resolve T_326AC0000000183 ⟨[17,43], none, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 16条1項: 「第十七条の四十四」 → 道路運送法 -/
theorem fail_427M60000800058_58b116b4 : resolve T_326AC0000000183 ⟨[17,44], none, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 17条1項: 「第十七条の五十第二項第六号」 → 道路運送法 -/
theorem fail_427M60000800058_24e82d9a : resolve T_326AC0000000183 ⟨[17,50], some 2, some [6]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 17条1項: 「第十七条の三十六第五項第十五号」 → 道路運送法 -/
theorem fail_427M60000800058_7d89b632 : resolve T_326AC0000000183 ⟨[17,36], some 5, some [15]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 18条1項: 「第十七条の五十一第一項」 → 道路運送法 -/
theorem fail_427M60000800058_4e5f5e7d : resolve T_326AC0000000183 ⟨[17,51], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 18条1項: 「第十七条の五十第一項」 → 道路運送法 -/
theorem fail_427M60000800058_ab817713 : resolve T_326AC0000000183 ⟨[17,50], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 18条1項: 「第十七条の五十第二項」 → 道路運送法 -/
theorem fail_427M60000800058_4e604969 : resolve T_326AC0000000183 ⟨[17,50], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 19条1項: 「第十七条の五十一第六項」 → 道路運送法 -/
theorem fail_427M60000800058_36f59bb3 : resolve T_326AC0000000183 ⟨[17,51], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 19条1項: 「同条第八項」 → 道路運送法 -/
theorem fail_427M60000800058_b2406cc0 : resolve T_326AC0000000183 ⟨[17,51], some 8, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 20条1項: 「第十七条の五十一第四項」 → 道路運送法 -/
theorem fail_427M60000800058_47e07b61 : resolve T_326AC0000000183 ⟨[17,51], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 27条1項: 「第十七条の五十四第二項第七号」 → 道路運送法 -/
theorem fail_427M60000800058_39f909b0 : resolve T_326AC0000000183 ⟨[17,54], some 2, some [7]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 27条1項: 「第十七条の三十六第五項第十七号」 → 道路運送法 -/
theorem fail_427M60000800058_20e84f3c : resolve T_326AC0000000183 ⟨[17,36], some 5, some [17]⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 28条1項: 「第十七条の五十五第一項」 → 道路運送法 -/
theorem fail_427M60000800058_6e51751a : resolve T_326AC0000000183 ⟨[17,55], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 28条1項: 「第十七条の五十四第一項」 → 道路運送法 -/
theorem fail_427M60000800058_0244f2d9 : resolve T_326AC0000000183 ⟨[17,54], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 28条1項: 「第十七条の五十四第二項」 → 道路運送法 -/
theorem fail_427M60000800058_0900e1d8 : resolve T_326AC0000000183 ⟨[17,54], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 29条1項: 「第十七条の五十五第六項」 → 道路運送法 -/
theorem fail_427M60000800058_d4e504d6 : resolve T_326AC0000000183 ⟨[17,55], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 30条1項: 「第十七条の五十一」 → 道路運送法 -/
theorem fail_427M60000800058_3fc20b81 : resolve T_326AC0000000183 ⟨[17,51], none, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 30条1項: 「第十七条の五十五」 → 道路運送法 -/
theorem fail_427M60000800058_1afa26ff : resolve T_326AC0000000183 ⟨[17,55], none, none⟩ = .missingArticle := by decide +kernel
/-- 国土交通省関係地域再生法施行規則 30条2項: 「第十七条の五十九」 → 道路運送法 -/
theorem fail_427M60000800058_47eeb285 : resolve T_326AC0000000183 ⟨[17,59], none, none⟩ = .missingArticle := by decide +kernel
/-- 一般廃棄物収集運搬業、産業廃棄物収集運搬業及び特別管理産業廃棄物収集運搬業の許可を要しない者並びに産業廃棄物管理票の交付を要しない場合に関する廃棄物の処理及び清掃に関する法律施行規則の特例を定める省令 5条1項: 「第十四条第二項第五号」 → 廃棄物の処理及び清掃に関する法律 -/
theorem fail_427M60001000004_68316434 : resolve T_345AC0000000137 ⟨[14], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 公正取引委員会の意見聴取に関する規則 13条1項: 「第百三条の三」 → 公正取引委員会の意見聴取に関する規則 -/
theorem fail_427M60200000001_97d542c7 : resolve T_427M60200000001 ⟨[103,3], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw