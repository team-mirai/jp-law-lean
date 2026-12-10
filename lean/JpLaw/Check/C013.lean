import JpLaw.Basic
import JpLaw.Data.D004
import JpLaw.Data.D006
import JpLaw.Data.D034
import JpLaw.Data.D037
import JpLaw.Data.D048
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 社会福祉法 -条6項: 「第十八条第一号」 → 社会福祉法 -/
theorem fail_326AC0000000045_d4d6bf84 : resolve T_326AC0000000045 ⟨[18], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 社会福祉法 -条6項: 「第二号」 → 社会福祉法 -/
theorem fail_326AC0000000045_ccdf35f6 : resolve T_326AC0000000045 ⟨[18], none, some [2]⟩ = .missingItem := by decide +kernel
/-- 社会福祉法 -条9項: 「第十三条第七項」 → 社会福祉法 -/
theorem fail_326AC0000000045_aab87185 : resolve T_326AC0000000045 ⟨[13], some 7, none⟩ = .missingPara := by decide +kernel
/-- 財政融資資金法 -条10項: 「第二条第二項」 → 財政融資資金法 -/
theorem fail_326AC0000000100_1503b05b : resolve T_326AC0000000100 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 宗教法人法 36条1項: 「第二項」 → 宗教法人法 -/
theorem fail_326AC0000000126_f4936c8e : resolve T_326AC0000000126 ⟨[36], some 2, none⟩ = .missingPara := by decide +kernel
/-- 宗教法人法 36条1項: 「第三項」 → 宗教法人法 -/
theorem fail_326AC0000000126_8e49bd5f : resolve T_326AC0000000126 ⟨[36], some 3, none⟩ = .missingPara := by decide +kernel
/-- 宗教法人法 36条1項: 「第四項」 → 宗教法人法 -/
theorem fail_326AC0000000126_da03be04 : resolve T_326AC0000000126 ⟨[36], some 4, none⟩ = .missingPara := by decide +kernel
/-- 道路運送法 79_7条1項: 「第三項」 → 道路運送法 -/
theorem fail_326AC0000000183_29d66a9b : resolve T_326AC0000000183 ⟨[79,2], some 3, none⟩ = .missingPara := by decide +kernel
/-- 道路運送法施行法 -条1項: 「第八条」 → 道路運送法施行法 -/
theorem fail_326AC0000000184_e540e87d : resolve T_326AC0000000184 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 道路運送法施行法 -条1項: 「第九条」 → 道路運送法施行法 -/
theorem fail_326AC0000000184_de812354 : resolve T_326AC0000000184 ⟨[9], none, none⟩ = .missingArticle := by decide +kernel
/-- 道路運送法施行法 -条1項: 「第十条」 → 道路運送法施行法 -/
theorem fail_326AC0000000184_a36c0979 : resolve T_326AC0000000184 ⟨[10], none, none⟩ = .missingArticle := by decide +kernel
/-- 高圧ガス保安法 3条2項: 「第四十条」 → 高圧ガス保安法 -/
theorem fail_326AC0000000204_6b2414b4 : resolve T_326AC0000000204 ⟨[40], none, none⟩ = .deletedArticle := by decide +kernel
/-- 高圧ガス保安法 7条1項: 「第三十九条の四第一項第三号」 → 高圧ガス保安法 -/
theorem fail_326AC0000000204_d715f460 : resolve T_326AC0000000204 ⟨[39,4], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 旅券法 25条1項: 「第一項第一号」 → 旅券法 -/
theorem fail_326AC0000000267_9b58ec20 : resolve T_326AC0000000267 ⟨[25], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 裁判所職員臨時措置法 -条1項: 「第四十条」 → 国家公務員倫理法 -/
theorem fail_326AC0000000299_ef298d5f : resolve T_411AC1000000129 ⟨[40], none, none⟩ = .deletedArticle := by decide +kernel
/-- 港湾運送事業法 6条2項: 「第三十二条の三第七項」 → 港湾運送事業法 -/
theorem fail_326AC0100000161_e8d72ab7 : resolve T_326AC0100000161 ⟨[32,3], some 7, none⟩ = .missingArticle := by decide +kernel
/-- 港湾運送事業法 6条2項: 「第三十二条の十一第一項」 → 港湾運送事業法 -/
theorem fail_326AC0100000161_49154895 : resolve T_326AC0100000161 ⟨[32,11], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 投資信託及び投資法人に関する法律 139_9_2条2項: 「同条第二項」 → 会社法 -/
theorem fail_326AC0100000198_4e65e22e : resolve T_417AC0000000086 ⟨[714,7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 投資信託及び投資法人に関する法律 185条1項: 「第三条の三第七号」 → 民事訴訟法 -/
theorem fail_326AC0100000198_46b44b26 : resolve T_408AC0000000109 ⟨[3,3], none, some [7]⟩ = .missingItem := by decide +kernel
/-- 投資信託及び投資法人に関する法律 185条1項: 「第五条第八号」 → 民事訴訟法 -/
theorem fail_326AC0100000198_dc65da1f : resolve T_408AC0000000109 ⟨[5], none, some [8]⟩ = .missingItem := by decide +kernel
/-- 土地収用法 35条3項: 「第四項」 → 土地収用法 -/
theorem fail_326AC0100000219_68bf304b : resolve T_326AC0100000219 ⟨[35], some 4, none⟩ = .missingPara := by decide +kernel
/-- 土地収用法施行法 11条1項: 「第六十一条第一項第四号」 → 土地収用法 -/
theorem fail_326AC0100000220_58c06bb1 : resolve T_326AC0100000219 ⟨[61], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 日刊新聞紙の発行を目的とする株式会社の株式の譲渡の制限等に関する法律 -条2項: 「第五条」 → 日刊新聞紙の発行を目的とする株式会社の株式の譲渡の制限等に関する法律 -/
theorem fail_326AC1000000212_c8561e1b : resolve T_326AC1000000212 ⟨[5], none, none⟩ = .missingArticle := by decide +kernel
/-- 信用金庫法施行法 3条1項: 「第七十七条第一項第一号」 → 中小企業等協同組合法 -/
theorem fail_326AC1000000239_ec5c03c6 : resolve T_324AC0000000181 ⟨[77], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 信用金庫法施行法 4条4項: 「第五条第一項第一号」 → 信用金庫法 -/
theorem fail_326AC1000000239_bf26220a : resolve T_326AC1000000238 ⟨[5], some 1, some [1]⟩ = .missingItem := by decide +kernel
/-- 信用金庫法施行法 4条4項: 「第二号」 → 信用金庫法施行法 -/
theorem fail_326AC1000000239_46c126ef : resolve T_326AC1000000239 ⟨[4], some 4, some [2]⟩ = .missingItem := by decide +kernel
/-- 信用金庫法施行法 5条2項: 「第六十五条第三項」 → 信用金庫法 -/
theorem fail_326AC1000000239_5788da17 : resolve T_326AC1000000238 ⟨[65], some 3, none⟩ = .missingPara := by decide +kernel
/-- 信用金庫法施行法 5条2項: 「第七十四条第一項」 → 信用金庫法 -/
theorem fail_326AC1000000239_3269dbff : resolve T_326AC1000000238 ⟨[74], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 信用金庫法施行法 5条2項: 「第七十五条第一項」 → 信用金庫法 -/
theorem fail_326AC1000000239_b4d66b54 : resolve T_326AC1000000238 ⟨[75], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 信用金庫法施行法 5条2項: 「第二項」 → 信用金庫法 -/
theorem fail_326AC1000000239_9f5afe76 : resolve T_326AC1000000238 ⟨[75], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 信用金庫法施行法 5条2項: 「第七十六条」 → 信用金庫法 -/
theorem fail_326AC1000000239_a82a507a : resolve T_326AC1000000238 ⟨[76], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw