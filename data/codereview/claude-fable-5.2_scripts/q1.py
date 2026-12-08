import pickle, collections
laws=pickle.load(open("laws.pkl","rb"))
empty=[d for d in laws.values() if not d["tree"]]
print("laws with empty main tree:",len(empty))
print("main-scope refs extracted from them:",sum(1 for d in empty for r in d["refs"] if r["loc"]["scope"]=="main"))
print("refs in any scope from them:",sum(len(d["refs"]) for d in empty))
print("textflags/citations from them:",sum(len(d["text_flags"]) for d in empty), sum(len(d["citations"]) for d in empty))
# refs targeting these laws
ids={d["law_id"] for d in empty}
c=collections.Counter()
for d in laws.values():
    for r in d["refs"]:
        if r["kind"]=="external" and r.get("law") in ids: c[r["status"]]+=1
print("external refs pointing at empty-tree laws:",c)
# relative+internal double counting
dbl=sum(1 for d in laws.values() for r in d["refs"] if r["kind"]!="relative" and r.get("implicit")=="relative")
print("non-relative refs with implicit=relative:",dbl)
# no_antecedent breakdown
c=collections.Counter()
for d in laws.values():
    for r in d["refs"]:
        if r["kind"]=="relative" and r["status"]!="ok":
            c[(r["status"],r["loc"]["scope"],r["target"] if not r["target"][0].isdigit() else "key")]+=1
for k,v in sorted(c.items()): print(k,v)
