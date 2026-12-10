import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D005
import JpLaw.Data.D006
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 相続税法施行規則 21条6項: 「次条第三項第六号」 → 相続税法施行規則 -/
theorem fail_325M50000040017_a39d9b2c : resolve T_325M50000040017 ⟨[21,2], some 3, some [6]⟩ = .missingItem := by decide +kernel
/-- 資産再評価法施行規則 4条2項: 「第十七条第一項」 → 資産再評価法施行規則 -/
theorem fail_325M50000040037_8e1e1f5b : resolve T_325M50000040037 ⟨[17], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 国家公務員等の旅費支給規程 26条1項: 「第十四条」 → 国家公務員等の旅費に関する法律 -/
theorem fail_325M50000040045_c187e393 : resolve T_325AC0000000114 ⟨[14], none, none⟩ = .missingArticle := by decide +kernel
/-- 生活保護法施行規則 23条2項: 「第八十四条の六第二項」 → 生活保護法施行規則 -/
theorem fail_325M50000100021_22603a3d : resolve T_325M50000100021 ⟨[84,6], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 生活保護法施行規則 -条1項: 「第二十一条」 → 生活保護法施行規則 -/
theorem fail_325M50000100021_dda19090 : resolve T_325M50000100021 ⟨[21], none, none⟩ = .deletedArticle := by decide +kernel
/-- クリーニング業法施行規則 -条1項: 「第一条第一項第六号」 → クリーニング業法施行規則 -/
theorem fail_325M50000100035_9e627f0d : resolve T_325M50000100035 ⟨[1], some 1, some [6]⟩ = .missingItem := by decide +kernel
/-- クリーニング業法施行規則 -条1項: 「同条第三項」 → クリーニング業法施行規則 -/
theorem fail_325M50000100035_cb21cf3f : resolve T_325M50000100035 ⟨[1], some 3, none⟩ = .missingPara := by decide +kernel
/-- 建築士法施行規則 17_37条2項: 「第二号」 → 建築士法施行規則 -/
theorem fail_325M50004000038_fac68f63 : resolve T_325M50004000038 ⟨[17,37], some 1, some [2]⟩ = .missingItem := by decide +kernel
/-- 建築士法施行規則 17_37条2項: 「第三号」 → 建築士法施行規則 -/
theorem fail_325M50004000038_e5f9b7c7 : resolve T_325M50004000038 ⟨[17,37], some 1, some [3]⟩ = .missingItem := by decide +kernel
/-- 漁船法施行規則 27条1項: 「第五十三条」 → 商法 -/
theorem fail_325M50010000095_b5fc7876 : resolve T_132AC0000000048 ⟨[53], none, none⟩ = .deletedArticle := by decide +kernel
/-- 漁船検査規則 50条1項: 「第十一条第二項」 → 漁船検査規則 -/
theorem fail_325M50010000124_55580d33 : resolve T_325M50010000124 ⟨[11], some 2, none⟩ = .missingPara := by decide +kernel
/-- 放送法施行規則 23条1項: 「附則第三項」 → 放送法施行規則 -/
theorem fail_325M50080000010_4893adfb : resolve S_325M50080000010 ⟨[0], some 3, none⟩ = .missingPara := by decide +kernel
/-- 放送法施行規則 125条6項: 「第九号」 → 放送法施行規則 -/
theorem fail_325M50080000010_954fbd8a : resolve T_325M50080000010 ⟨[125], some 6, some [9]⟩ = .missingItem := by decide +kernel
/-- 放送法施行規則 216条2項: 「第百十六条の二」 → 放送法施行規則 -/
theorem fail_325M50080000010_09703e24 : resolve T_325M50080000010 ⟨[116,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 電波法施行規則 6_3_4条1項: 「第二十条の三の二」 → 電波法施行規則 -/
theorem fail_325M50080000014_bed4b967 : resolve T_325M50080000014 ⟨[20,3,2], none, none⟩ = .missingArticle := by decide +kernel
/-- 電波法施行規則 11_2_9条1項: 「第四項」 → 電波法施行規則 -/
theorem fail_325M50080000014_666e11d1 : resolve T_325M50080000014 ⟨[11,2,9], some 4, none⟩ = .missingPara := by decide +kernel
/-- 電波法施行規則 50_7条3項: 「第五十条の四第五項」 → 電波法施行規則 -/
theorem fail_325M50080000014_937cd827 : resolve T_325M50080000014 ⟨[50,4], some 5, none⟩ = .missingPara := by decide +kernel
/-- 無線設備規則 37_27_7条1項: 「第三十七条の二十七の十二」 → 無線設備規則 -/
theorem fail_325M50080000018_a38baa09 : resolve T_325M50080000018 ⟨[37,27,12], none, none⟩ = .deletedArticle := by decide +kernel

end JpLaw