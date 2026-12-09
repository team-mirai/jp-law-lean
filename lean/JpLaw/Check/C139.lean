import JpLaw.Basic
import JpLaw.Data.D013
import JpLaw.Data.D053
import JpLaw.Data.D069
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 畜舎等の建築等及び利用の特例に関する法律施行規則 8条1項: 「第二項」 → 畜舎等の建築等及び利用の特例に関する法律施行規則 -/
theorem fail_503M60000A00006_6f005de6 : resolve T_503M60000A00006 ⟨[8], some 2, none⟩ = .missingPara := by decide +kernel
/-- 畜舎等の建築等及び利用の特例に関する法律施行規則 8条1項: 「第三項」 → 畜舎等の建築等及び利用の特例に関する法律施行規則 -/
theorem fail_503M60000A00006_263cc3c0 : resolve T_503M60000A00006 ⟨[8], some 3, none⟩ = .missingPara := by decide +kernel
/-- 中小企業団体の組織に関する法律の規定に基づく立入検査の際に携帯する職員の身分を示す証明書の様式の特例に関する省令 -条1項: 「第九十一条」 → 地域経済牽引事業の促進による地域の成長発展の基盤強化に関する法律第四条第一項に規定する基本計画等に関する省令 -/
theorem fail_503M60000F40003_5c93f49a : resolve T_419M60000F48001 ⟨[91], none, none⟩ = .missingArticle := by decide +kernel
/-- 環境省の所管する法律の規定に基づく立入検査等の際に携帯する職員の身分を示す証明書の様式の特例に関する省令 -条1項: 「附則第二項第五号」 → 自然公園法 -/
theorem fail_503M60001000002_e96c6872 : resolve S_332AC0000000161 ⟨[0], some 2, some [5]⟩ = .missingItem := by decide +kernel
/-- 動物の愛護及び管理に関する法律に基づく指定登録機関に関する省令 -条1項: 「第九条」 → 動物の愛護及び管理に関する法律に基づく指定登録機関に関する省令 -/
theorem fail_503M60001000009_5b51ad7f : resolve T_503M60001000009 ⟨[9], none, none⟩ = .deletedArticle := by decide +kernel
/-- カジノ管理委員会関係特定複合観光施設区域整備法施行規則 189条1項: 「第三項」 → カジノ管理委員会関係特定複合観光施設区域整備法施行規則 -/
theorem fail_503M62000000001_e07d89db : resolve T_503M62000000001 ⟨[189], some 3, none⟩ = .missingPara := by decide +kernel
/-- 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 441条2項: 「第八十二条」 → 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 -/
theorem fail_504AC0000000068_9da2e94c : resolve T_504AC0000000068 ⟨[82], none, none⟩ = .missingArticle := by decide +kernel
/-- 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 472条1項: 「第四百七十七条第四項」 → 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 -/
theorem fail_504AC0000000068_f2f0a22c : resolve T_504AC0000000068 ⟨[477], some 4, none⟩ = .missingArticle := by decide +kernel
/-- 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 472条1項: 「第四百九十一条第七項」 → 刑法等の一部を改正する法律の施行に伴う関係法律の整理等に関する法律 -/
theorem fail_504AC0000000068_a58a6a15 : resolve T_504AC0000000068 ⟨[491], some 7, none⟩ = .missingArticle := by decide +kernel

end JpLaw