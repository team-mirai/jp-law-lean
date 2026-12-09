import JpLaw.Basic
import JpLaw.Data.D002
import JpLaw.Data.D067
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 4条4項: 「第百十三条第二項」 → 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_501CO0000000003_8148952f : resolve T_501CO0000000003 ⟨[113], some 2, none⟩ = .missingArticle := by decide +kernel
/-- 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 4条4項: 「第三項」 → 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_501CO0000000003_07463e79 : resolve T_501CO0000000003 ⟨[113], some 3, none⟩ = .missingArticle := by decide +kernel
/-- 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 4条4項: 「第五項」 → 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_501CO0000000003_3f0ac324 : resolve T_501CO0000000003 ⟨[113], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 4条4項: 「第八十二条第一項」 → 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_501CO0000000003_9a443fa4 : resolve T_501CO0000000003 ⟨[82], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 4条4項: 「第八十二条第五項」 → 令和七年に開催される国際博覧会の準備及び運営のために必要な特別措置に関する法律施行令 -/
theorem fail_501CO0000000003_33b69975 : resolve T_501CO0000000003 ⟨[82], some 5, none⟩ = .missingArticle := by decide +kernel
/-- 大学等における修学の支援に関する法律施行令 2条2項: 「第二百九十二条第一項第二号」 → 地方自治法 -/
theorem fail_501CO0000000049_a7232b82 : resolve T_322AC0000000067 ⟨[292], some 1, some [2]⟩ = .missingItem := by decide +kernel

end JpLaw