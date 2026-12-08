import JpLaw.Basic
import JpLaw.Data.D000
import JpLaw.Data.D001
import JpLaw.Data.D002
import JpLaw.Data.D008
import JpLaw.Data.D011
import JpLaw.Data.D013
import JpLaw.Data.D017
import JpLaw.Data.D026
import JpLaw.Data.D027
import JpLaw.Data.D029
import JpLaw.Data.D031
import JpLaw.Data.D034
import JpLaw.Data.D043
import JpLaw.Data.D045
import JpLaw.Data.D047
import JpLaw.Data.D052
import JpLaw.Data.D053
import JpLaw.Data.D057
import JpLaw.Data.D061
set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace JpLaw

/-- 明治十四年太政官布告第六十三号（褒章条例）: 1 distinct references resolve -/
theorem refs_ok_114DF0000000063 : checkGroupsT [(T_114DF0000000063, "1||")] = true := by native_decide
/-- 明治十七年太政官布告第三十二号（爆発物取締罰則）: 4 distinct references resolve -/
theorem refs_ok_117DF1000000032 : checkGroupsT [(T_117DF1000000032, "1||;5||;6||"), (T_140AC0000000045, "4.2||")] = true := by native_decide
/-- メートル条約: 3 distinct references resolve -/
theorem refs_ok_119IO0000000000 : checkGroupsT [(T_119IO0000000000, "6||;7|1|;9||")] = true := by native_decide
/-- 明治二十六年勅令第二百六十一号（政府ノ債務ニ対シ差押命令ヲ受クル場合ニ於ケル会計上ノ規程）: 8 distinct references resolve -/
theorem refs_ok_126IO0000000261 : checkGroupsT [(T_332AC0000000094, "20.10||;20.6|1|;20.9|1|;36.12|1|;36.13||;36.6|1|"), (T_354AC0000000004, "156|1|;156|3|")] = true := by native_decide
/-- 褒章条例取扱手続: 1 distinct references resolve -/
theorem refs_ok_127M10000001001 : checkGroupsT [(T_127M10000001001, "2||")] = true := by native_decide
/-- 明治二十七年大蔵省令第二号（政府カ第三債務者トシテ差押ヘラレタル債務額ノ仕払停止仕払執行及供託ニ関スル手続）: 15 distinct references resolve -/
theorem refs_ok_127M10000040002 : checkGroupsT [(T_127M10000040002, "11||;12||;12.2||;13||;13.2||;15||;15.2||;18||;18.2||;19||;2||;4||;7||;9||;9.2||")] = true := by native_decide
/-- 通貨及証券模造取締法: 1 distinct references resolve -/
theorem refs_ok_128AC0000000028 : checkGroupsT [(T_128AC0000000028, "1||")] = true := by native_decide
/-- 民法: 505 distinct references resolve -/
theorem refs_ok_129AC0000000089 : checkGroupsT [(T_129AC0000000089, "1|2|;103||;1032|1|;1032|2|;1033||;1033|1|;1034||;1037|1|1;1037|3|;1042||;1043|1|;1043|2|;1044|1|;1045||;1046|1|;1046|2|1;1046|2|2;1046|2|3;1047|1|;1047|3|;109|1|;11||;113||;120||;121||;121.2|1|;126||;128||;129||;13||;13|1|;13|1|1;13|2|;147||;147|1|;148||;148|1|;149||;15|1|;151||;151|1|;151|1|3;162||;163||;166|1|2;166|2|;17||;17|1|;192||;195||;196||;196|2|;20||;20|1|;202||;209|1|;209|2|;209|4|;210||;213.2|1|;213.2|5|;213.3|1|;221|2|;225|2|;229||;233|1|;233|3|;242||;243||;245||;251|1|;252.2|1|;258|1|;260|2|;262.2||;262.2|1|;262.3||;262.3|1|;264.10||;264.14|3|;264.14|4|;264.2|4|;264.3||;264.8|4|;264.9|3|;269||;27||;271||;274||;276||;29||;296||;298|2|;299||;30|1|;30|2|;300||;304||;306||;312||;325||;330||;330|1|2;35|1|;351||;37|1|;372||;376|1|;377|2|;380||;381||;383||;383||3;383|1|1;384||1;384|1|1;392||;392|2|;393||;398.12|1|;398.16||;398.20|1|3;398.20|1|4;398.22|1|;398.3|2|;398.4|1|;398.4|2|;398.6|1|;398.8|1|;398.8|2|;398.9|3|;398.9|5|;402|2|;415||;417||;417.2||;419|1|;423||;424||;424|1|;424|3|;424.3|1|;424.3|2|1;424.4||;424.6|1|;424.6|2|;425.2||;427||;432||;433||;435||;438||;439|1|;440||;441||;442||;442|1|;442|2|;444||;446|2|;446|3|;450|1|;450|1|2;452||;453||;459.2|1|;459.2|3|;462||;465.2|1|;465.3|1|;465.3|3|;465.4|1|;465.4|1|1;465.4|2|;465.4|2|1;465.6|1|;465.6|2|;465.6|2|1;465.6|2|2;466|2|;466|3|;466|4|;466.2|1|;466.2|2|;466.2|3|;466.3||;466.5|1|;467||;472|1|;472.4|1|;488|1|;488|2|;488|4|2;488|4|4;489||;489|1|;489|2|;5||;5|1|;501|1|;501|3|1;501|3|2;501|3|3;502|1|;512|1|;518|1|;520.11||;520.12||;520.13||;520.2||;520.8||;525|1|;531|2|;533||;536||;537|1|;541||;542||;545|1|;545|4|;548.2|2|;548.4|1|;548.4|1|2;551||;562|1|;563||;563|1|;565||;580||;583||;583|1|;583|2|;589|1|;590||;591|2|;591|3|;592||;594|1|;597|1|;597|2|;597|3|;599|1|;599|2|;6|2|;600||;602||;605||;605.2|1|;605.2|2|;605.2|3|;605.2|4|;605.4||;608||;613||;616.2||;617||;620||;621||;622.2|1|;624|1|;624|2|;627||;634||;642|1|;644||;645||;646||;647||;648||;648|2|;648|3|;648.2||;649||;650||;650|1|;650|2|;654||;655||;670|3|;670|5|;670.2|2|;670.2|3|;672||;689||;691||;7||;703||;704||;724||;724||1;728||;728|1|;728|2|;729||;731||;732||;734||;736||;738||;739||;739|2|;745||;747||;747|2|;748||;749||;752||;755||;760||;766||;766|1|;766|2|;766|3|;766.2|2|2;766.3||;766.3|1|;769||;770|1|1;770|1|3;770|2|;771||;772||;772|1|;772|3|;772|4|;774||;774|1|;774|2|;775|1|1;775|1|4;777||;777||2;777||4;778||2;778||4;778|1|1;783|1|;786|1|;786|1|1;786|1|3;786|2|;788||;790|1|;792||;793||;794||;796||;797|1|;797|2|;798||;799||;806|1|;806.2|2|;808||;811||;811|2|;811.2||;814|1|1;814|1|2;816||;817.13|2|;817.13|3|;817.2||;817.3|2|;817.7||;817.9||;819|1|;819|2|;819|3|;819|4|;819|5|;819|6|;819|7|;820||;823||;824||;824.2|1|;824.2|3|;826||;830||;832||;834||;834.2|1|;840|3|;843|2|;843|4|;844||;846||;847||;850||;851||;851||4;853||;857||;857.2||;859.2||;859.3||;860.2|1|;860.3|1|;861||;861|2|;862||;863||;870||;871||;872||;873||;873.2|1|3;876.4|1|;876.4|2|;876.4|3|;876.5|1|;876.9|1|;877||;880||;886||;887||;887|2|;887|3|;889|1|2;889|2|;891||;897|1|;899||;899.2|1|;9||;900||;901||;902||;903||;903|1|;903|4|;904||;904.2|2|;907|2|;908|1|;908|2|;910||;915|1|;919|2|;919|3|;921||1;921||3;925||;926||;927||;927|1|;927|2|;927|4|;928||;929||;930||;931||;932||;934||;935||;936|1|;941|1|;941|2|;943||;945||;948||;95|1|;95|1|2;951||;952|1|;952|2|;956|2|;968||;968|3|;969|1|1;969|1|2;970|1|3;970|1|4;972|1|;973||;975||;976||;976|1|;976|5|;977||;978||;979||;99|1|;997|1|"), (T_141AC0000000053, "30||;35|3|"), (T_354AC0000000004, "180||2;183|1|2;183|2|;188||;195||;196||;204||;63|3|;68.3|3|"), (T_403AC0000000090, "10||;31||"), (T_408AC0000000109, "275|1|"), (T_414AC0000000099, "2|3|"), (T_415AC0000000138, "2|1|"), (T_416AC0000000151, "1||"), (T_419AC0000000102, "2|1|"), (T_423AC0000000051, "100||;114||")] = true := by native_decide
/-- 砂防法: 31 distinct references resolve -/
theorem refs_ok_130AC0000000029 : checkGroupsT [(T_130AC0000000029, "11.2|1|;13|1|;14|2|;15||;17||;18|2|;19||;2||;20||;22||;23||;23|1|;28||;30||;32|2|;36||;38||;4||;4|1|;5||;50|1|;50|2|;50|3|;50|4|;6||;6|2|;7||;8||"), (T_322AC0000000067, "2|9|1"), (T_339AC0000000167, "68||"), (T_362AC0000000086, "2|1|2")] = true := by native_decide
/-- 砂防法施行規程: 28 distinct references resolve -/
theorem refs_ok_130IO0000000382 : checkGroupsT [(T_130AC0000000029, "13||;13|1|;14||;14|2|;16||;2||;22||;23||;3||;32|2|;3.2||;4||;4|1|;49||;50|1|;50|2|;50|3|;50|7|;6|1|;6|2|"), (T_130IO0000000382, "2||;6||;7||;8||"), (T_322AC0000000067, "2|9|1"), (T_330AC0000000179, "6|1|"), (T_339AC0000000167, "3|1|"), (T_362AC0000000086, "5|1|")] = true := by native_decide
/-- 砂防法施行規程 3条1項: 「第二項」 → 砂防法施行規程 -/
theorem fail_130IO0000000382_43f5538e : resolve T_130IO0000000382 ⟨[3], some 2, none⟩ = .missingPara := by decide +kernel
/-- 民法施行法: 58 distinct references resolve -/
theorem refs_ok_131AC0000000011 : checkGroupsT [(T_129AC0000000089, "1007||;1008||;103||;11||;192||;242||;246||;25||;268|2|;275||;276||;29||;30||;31||;370||;375||;404||;605||;7||;759||;760||;767|1|;900||1;908||;918||;919||;924||;927||;930||;937||;938||;940||;942||;969||;974||;989||;995||;997||"), (T_131AC0000000011, "11||;12|1|;30||;32||;34||;45||;5|2|;67||;7|1|;74||;76||;77|2|;8|1|"), (T_141AC0000000053, "60||;60|2|;60|3|;61||;7.2|1|"), (T_322AC0000000165, "58||1;59|1|")] = true := by native_decide
/-- 民法施行法 80条2項: 「第九百十七条第二項」 → 民法 -/
theorem fail_131AC0000000011_852a107f : resolve T_129AC0000000089 ⟨[917], some 2, none⟩ = .missingPara := by decide +kernel
/-- 民法施行法 80条2項: 「第三項」 → 民法 -/
theorem fail_131AC0000000011_e678bc37 : resolve T_129AC0000000089 ⟨[917], some 3, none⟩ = .missingPara := by decide +kernel
/-- 民法施行法 93条1項: 「第千五十七条」 → 民法 -/
theorem fail_131AC0000000011_ee428abc : resolve T_129AC0000000089 ⟨[1057], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 93条1項: 「第千五十八条」 → 民法 -/
theorem fail_131AC0000000011_d0426d6a : resolve T_129AC0000000089 ⟨[1058], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百三十二条」 → 民法 -/
theorem fail_131AC0000000011_7eb2442f : resolve T_129AC0000000089 ⟨[1132], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百三十六条」 → 民法 -/
theorem fail_131AC0000000011_eb258c22 : resolve T_129AC0000000089 ⟨[1136], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百三十八条」 → 民法 -/
theorem fail_131AC0000000011_2fc3ae1d : resolve T_129AC0000000089 ⟨[1138], none, none⟩ = .missingArticle := by decide +kernel
/-- 民法施行法 95条1項: 「第千百四十五条」 → 民法 -/
theorem fail_131AC0000000011_ab3c9536 : resolve T_129AC0000000089 ⟨[1145], none, none⟩ = .missingArticle := by decide +kernel
/-- 外国法人の登記及び夫婦財産契約の登記に関する法律: 51 distinct references resolve -/
theorem refs_ok_131AC0000000014 : checkGroupsT [(T_129AC0000000089, "35|1|"), (T_131AC0000000014, "4||;5|1|;5|2|;5|3|"), (T_338AC0000000125, "128||;129||;130|1|;130|3|;132||;137||;139||;148||;15||;17||;18||;19.2||;19.3||;2||;21||;23.2||;24||;24||14;24||15;26||;27||;5||;7||"), (T_416AC0000000123, "11||;119||;119|6|;121|3|;121|5|;13||;153||;156||;157|1|;157|3|;157|5|;157|6|;158||;16|1|;18||;24||;25||1;25||12;25||9;67|1|;67|3|;7||;71||")] = true := by native_decide
/-- 供託法: 23 distinct references resolve -/
theorem refs_ok_132AC0000000015 : checkGroupsT [(T_129AC0000000089, "496||"), (T_132AC0000000015, "10||;1.4||;3||;4||;5|1|;8||"), (T_426AC0000000068, "11|2|;13||;18||;21||;25|2|;25|7|;29|1|;29|4|;31||;37||;45|3|;46||;47||;49|3|;49|5|;52||")] = true := by native_decide
/-- 船舶法: 22 distinct references resolve -/
theorem refs_ok_132AC0000000046 : checkGroupsT [(T_132AC0000000046, "11||;12||;13|3|;14||;20||;21.2||;22||;22.2||;23||;26||;27||;27.2||;3||;4||;4|2|;4|3|;5|1|;5.2|1|;6||;6.2||;7||;9||")] = true := by native_decide
/-- 商法: 123 distinct references resolve -/
theorem refs_ok_132AC0000000048 : checkGroupsT [(T_129AC0000000089, "330|1|;349||;384||1;524||"), (T_132AC0000000048, "11|2|;12|1|;15|2|;17|1|;17|2|;18.2|1|;22||;23|1|2;27||;28|1|1;31||;4||;5||;524||;524|1|;524|2|;526|1|;526|2|;527|1|;546||;546|1|;547|2|;551||;572||;576||;576|1|;576|2|;576|3|;577||;577|2|1;579||;579|2|;579|3|;580||;581||;582|1|;582|2|;582|3|;582|5|;584||;584|1|;585||;585|1|;585|2|;586||;587||;588||;592|1|;592|3|;601||1;601||2;601||4;601||6;616|1|;684||;703|2|;707||;712|1|;738||;739|1|;739|2|;740|1|;740|3|;741|1|;742||;743||;743|1|;744||;745||;746||;747||;750|2|;753|3|;756|1|;757|2|;758||;758|1|;758|1|1;758|1|11;758|1|2;758|1|7;758|1|8;759|1|;765|1|;767|1|;770|1|;792|1|;793||;797|4|;798||;799|1|;805|1|;809|1|2;809|1|4;810|1|;810|1|1;810|1|2;810|1|3;810|1|4;826|1|4;827|1|1;827|1|2;828|1|1;828|1|2;842||2;842||4;843|2|;844||;846||;9||"), (T_322AC0000000067, "252.19|1|"), (T_327AC0000000231, "2|1|"), (T_420AC0000000056, "19||;28|2|;28|2|1;28|4|;31|2|;31|2|1;6|1|")] = true := by native_decide
/-- 商法施行法: 29 distinct references resolve -/
theorem refs_ok_132AC0000000049 : checkGroupsT [(T_131AC0000000011, "30||;31||;33||;34||;53||;56||"), (T_132AC0000000048, "17||;18||;19||;20||;28||;30||;553||;556||;558||;570||;574||;684|1|"), (T_132AC0000000049, "20||;23||;25||;26||;30||;32||;35||;36||;45||;46||;57||")] = true := by native_decide
/-- 商法施行法: 6 references resolve only under an alternative reading -/
theorem alt_ok_132AC0000000049 : checkGroupsT [(T_132AC0000000049, "3||;52||;79||;79|1|;80||;90||")] = true := by native_decide
/-- 商法施行法 6条1項: 「第七条第二項」 → 商法 -/
theorem fail_132AC0000000049_3d7cb754 : resolve T_132AC0000000048 ⟨[7], some 2, none⟩ = .missingPara := by decide +kernel
/-- 商法施行法 20条1項: 「第三十二条第三項」 → 商法 -/
theorem fail_132AC0000000049_58a645f5 : resolve T_132AC0000000048 ⟨[32], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 23条1項: 「第四十七条」 → 商法 -/
theorem fail_132AC0000000049_f995e094 : resolve T_132AC0000000048 ⟨[47], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 26条1項: 「第五十一条第二項」 → 商法 -/
theorem fail_132AC0000000049_a42cee16 : resolve T_132AC0000000048 ⟨[51], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 26条1項: 「第三項」 → 商法 -/
theorem fail_132AC0000000049_42987381 : resolve T_132AC0000000048 ⟨[51], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 28条1項: 「第六十条第二項」 → 商法 -/
theorem fail_132AC0000000049_26dd304a : resolve T_132AC0000000048 ⟨[60], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 28条1項: 「第三項」 → 商法 -/
theorem fail_132AC0000000049_5cd3554e : resolve T_132AC0000000048 ⟨[60], some 3, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 29条1項: 「第七十一条」 → 商法 -/
theorem fail_132AC0000000049_83bea95a : resolve T_132AC0000000048 ⟨[71], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 31条1項: 「第七十六条」 → 商法 -/
theorem fail_132AC0000000049_199205e4 : resolve T_132AC0000000048 ⟨[76], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 34条2項: 「第七十八条第二項」 → 商法 -/
theorem fail_132AC0000000049_07dcf372 : resolve T_132AC0000000048 ⟨[78], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 36条1項: 「第九十七条」 → 商法 -/
theorem fail_132AC0000000049_095402a8 : resolve T_132AC0000000048 ⟨[97], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 37条1項: 「第百三条」 → 商法 -/
theorem fail_132AC0000000049_855526d7 : resolve T_132AC0000000048 ⟨[103], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 41条1項: 「第七十八条」 → 商法 -/
theorem fail_132AC0000000049_87e97f5f : resolve T_132AC0000000048 ⟨[78], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 41条1項: 「第二項」 → 商法 -/
theorem fail_132AC0000000049_f17de253 : resolve T_132AC0000000048 ⟨[79], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 41条1項: 「第二百五十四条」 → 商法 -/
theorem fail_132AC0000000049_1e09cee5 : resolve T_132AC0000000048 ⟨[254], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 47条1項: 「第百三十条」 → 商法 -/
theorem fail_132AC0000000049_0b8870a9 : resolve T_132AC0000000048 ⟨[130], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 48条1項: 「第百六十三条第一項」 → 商法 -/
theorem fail_132AC0000000049_3636c434 : resolve T_132AC0000000048 ⟨[163], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 48条1項: 「第二項」 → 商法 -/
theorem fail_132AC0000000049_f5d5f160 : resolve T_132AC0000000048 ⟨[163], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 50条1項: 「第百四十一条第一項」 → 商法 -/
theorem fail_132AC0000000049_705a0626 : resolve T_132AC0000000048 ⟨[141], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 51条1項: 「第百二十条第一号」 → 商法 -/
theorem fail_132AC0000000049_5d38740c : resolve T_132AC0000000048 ⟨[120], none, some [1]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 51条1項: 「第七号」 → 商法 -/
theorem fail_132AC0000000049_2686e257 : resolve T_132AC0000000048 ⟨[120], none, some [7]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 55条1項: 「第百四十五条第二項」 → 商法 -/
theorem fail_132AC0000000049_88ddb44f : resolve T_132AC0000000048 ⟨[145], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 57条1項: 「第百四十八条」 → 商法 -/
theorem fail_132AC0000000049_6fa33420 : resolve T_132AC0000000048 ⟨[148], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 57条1項: 「第二百十八条」 → 商法 -/
theorem fail_132AC0000000049_14d2e81e : resolve T_132AC0000000048 ⟨[218], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 59条1項: 「第百五十三条第二項」 → 商法 -/
theorem fail_132AC0000000049_ac279f9d : resolve T_132AC0000000048 ⟨[153], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 59条1項: 「第四項」 → 商法 -/
theorem fail_132AC0000000049_91152224 : resolve T_132AC0000000048 ⟨[153], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 61条1項: 「第百六十二条」 → 商法 -/
theorem fail_132AC0000000049_e137aba4 : resolve T_132AC0000000048 ⟨[162], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 62条1項: 「第百六十三条」 → 商法 -/
theorem fail_132AC0000000049_ce9c63e0 : resolve T_132AC0000000048 ⟨[163], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 63条1項: 「第百六十七条」 → 商法 -/
theorem fail_132AC0000000049_af484b14 : resolve T_132AC0000000048 ⟨[167], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 70条1項: 「第百七十五条」 → 商法 -/
theorem fail_132AC0000000049_284104ad : resolve T_132AC0000000048 ⟨[175], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 74条1項: 「第百九十条」 → 商法 -/
theorem fail_132AC0000000049_33113965 : resolve T_132AC0000000048 ⟨[190], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 75条1項: 「第百九十六条」 → 商法 -/
theorem fail_132AC0000000049_ee465887 : resolve T_132AC0000000048 ⟨[196], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 78条1項: 「第二百四条第一項」 → 商法 -/
theorem fail_132AC0000000049_93e4e2b5 : resolve T_132AC0000000048 ⟨[204], some 1, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 79条1項: 「第百七十三条第三号」 → 商法 -/
theorem fail_132AC0000000049_8b608239 : resolve T_132AC0000000048 ⟨[173], none, some [3]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 79条1項: 「第六号」 → 商法 -/
theorem fail_132AC0000000049_05c2e292 : resolve T_132AC0000000048 ⟨[173], none, some [6]⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 81条1項: 「第二百五条」 → 商法 -/
theorem fail_132AC0000000049_d6c0c3f2 : resolve T_132AC0000000048 ⟨[205], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 82条1項: 「第二百九条第二項」 → 商法 -/
theorem fail_132AC0000000049_96bd8899 : resolve T_132AC0000000048 ⟨[209], some 2, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 83条1項: 「第二百九条第四項」 → 商法 -/
theorem fail_132AC0000000049_63c73b80 : resolve T_132AC0000000048 ⟨[209], some 4, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 84条2項: 「第百二十八条」 → 商法 -/
theorem fail_132AC0000000049_f070cbd3 : resolve T_132AC0000000048 ⟨[128], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 90条1項: 「第三十三条」 → 商法施行法 -/
theorem fail_132AC0000000049_56d63015 : resolve T_132AC0000000049 ⟨[33], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 120条1項: 「第二百八十一条」 → 商法 -/
theorem fail_132AC0000000049_712d3e2f : resolve T_132AC0000000048 ⟨[281], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 121条1項: 「第二百九十九条」 → 商法 -/
theorem fail_132AC0000000049_92cfe767 : resolve T_132AC0000000048 ⟨[299], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 127条1項: 「第五百五十二条第三項」 → 商法 -/
theorem fail_132AC0000000049_4540f75b : resolve T_132AC0000000048 ⟨[552], some 3, none⟩ = .missingPara := by decide +kernel
/-- 商法施行法 129条1項: 「第五百六十八条」 → 商法 -/
theorem fail_132AC0000000049_132a34c9 : resolve T_132AC0000000048 ⟨[568], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 133条1項: 「第六百七十四条」 → 商法 -/
theorem fail_132AC0000000049_6b1ade3b : resolve T_132AC0000000048 ⟨[674], none, none⟩ = .deletedArticle := by decide +kernel
/-- 商法施行法 137条1項: 「第二条」 → 民法施行法 -/
theorem fail_132AC0000000049_1646f21e : resolve T_131AC0000000011 ⟨[2], none, none⟩ = .deletedArticle := by decide +kernel
/-- 行旅病人及行旅死亡人取扱法: 4 distinct references resolve -/
theorem refs_ok_132AC0000000093 : checkGroupsT [(T_129AC0000000089, "878||"), (T_132AC0000000093, "13||;5||;9||")] = true := by native_decide
/-- 水難救護法: 26 distinct references resolve -/
theorem refs_ok_132AC0000000095 : checkGroupsT [(T_132AC0000000095, "1||;10|1|;11||;11|1|;11|2|;12||;14||;15|1|;15|2|;17||;17|2|;18||;20||;21||;25||;25|2|;4||;5||;5|1|;6||;6|2|;7|3|;9||"), (T_414AC0000000099, "2|3|;2|6|;2|9|")] = true := by native_decide
/-- 水難救護法 35_1条1項: 「第三百八十五条」 → 刑法 -/
theorem fail_132AC0000000095_a9029493 : resolve T_140AC0000000045 ⟨[385], none, none⟩ = .missingArticle := by decide +kernel
/-- 水難救護法 35_1条1項: 「第三百八十七条」 → 刑法 -/
theorem fail_132AC0000000095_09dfc40f : resolve T_140AC0000000045 ⟨[387], none, none⟩ = .missingArticle := by decide +kernel
/-- 明治三十二年法律第四十号（失火ノ責任ニ関スル法律）: 1 distinct references resolve -/
theorem refs_ok_132AC1000000040 : checkGroupsT [(T_129AC0000000089, "709||")] = true := by native_decide
/-- 明治三十二年勅令第二百七十七号（行旅病人死亡人等ノ引取及費用弁償ニ関スル件）: 7 distinct references resolve -/
theorem refs_ok_132IO0000000277 : checkGroupsT [(T_132AC0000000093, "13||;5||"), (T_132IO0000000277, "1|1|"), (T_322AC0000000067, "252.19|1|;252.22|1|"), (T_322CO0000000016, "174.30||;174.49.6||")] = true := by native_decide
/-- 明治三十二年大蔵省令第二十二号（英国倫敦ニ於テ募集スル公債ニ関スル手続方法）: 1 distinct references resolve -/
theorem refs_ok_132M10000040022 : checkGroupsT [(T_132M10000040022, "5||")] = true := by native_decide
/-- 船舶法施行細則: 59 distinct references resolve -/
theorem refs_ok_132M10001000024 : checkGroupsT [(T_132AC0000000046, "13||;14|1|;14|2|;15||;16||;17||;21.2||;3||;4||;5|1|;5.2|1|;5.2|3|;5.2|4|;9||"), (T_132M10001000024, "10||;12||;12.2||;12.2|1|;12.2|2|;12.2|4|;16.2||;17.2|1|;17.2|1|12;17.2|1|13;17.2|1|17;17.2|1|3;17.2|1|6;17.2|1|7;22|1|;23|2|;24||;25|1|;26||;27|1|;30||;31||;33||;35.2||;44|1|;47.2|1|1;47.2|1|2;47.2|1|3;48|1|2;50.2|1|;50.2|2|;8||;8|2|;8|3|;8.2|2|"), (T_308AC0000000011, "9|1|;9|2|"), (T_322IO0000000165, "114||"), (T_338M50000800041, "19.2||3;2|2|;2|2|5;44||"), (T_355AC0000000040, "4|1|"), (T_356M50000800047, "1|2|1"), (T_414AC0000000151, "6|1|")] = true := by native_decide
/-- 船舶法施行細則: 4 references resolve only under an alternative reading -/
theorem alt_ok_132M10001000024 : checkGroupsT [(T_132M10001000024, "51|1|1;51|1|3;51|1|4;51|1|5")] = true := by native_decide
/-- 船舶法施行細則 28条1項: 「同条第三項」 → 船舶法施行細則 -/
theorem fail_132M10001000024_4b5e8af6 : resolve T_132M10001000024 ⟨[25], some 3, none⟩ = .missingPara := by decide +kernel
/-- 水難救護法施行細則: 1 distinct references resolve -/
theorem refs_ok_132M10001000035 : checkGroupsT [(T_132AC0000000095, "10||")] = true := by native_decide
/-- 水難救護法施行細則 2条1項: 「第十三条第一号」 → 船舶のトン数の測度に関する法律 -/
theorem fail_132M10001000035_873ee1c4 : resolve T_355AC0000000040 ⟨[13], none, some [1]⟩ = .missingItem := by decide +kernel
/-- 水難救護法施行細則 3条1項: 「第二十四条第一項」 → 船舶のトン数の測度に関する法律 -/
theorem fail_132M10001000035_d74c1e08 : resolve T_355AC0000000040 ⟨[24], some 1, none⟩ = .missingArticle := by decide +kernel
/-- 鉄道営業法: 13 distinct references resolve -/
theorem refs_ok_133AC0000000065 : checkGroupsT [(T_129AC0000000089, "548.2|1|;548.2|1|2"), (T_133AC0000000065, "13||;13.3|1|;14||;15||;3||;33||3;34||;35||;37||;4||;6||")] = true := by native_decide
/-- 明治三十三年法律第七十二号（地上権ニ関スル法律）: 1 distinct references resolve -/
theorem refs_ok_133AC1000000072 : checkGroupsT [(T_133AC1000000072, "1||")] = true := by native_decide
/-- 明治三十五年法律第十一号（警察署内ノ留置場ニ拘禁又ハ留置セラルル者ノ費用ニ関スル法律） -条1項: 「第一条」 → 明治三十五年法律第十一号（警察署内ノ留置場ニ拘禁又ハ留置セラルル者ノ費用ニ関スル法律） -/
theorem fail_135AC0000000011_b7fa067e : resolve T_135AC0000000011 ⟨[1], none, none⟩ = .missingArticle := by decide +kernel

end JpLaw