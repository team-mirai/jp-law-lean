import pickle, json, collections, sys, re
R=sys.argv[1]
laws=pickle.load(open("laws.pkl","rb"))
idx=json.load(open(R+"/data/index.json")); titles=idx["titles"]
print("titles",len(titles),"dup titles dropped:",len(idx["dup_titles"]),"titles >40 chars:",sum(1 for t in titles if len(t)>40), "titles containing 、:",sum(1 for t in titles if "、" in t))
# reversed-title trie by last chars: map last 6 chars -> titles
by_tail=collections.defaultdict(list)
for t,l in titles.items(): by_tail[t[-4:]].append((t,l))
mis=collections.Counter(); ex=[]; tot=0; misst=collections.Counter()
for lid,d in laws.items():
    for r in d["refs"]:
        if r["kind"]!="external" or r.get("implicit") is not None or r["loc"]["scope"]!="main": continue
        ctx=r["ctx"]; raw=r["raw"]
        pos=45 if ctx[45:45+len(raw)]==raw else ctx.find(raw)
        if pos<=0: continue
        pre=ctx[:pos]
        if pre.endswith("）"): continue
        tot+=1
        best=None
        for t,l in by_tail.get(pre[-4:],[]):
            if (len(t)<=len(pre) and pre.endswith(t)) or (len(t)>len(pre) and len(pre)>=40 and t.endswith(pre)):
                if best is None or len(t)>len(best[0]): best=(t,l)
        if best and best[1]!=r["law"] and r["law"] in laws:
            mt=laws[r["law"]]["title"]
            if best[0].endswith(mt) and len(best[0])>len(mt):
                why="longer title exists (>40 chars)" if len(best[0])>40 else ("longer title contains 、" if "、" in best[0][:-len(mt)] else "longer title, other")
                mis[why]+=1; misst[(why,r["status"])]+=1
                if len(ex)<400: ex.append((why,lid,r["loc"]["art"],r["raw"],r["status"],mt,best[0],best[1]))
print("direct external refs with law name immediately before:",tot)
print("attributed to a law whose title is only a SUFFIX of the title actually written:",sum(mis.values()),dict(mis))
for k,v in sorted(misst.items()): print("  ",k,v)
import random; random.seed(2)
for e in random.sample(ex,min(10,len(ex))): print(e)
