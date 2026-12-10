import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D004
import JpLaw.Data.D005
import JpLaw.Data.D017
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 医師法施行規則 11条1項: 「第四十三条」 → 医師法 -/
theorem fail_323M40000100047_838c86fe : resolve T_323AC0000000201 ⟨[43], none, none⟩ = .missingArticle := by decide +kernel
/-- 歯科医師法施行規則 11条1項: 「第四十四条」 → 歯科医師法 -/
theorem fail_323M40000100048_5e869059 : resolve T_323AC0000000202 ⟨[44], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 1条1項: 「第九条第三項第三号」 → 医療法施行規則 -/
theorem fail_323M40000100050_022a3c66 : resolve T_323M40000100050 ⟨[9], some 3, some [3]⟩ = .missingItem := by decide +kernel
/-- 医療法施行規則 1条1項: 「第九条第三項第四号」 → 医療法施行規則 -/
theorem fail_323M40000100050_cc5f9cc8 : resolve T_323M40000100050 ⟨[9], some 3, some [4]⟩ = .missingItem := by decide +kernel
/-- 医療法施行規則 1条1項: 「第九条第三項第五号」 → 医療法施行規則 -/
theorem fail_323M40000100050_6ea18c2c : resolve T_323M40000100050 ⟨[9], some 3, some [5]⟩ = .missingItem := by decide +kernel
/-- 医療法施行規則 30_35_3条1項: 「第五十七条の二第一項第二号」 → 医療法施行規則 -/
theorem fail_323M40000100050_922acdc3 : resolve T_323M40000100050 ⟨[57,2], some 1, some [2]⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 35_2条1項: 「第十号」 → 医療法施行規則 -/
theorem fail_323M40000100050_714f1727 : resolve T_323M40000100050 ⟨[35,2], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 医療法施行規則 35_8条1項: 「第十号」 → 医療法施行規則 -/
theorem fail_323M40000100050_9a7d4b93 : resolve T_323M40000100050 ⟨[35,8], some 1, some [10]⟩ = .missingItem := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第四十八条の二」 → 医療法施行規則 -/
theorem fail_323M40000100050_e4605286 : resolve T_323M40000100050 ⟨[48,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十条」 → 医療法施行規則 -/
theorem fail_323M40000100050_198f52d5 : resolve T_323M40000100050 ⟨[50], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十一条の二」 → 医療法施行規則 -/
theorem fail_323M40000100050_e3f810cd : resolve T_323M40000100050 ⟨[51,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十二条の二」 → 医療法施行規則 -/
theorem fail_323M40000100050_ea8c0913 : resolve T_323M40000100050 ⟨[52,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十三条の二」 → 医療法施行規則 -/
theorem fail_323M40000100050_66801de6 : resolve T_323M40000100050 ⟨[53,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十四条の二」 → 医療法施行規則 -/
theorem fail_323M40000100050_f9f5ac42 : resolve T_323M40000100050 ⟨[54,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十五条の二」 → 医療法施行規則 -/
theorem fail_323M40000100050_66fa99be : resolve T_323M40000100050 ⟨[55,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十二条の二第二項」 → 医療法施行規則 -/
theorem fail_323M40000100050_410abdf0 : resolve T_323M40000100050 ⟨[52,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十三条の二第二項」 → 医療法施行規則 -/
theorem fail_323M40000100050_de3481a8 : resolve T_323M40000100050 ⟨[53,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十四条の二第二項」 → 医療法施行規則 -/
theorem fail_323M40000100050_8de61e9f : resolve T_323M40000100050 ⟨[54,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十五条の二第二項」 → 医療法施行規則 -/
theorem fail_323M40000100050_6586959d : resolve T_323M40000100050 ⟨[55,2], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十二条の二第一項」 → 医療法施行規則 -/
theorem fail_323M40000100050_4d1ef48b : resolve T_323M40000100050 ⟨[52,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十二条」 → 医療法施行規則 -/
theorem fail_323M40000100050_2de628a2 : resolve T_323M40000100050 ⟨[52], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十三条の二第一項」 → 医療法施行規則 -/
theorem fail_323M40000100050_68f5d671 : resolve T_323M40000100050 ⟨[53,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十三条」 → 医療法施行規則 -/
theorem fail_323M40000100050_6c61aff4 : resolve T_323M40000100050 ⟨[53], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十四条の二第一項」 → 医療法施行規則 -/
theorem fail_323M40000100050_89246084 : resolve T_323M40000100050 ⟨[54,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十四条」 → 医療法施行規則 -/
theorem fail_323M40000100050_64e281a6 : resolve T_323M40000100050 ⟨[54], none, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十五条の二第一項」 → 医療法施行規則 -/
theorem fail_323M40000100050_38fc502f : resolve T_323M40000100050 ⟨[55,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 医療法施行規則 43_3条1項: 「第五十五条」 → 医療法施行規則 -/
theorem fail_323M40000100050_2d9f62b6 : resolve T_323M40000100050 ⟨[55], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉施設の設備及び運営に関する基準 1条1項: 「第九十条」 → 児童福祉施設の設備及び運営に関する基準 -/
theorem fail_323M40000100063_684e5196 : resolve T_323M40000100063 ⟨[90], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉施設の設備及び運営に関する基準 1条1項: 「第九十四条」 → 児童福祉施設の設備及び運営に関する基準 -/
theorem fail_323M40000100063_a9195f14 : resolve T_323M40000100063 ⟨[94], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉施設の設備及び運営に関する基準 1条1項: 「第九十八条」 → 児童福祉施設の設備及び運営に関する基準 -/
theorem fail_323M40000100063_51283025 : resolve T_323M40000100063 ⟨[98], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉施設の設備及び運営に関する基準 22_2条1項: 「第九十六条」 → 児童福祉施設の設備及び運営に関する基準 -/
theorem fail_323M40000100063_bfe25dde : resolve T_323M40000100063 ⟨[96], none, none⟩ = .missingArticle := by decide +kernel
/-- 児童福祉施設の設備及び運営に関する基準 33条3項: 「第九十五条」 → 児童福祉施設の設備及び運営に関する基準 -/
theorem fail_323M40000100063_3f3ae11f : resolve T_323M40000100063 ⟨[95], none, none⟩ = .missingArticle := by decide +kernel
/-- 消費生活協同組合法施行規則 35条1項: 「第九条の七の五第三項」 → 中小企業等協同組合法 -/
theorem fail_323M40000341001_51ef13af : resolve T_324AC0000000181 ⟨[9,7,5], some 3, none⟩ = .missingPara := by decide +kernel
/-- 船員職業安定法施行規則 41条5項: 「第三項第一号」 → 船員職業安定法 -/
theorem fail_323M40000800032_cf4a8311 : resolve T_323AC0000000130 ⟨[86], some 3, some [1]⟩ = .missingItem := by decide +kernel
/-- 船員職業安定法施行規則 50条1項: 「第三号」 → 船員職業安定法施行規則 -/
theorem fail_323M40000800032_4dd8d392 : resolve T_323M40000800032 ⟨[50], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 船員職業安定法施行規則 50条1項: 「第四号」 → 船員職業安定法施行規則 -/
theorem fail_323M40000800032_e58e2ef2 : resolve T_323M40000800032 ⟨[50], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 船員職業安定法施行規則 50条1項: 「第六号」 → 船員職業安定法施行規則 -/
theorem fail_323M40000800032_4ee485c9 : resolve T_323M40000800032 ⟨[50], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- 教育公務員特例法 29条1項: 「第五十四条」 → 地方公務員法 -/
theorem fail_324AC0000000001_62a8a5dc : resolve T_325AC0000000261 ⟨[54], none, none⟩ = .deletedArticle := by decide +kernel
/-- 航路標識法 13条1項: 「第三項」 → 航路標識法 -/
theorem fail_324AC0000000099_160c1a79 : resolve T_324AC0000000099 ⟨[11], some 3, none⟩ = .missingPara := by decide +kernel
/-- 航路標識法 13条1項: 「第五項」 → 航路標識法 -/
theorem fail_324AC0000000099_408695c3 : resolve T_324AC0000000099 ⟨[11], some 5, none⟩ = .missingPara := by decide +kernel
/-- 国家公務員宿舎法 -条3項: 「第三条第二項」 → 国家公務員宿舎法 -/
theorem fail_324AC0000000117_e3c7831a : resolve T_324AC0000000117 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 人権擁護委員法 6条6項: 「第七条第一項第四号」 → 人権擁護委員法 -/
theorem fail_324AC0000000139_2fc9590a : resolve T_324AC0000000139 ⟨[7], some 1, some [4]⟩ = .missingItem := by decide +kernel
/-- 労働組合法 5条1項: 「第二項」 → 労働組合法 -/
theorem fail_324AC0000000174_0a524795 : resolve T_324AC0000000174 ⟨[2], some 2, none⟩ = .missingPara := by decide +kernel
/-- 中小企業等協同組合法施行法 5条1項: 「第八十三条第二項」 → 中小企業等協同組合法 -/
theorem fail_324AC0000000182_60f9104f : resolve T_324AC0000000181 ⟨[83], some 2, none⟩ = .missingPara := by decide +kernel
/-- 中小企業等協同組合法施行法 5条2項: 「第八十三条第三項」 → 中小企業等協同組合法 -/
theorem fail_324AC0000000182_296ea458 : resolve T_324AC0000000181 ⟨[83], some 3, none⟩ = .missingPara := by decide +kernel
/-- 中小企業等協同組合法施行法 5条2項: 「第九十三条第一項」 → 中小企業等協同組合法 -/
theorem fail_324AC0000000182_031f7f9b : resolve T_324AC0000000181 ⟨[93], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 5条2項: 「第二項」 → 中小企業等協同組合法 -/
theorem fail_324AC0000000182_ed83e5c8 : resolve T_324AC0000000181 ⟨[93], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 5条2項: 「第九十四条」 → 中小企業等協同組合法 -/
theorem fail_324AC0000000182_01a9bf67 : resolve T_324AC0000000181 ⟨[94], none, none⟩ = .deletedArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 33条1項: 「第二十一条」 → 中小企業等協同組合法施行法 -/
theorem fail_324AC0000000182_cf9e06e7 : resolve T_324AC0000000182 ⟨[21], none, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 33条1項: 「第二十二条」 → 中小企業等協同組合法施行法 -/
theorem fail_324AC0000000182_9e372bab : resolve T_324AC0000000182 ⟨[22], none, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 33条1項: 「第二十四条」 → 中小企業等協同組合法施行法 -/
theorem fail_324AC0000000182_cc154e7d : resolve T_324AC0000000182 ⟨[24], none, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 33条1項: 「第二十五条」 → 中小企業等協同組合法施行法 -/
theorem fail_324AC0000000182_6c2fb566 : resolve T_324AC0000000182 ⟨[25], none, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 35条1項: 「第二十三条第二項」 → 中小企業等協同組合法施行法 -/
theorem fail_324AC0000000182_5c080e7c : resolve T_324AC0000000182 ⟨[23], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 35条1項: 「第二条」 → 中小企業等協同組合法施行法 -/
theorem fail_324AC0000000182_d4bb77be : resolve T_324AC0000000182 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 中小企業等協同組合法施行法 36条6項: 「第九十一条の二」 → 商業登記法 -/
theorem fail_324AC0000000182_2221562c : resolve T_338AC0000000125 ⟨[91,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 海上運送法 39_35条1項: 「第五十八条」 → 海上運送法 -/
theorem fail_324AC0000000187_525e22a6 : resolve T_324AC0000000187 ⟨[58], none, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法 48条10項: 「第六項」 → 土地改良法 -/
theorem fail_324AC0000000195_aeffbda9 : resolve T_324AC0000000195 ⟨[9], some 6, none⟩ = .missingPara := by decide +kernel
/-- 土地改良法 87_2条10項: 「第一項第二号」 → 土地改良法 -/
theorem fail_324AC0000000195_e5a60e4e : resolve T_324AC0000000195 ⟨[87], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 土地改良法 87_2条10項: 「第三号」 → 土地改良法 -/
theorem fail_324AC0000000195_27c79369 : resolve T_324AC0000000195 ⟨[87], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 土地改良法 89_2条11項: 「第八項」 → 土地改良法 -/
theorem fail_324AC0000000195_91c51fc5 : resolve T_324AC0000000195 ⟨[53,2,3], some 8, none⟩ = .missingPara := by decide +kernel
/-- 土地改良法施行法 9条1項: 「第二条」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_90a92333 : resolve T_324AC0000000196 ⟨[2], none, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行法 9条1項: 「第四条」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_0d418eae : resolve T_324AC0000000196 ⟨[4], none, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行法 9条1項: 「第六条」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_8c2c8c9d : resolve T_324AC0000000196 ⟨[6], none, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行法 9条1項: 「第七条第三項」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_bc29b49d : resolve T_324AC0000000196 ⟨[7], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行法 9条1項: 「第四項」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_34e98585 : resolve T_324AC0000000196 ⟨[7], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行法 9条1項: 「第五条第三項」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_a7780b50 : resolve T_324AC0000000196 ⟨[5], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 土地改良法施行法 10条1項: 「第八条」 → 土地改良法施行法 -/
theorem fail_324AC0000000196_c95dd91a : resolve T_324AC0000000196 ⟨[8], none, none⟩ = .missingArticle := by decide +kernel
/-- 外国為替及び外国貿易法 69_4条1項: 「第二十七条の四第二項」 → 外国為替及び外国貿易法 -/
theorem fail_324AC0000000228_586fc56c : resolve T_324AC0000000228 ⟨[27,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 外国為替及び外国貿易法 69_4条1項: 「第二十八条の四第二項」 → 外国為替及び外国貿易法 -/
theorem fail_324AC0000000228_9416bbdb : resolve T_324AC0000000228 ⟨[28,4], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 特別職の職員の給与に関する法律 3条2項: 「第二十四号」 → 特別職の職員の給与に関する法律 -/
theorem fail_324AC0000000252_a4db407d : resolve T_324AC0000000252 ⟨[1], none, some [24]⟩ = .deletedItem := by decide +kernel
/-- 特別職の職員の給与に関する法律 9条1項: 「第七十二号」 → 特別職の職員の給与に関する法律 -/
theorem fail_324AC0000000252_c85ff0cf : resolve T_324AC0000000252 ⟨[1], none, some [72]⟩ = .deletedItem := by decide +kernel
/-- 旧軍関係債権の処理に関する法律 5条1項: 「第七条」 → 旧軍関係債権の処理に関する法律 -/
theorem fail_324AC0000000257_5fa81a9e : resolve T_324AC0000000257 ⟨[7], none, none⟩ = .deletedArticle := by decide +kernel
/-- 漁業法施行法 7条1項: 「第三十五条第一項」 → 漁業法施行法 -/
theorem fail_324AC0000000268_c8aab8e5 : resolve T_324AC0000000268 ⟨[35], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 漁業法施行法 17条7項: 「第八十五条第二項」 → 漁業法 -/
theorem fail_324AC0000000268_4f536de7 : resolve T_324AC0000000267 ⟨[85], some 2, none⟩ = .missingPara := by decide +kernel
/-- 漁業法施行法 17条7項: 「第四項」 → 漁業法 -/
theorem fail_324AC0000000268_def1a039 : resolve T_324AC0000000267 ⟨[85], some 4, none⟩ = .missingPara := by decide +kernel
/-- 漁業法施行法 17条7項: 「第六項」 → 漁業法 -/
theorem fail_324AC0000000268_80073aea : resolve T_324AC0000000267 ⟨[85], some 6, none⟩ = .missingPara := by decide +kernel
/-- 私立学校法 152条8項: 「第六項」 → 私立学校法 -/
theorem fail_324AC0000000270_f35ec1af : resolve T_324AC0000000270 ⟨[150], some 6, none⟩ = .missingPara := by decide +kernel

end JpLaw