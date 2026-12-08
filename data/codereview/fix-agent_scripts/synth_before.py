import sys
R="."
sys.path.insert(0, R+"/py")
sys.path.insert(0,"<scratch>/review_fable/inst"); import extract_inst as E
D="<scratch>/fixcheck/synth/"
def para(num, text, items=""):
    return f'<Paragraph Num="{num}"><ParagraphNum/><ParagraphSentence><Sentence>{text}</Sentence></ParagraphSentence>{items}</Paragraph>'
def item(num, text):
    return f'<Item Num="{num}"><ItemTitle/><ItemSentence><Sentence>{text}</Sentence></ItemSentence></Item>'
def art(num, *paras):
    return f'<Article Num="{num}"><ArticleTitle>第{num}条</ArticleTitle>{"".join(paras)}</Article>'
def law(name, main):
    x=f'<?xml version="1.0" encoding="UTF-8"?><Law LawType="Act"><LawNum>令和九年法律第九百九十九号</LawNum><LawBody><LawTitle>試験法</LawTitle><MainProvision>{main}</MainProvision></LawBody></Law>'
    open(D+name+".xml","w").write(x); return D+name+".xml"
cases = {
 "next_para_deleted": law("A", art("1", para("1","次項の規定を適用する。"), para("2","削除")) + art("2", para("1","定める。"))),
 "next_item_deleted": law("B", art("1", para("1","次に掲げる。", item("1","次号に掲げる者") + item("2","削除") + item("3","その他")))),
 "prev_two_articles_after_range": law("C", art("1:2", para("1","削除")) + art("3", para("1","前二条の規定は、適用しない。")) + art("4", para("1","前四条の規定を準用する。"))),
 "prev_two_items_after_range": law("D", art("1", para("1","次に掲げる。", item("1:2","削除") + item("3","前二号に掲げる者以外の者")))),
 "omitted_para_item_deleted_elsewhere": law("E", art("1", para("1","次に掲げる。", item("1","甲")), para("2","次に掲げる。", item("1","乙") + item("2","削除"))) + art("2", para("1","第一条第二号に掲げる者は、この限りでない。"))),
}
idx=({"試験法":"X"},{})
for name, path in cases.items():
    res=E.process_law((path, idx))
    print(name, [(r["raw"], r["kind"], r["target"], r["status"]) for r in res["refs"]])
