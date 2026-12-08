import pickle, collections, random
laws=pickle.load(open("laws.pkl","rb"))
random.seed(1)
c=collections.Counter(); ex=collections.defaultdict(list)
dbl=0
for lid,d in laws.items():
    prev=None
    for r in d["refs"]:
        if prev is not None and prev["kind"]=="relative" and r["kind"]!="relative" and r["raw"]==prev["raw"] and r["loc"]==prev["loc"] and r["ctx"]==prev["ctx"]:
            dbl+=1
        prev=r
        if r["status"]=="ok_alt":
            law,k=r["alt_used"]
            same_key = (k==r["target"])
            if r["kind"]=="external":
                at = "ext->internal" if law=="internal" else ("ext->same law other key" if law==r["law"] else "ext->other ext law")
            else:
                at = "int->internal other key" if law=="internal" else "int->ext law"
            key=(r["kind"], at, "samekey" if same_key else "diffkey", r.get("implicit"), r["status_primary"])
            c[key[:3]]+=1
            ex[key[:3]].append((d["title"][:25], lid, r["loc"]["art"], r["loc"]["para"], r["raw"], r["target"], r["alt_used"], r["ctx"]))
print("relative+nonrelative double records:",dbl)
for k,v in c.most_common(): print(v,k)
import json
json.dump({str(k):v for k,v in ex.items()}, open("okalt_examples.json","w"), ensure_ascii=False)
for k in c:
    print("==",k)
    for x in random.sample(ex[k], min(4,len(ex[k]))): print("  ",x)
