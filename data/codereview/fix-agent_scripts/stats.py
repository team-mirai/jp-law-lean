import json,glob,collections,sys
R="."
S="<scratch>"
empty=set(json.load(open(S+"/fixcheck/empty_before.json")))
c=collections.Counter(); ck=collections.Counter(); main_from_empty=collections.Counter(); unk=collections.Counter()
for f in glob.glob(R+"/data/extracted/*.json"):
    d=json.load(open(f))
    for r in d["refs"]:
        c[r["status"]]+=1; ck[r["kind"]+"|"+r["status"]]+=1
        if d["law_id"] in empty and r["loc"]["scope"]=="main": main_from_empty[r["kind"]+"|"+r["status"]]+=1
        if r["kind"]=="unknown_external": unk[r["loc"]["scope"]]+=1
json.dump({"status":dict(c.most_common()),"kind_status":dict(ck.most_common())},open(S+"/fixcheck/after_status.json","w"),ensure_ascii=False,indent=1)
print("total",sum(c.values())); print(c.most_common())
print("main-scope refs from 1200 article-less laws:",sum(main_from_empty.values())); print(main_from_empty.most_common(12))
print("unknown_external by scope",unk)
