import JpLaw.Basic
import JpLaw.Data.D003
import JpLaw.Data.D005
import JpLaw.Data.D014
import JpLaw.Data.D029
import JpLaw.Data.D041
import JpLaw.Data.D047
import JpLaw.Data.D064
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 保護司の選考に関する規則 2条1項: 「第十二条第三項」 → 保護司法 -/
theorem fail_413M60000010015_4f7d93a7 : resolve T_325AC0000000204 ⟨[12], some 3, none⟩ = .missingPara := by decide +kernel
/-- 戸籍等の謄本等又は戸籍の附票等の写しの交付の請求の受付及び引渡しの事務の郵便局における取扱いに関する省令 2条1項: 「同条第四号」 → 戸籍等の謄本等又は戸籍の附票等の写しの交付の請求の受付及び引渡しの事務の郵便局における取扱いに関する省令 -/
theorem fail_413M60000018002_0b8e6e42 : resolve T_413M60000018002 ⟨[4], none, some [4]⟩ = .missingItem := by decide +kernel
/-- 財務省組織規則 361条1項: 「次条第一項第三号」 → 財務省組織規則 -/
theorem fail_413M60000040001_2d70303a : resolve T_413M60000040001 ⟨[361,2], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 行政機関の保有する情報の公開に関する法律等に基づく手数料の納付手続の特例に関する省令 -条1項: 「第二条第一項第二号」 → 行政不服審査法施行規則 -/
theorem fail_413M60000040010_00986a6a : resolve T_428M60000008005 ⟨[2], some 1, some [2]⟩ = .deletedArticle := by decide +kernel
/-- 行政機関の保有する情報の公開に関する法律等に基づく手数料の納付手続の特例に関する省令 -条1項: 「同条第二項」 → 行政不服審査法施行規則 -/
theorem fail_413M60000040010_225f92f8 : resolve T_428M60000008005 ⟨[2], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 旧総理府共済組合の解散に係る権利義務の承継に伴い内閣共済組合が総務省共済組合、文部科学省共済組合及び国土交通省共済組合に対して支払うべき金額の算出方法等を定める省令 1条1項: 「第五十二条の二」 → 国家公務員共済組合法 -/
theorem fail_413M60000040018_ba90b510 : resolve T_333AC0000000128 ⟨[52,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 信託会社が信託財産として所有する登録国債の登録方法等に関する命令 1条1項: 「第三十条第二項」 → 信託業法 -/
theorem fail_413M60000042002_f14eed05 : resolve T_416AC0000000154 ⟨[30], some 2, none⟩ = .missingPara := by decide +kernel
/-- 国立研究開発法人量子科学技術研究開発機構の財務及び会計に関する省令 1条1項: 「第十六条」 → 国立研究開発法人量子科学技術研究開発機構の財務及び会計に関する省令 -/
theorem fail_413M60000080039_e0b72af5 : resolve T_413M60000080039 ⟨[16], none, none⟩ = .missingArticle := by decide +kernel
/-- 独立行政法人国立文化財機構に関する省令 1条1項: 「第十六条」 → 独立行政法人国立文化財機構に関する省令 -/
theorem fail_413M60000080041_c59c8e4a : resolve T_413M60000080041 ⟨[16], none, none⟩ = .missingArticle := by decide +kernel
/-- 厚生労働省組織規則 66条5項: 「第四項第一号」 → 厚生労働省組織規則 -/
theorem fail_413M60000100001_9f389a0d : resolve T_413M60000100001 ⟨[66], some 4, some [1]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織規則 66条5項: 「第四号」 → 厚生労働省組織規則 -/
theorem fail_413M60000100001_13f62909 : resolve T_413M60000100001 ⟨[66], some 4, some [4]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織規則 66条5項: 「第六号」 → 厚生労働省組織規則 -/
theorem fail_413M60000100001_711d7966 : resolve T_413M60000100001 ⟨[66], some 4, some [6]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織規則 66条5項: 「第七号」 → 厚生労働省組織規則 -/
theorem fail_413M60000100001_820f12b1 : resolve T_413M60000100001 ⟨[66], some 4, some [7]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織規則 66条6項: 「第四項第五号」 → 厚生労働省組織規則 -/
theorem fail_413M60000100001_fe5a3128 : resolve T_413M60000100001 ⟨[66], some 4, some [5]⟩ = .missingItem := by decide +kernel
/-- 厚生労働省組織規則 707条1項: 「第二十二条第四項」 → 社会福祉士及び介護福祉士法施行規則 -/
theorem fail_413M60000100001_7abc0b42 : resolve T_362M50000100049 ⟨[22], some 4, none⟩ = .missingPara := by decide +kernel
/-- 厚生労働省組織規則 707条1項: 「第二十三条の二第四項」 → 社会福祉士及び介護福祉士法施行規則 -/
theorem fail_413M60000100001_1c8c9db7 : resolve T_362M50000100049 ⟨[23,2], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 歯科衛生士法第八条の二第一項及び第十二条の四第一項に規定する指定登録機関及び指定試験機関を指定する省令 -条1項: 「第八条の二第一項」 → 保健師助産師看護師法 -/
theorem fail_413M60000100089_3d9532cc : resolve T_323AC0000000203 ⟨[8,2], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 歯科衛生士法第八条の二第一項及び第十二条の四第一項に規定する指定登録機関及び指定試験機関を指定する省令 -条1項: 「第十二条の四第一項」 → 保健師助産師看護師法 -/
theorem fail_413M60000100089_d6070cc0 : resolve T_323AC0000000203 ⟨[12,4], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 確定拠出年金法施行規則 4_3条2項: 「第一号」 → 確定拠出年金法施行規則 -/
theorem fail_413M60000100175_bbd1dd87 : resolve T_413M60000100175 ⟨[4,3], some 2, some [1]⟩ = .missingItem := by decide +kernel

end JpLaw