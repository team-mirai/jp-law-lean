import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D008
import JpLaw.Data.D010
import JpLaw.Data.D013
import JpLaw.Data.D014
import JpLaw.Data.D027
import JpLaw.Data.D036
import JpLaw.Data.D037
import JpLaw.Data.D043
import JpLaw.Data.D050
import JpLaw.Data.D057
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 放送法等の一部を改正する法律の一部の施行に伴う経過措置を定める政令 -条1項: 「第三条の四第七項」 → 放送法 -/
theorem fail_423CO0000000030_efb127fb : resolve T_325AC0000000132 ⟨[3,4], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 放送法等の一部を改正する法律の一部の施行に伴う経過措置を定める政令 -条1項: 「同条第五項」 → 放送法 -/
theorem fail_423CO0000000030_6c537d56 : resolve T_325AC0000000132 ⟨[3,4], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 放送法等の一部を改正する法律の一部の施行に伴う経過措置を定める政令 -条1項: 「第六項」 → 放送法 -/
theorem fail_423CO0000000030_d09a21a8 : resolve T_325AC0000000132 ⟨[3,4], some 6, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 2条1項: 「第二十五条の十二の二第二十二項」 → 租税特別措置法施行令 -/
theorem fail_423CO0000000112_57ba3484 : resolve T_332CO0000000043 ⟨[25,12,2], some 22, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 10条7項: 「同条第十五項」 → 租税特別措置法施行令 -/
theorem fail_423CO0000000112_2db9622f : resolve T_332CO0000000043 ⟨[2,36], some 15, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 10条8項: 「第五条の四第九項」 → 租税特別措置法施行令 -/
theorem fail_423CO0000000112_5f831f4c : resolve T_332CO0000000043 ⟨[5,4], some 9, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 10条8項: 「第五条の六の二第六項」 → 租税特別措置法施行令 -/
theorem fail_423CO0000000112_0b0b1f60 : resolve T_332CO0000000043 ⟨[5,6,2], some 6, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 15条3項: 「第二十六条の四第二十三項」 → 租税特別措置法施行令 -/
theorem fail_423CO0000000112_772aea43 : resolve T_332CO0000000043 ⟨[26,4], some 23, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行令 15条4項: 「第二十六条の四第二十四項」 → 租税特別措置法施行令 -/
theorem fail_423CO0000000112_a31a35d4 : resolve T_332CO0000000043 ⟨[26,4], some 24, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条1項: 「第百二十九条第一項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_150e800b : resolve T_329AC0000000115 ⟨[129], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第百十七条第三項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_8fd188e2 : resolve T_329AC0000000115 ⟨[117], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第百三十九条第一項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_354451b8 : resolve T_329AC0000000115 ⟨[139], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第二項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_2c13aaa5 : resolve T_329AC0000000115 ⟨[139], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第百三十八条第一項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_29c94efc : resolve T_329AC0000000115 ⟨[138], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第百二十九条第二項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_500aef31 : resolve T_329AC0000000115 ⟨[129], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第八十一条の三第一項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_5e00aac6 : resolve T_329AC0000000115 ⟨[81,3], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条2項: 「第百三十八条第四項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_ad15cff6 : resolve T_329AC0000000115 ⟨[138], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条3項: 「第百四十条第一項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_639ba074 : resolve T_329AC0000000115 ⟨[140], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための特別の財政援助及び助成に関する法律の厚生労働省関係規定の施行等に関する政令 10条3項: 「第四項」 → 厚生年金保険法 -/
theorem fail_423CO0000000131_aeb2d6c1 : resolve T_329AC0000000115 ⟨[140], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災に対処するための農林水産省関係政令の特例に関する政令 -条1項: 「第十一条」 → 東日本大震災に対処するための農林水産省関係政令の特例に関する政令 -/
theorem fail_423CO0000000136_7f2a4b95 : resolve T_423CO0000000136 ⟨[11], none, none⟩ = .missingArticle := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての母子及び父子並びに寡婦福祉法施行令の臨時特例に関する政令 -条1項: 「前項」に対応する条項が無い -/
theorem noante_423CO0000000161_9d694c66 : (parasBefore T_423CO0000000161 [0] 1).any (fun n => decide (n < 1)) = true := by decide +kernel
/-- 独立行政法人雇用・能力開発機構法の廃止に伴う関係政令の整備及び経過措置に関する政令 24条2項: 「第三十三条」 → 独立行政法人通則法 -/
theorem fail_423CO0000000166_5b0354d8 : resolve T_411AC0000000103 ⟨[33], none, none⟩ = .deletedArticle := by decide +kernel
/-- 独立行政法人雇用・能力開発機構法の廃止に伴う関係政令の整備及び経過措置に関する政令 25条1項: 「第一条」 → 独立行政法人雇用・能力開発機構法の廃止に伴う関係政令の整備及び経過措置に関する政令 -/
theorem fail_423CO0000000166_24582756 : resolve T_423CO0000000166 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災による有価証券報告書等の提出の義務の不履行についての免責に係る期限に関する政令 -条1項: 「第二十四条の四の七第一項」 → 金融商品取引法 -/
theorem fail_423CO0000000174_1edcfe2c : resolve T_323AC0000000025 ⟨[24,4,7], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災による有価証券報告書等の提出の義務の不履行についての免責に係る期限に関する政令 -条1項: 「同条第三項」 → 金融商品取引法 -/
theorem fail_423CO0000000174_f22bc750 : resolve T_323AC0000000025 ⟨[24,4,7], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての児童福祉法施行令等の臨時特例に関する政令 2条1項: 「同条第五項第一号」 → 介護保険法施行令 -/
theorem fail_423CO0000000209_a153aa4b : resolve T_410CO0000000412 ⟨[22,2], some 5, some [1]⟩ = .missingItem := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての児童福祉法施行令等の臨時特例に関する政令 2条2項: 「第七項」 → 介護保険法施行令 -/
theorem fail_423CO0000000209_5c13f422 : resolve T_410CO0000000412 ⟨[29,2], some 7, none⟩ = .missingPara := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての児童福祉法施行令等の臨時特例に関する政令 2条2項: 「同条第五項第一号」 → 介護保険法施行令 -/
theorem fail_423CO0000000209_87d9170f : resolve T_410CO0000000412 ⟨[29,2], some 5, some [1]⟩ = .missingItem := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての健康保険法施行令等の臨時特例に関する政令 1条8項: 「第七条第三項第一号」 → 高齢者の医療の確保に関する法律 -/
theorem fail_423CO0000000244_172ef2c4 : resolve T_357AC0000000080 ⟨[7], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての健康保険法施行令等の臨時特例に関する政令 1条8項: 「第五号」 → 高齢者の医療の確保に関する法律 -/
theorem fail_423CO0000000244_f48cdcc7 : resolve T_357AC0000000080 ⟨[7], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての健康保険法施行令等の臨時特例に関する政令 4条1項: 「第三項」 → 防衛省の職員の給与等に関する法律施行令 -/
theorem fail_423CO0000000244_bd5283ce : resolve T_327CO0000000368 ⟨[17,6,2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての健康保険法施行令等の臨時特例に関する政令 4条1項: 「第十七条の六の二第一項第三号」 → 防衛省の職員の給与等に関する法律施行令 -/
theorem fail_423CO0000000244_0271be57 : resolve T_327CO0000000368 ⟨[17,6,2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 平成二十二年四月以降において発生が確認された口蹄疫に起因して生じた事態に対処するための手当金等についての健康保険法施行令等の臨時特例に関する政令 9条2項: 「第二十二条の二第十項」 → 介護保険法施行令 -/
theorem fail_423CO0000000244_0eec3568 : resolve T_410CO0000000412 ⟨[22,2], some 10, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被害者の特許法第十七条の三の規定による願書に添付した要約書の補正等についての権利利益に係る満了日の延長に関する政令 -条1項: 「第百八十四条の十二第三項」 → 特許法 -/
theorem fail_423CO0000000265_52fac054 : resolve T_334AC0000000121 ⟨[184,12], some 3, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被害者の特許法第十七条の三の規定による願書に添付した要約書の補正等についての権利利益に係る満了日の延長に関する政令 -条1項: 「第四十三条の二第三項」 → 特許法 -/
theorem fail_423CO0000000265_0a945924 : resolve T_334AC0000000121 ⟨[43,2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 東日本大震災の被害者の特許法第十七条の三の規定による願書に添付した要約書の補正等についての権利利益に係る満了日の延長に関する政令 -条1項: 「第六十七条の二の二第一項」 → 特許法 -/
theorem fail_423CO0000000265_d1b04208 : resolve T_334AC0000000121 ⟨[67,2,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災の被害者の薬事法第八十三条第一項の規定により読み替えて適用される同法第二十四条第一項の許可等についての権利利益に係る満了日の延長に関する政令 -条1項: 「第二十五条の二第一項」 → 厚生年金保険制度及び農林漁業団体職員共済組合制度の統合を図るための農林漁業団体職員共済組合法等を廃止する等の法律の施行に伴う存続組合が支給する特例一時金等に関する政令 -/
theorem fail_423CO0000000275_67ad2001 : resolve T_414CO0000000045 ⟨[25,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 地域の自主性及び自立性を高めるための改革の推進を図るための関係法律の整備に関する法律の一部の施行に伴う厚生労働省関係政令等の整備及び経過措置に関する政令 5条1項: 「第一条」 → 地域の自主性及び自立性を高めるための改革の推進を図るための関係法律の整備に関する法律の一部の施行に伴う厚生労働省関係政令等の整備及び経過措置に関する政令 -/
theorem fail_423CO0000000289_6f7813ed : resolve T_423CO0000000289 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel
/-- 運輸事業の振興の助成に関する法律第三条第一項の事業を定める政令 -条1項: 「第三十八条」 → 一般社団法人及び一般財団法人に関する法律及び公益社団法人及び公益財団法人の認定等に関する法律の施行に伴う関係法律の整備等に関する法律 -/
theorem fail_423CO0000000300_fd27d3ac : resolve T_418AC0000000050 ⟨[38], none, none⟩ = .missingArticle := by decide +kernel
/-- 東日本大震災復興特別区域法施行令 5条1項: 「第三十七条第一項」 → 東日本大震災復興特別区域法 -/
theorem fail_423CO0000000409_9f4ab6ec : resolve T_423AC0000000122 ⟨[37], some 1, none⟩ = .deletedArticle := by decide +kernel

end JpLaw