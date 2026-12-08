import pickle, json, collections, sys, re, math
R=sys.argv[1]
laws=pickle.load(open("laws.pkl","rb"))
idx=json.load(open(R+"/data/lean_index.json"))
v=json.load(open(R+"/data/verified.json"))
neg={n["thm"]:n for n in idx["negative"]}
negsig=collections.defaultdict(list)
for n in idx["negative"]:
    negsig[(n["src"],n["raw"],n["loc"]["art"],n["loc"]["para"])].append(n)
cls_of={"internal":"R-INT","external":"R-EXT","suppl_internal":"R-SUP","suppl_to_main":"R-SUP"}
pop=collections.Counter(cls_of[n["kind"]] for n in idx["negative"])
print("final negative pop:",dict(pop),"noante",len(idx["noante"]))
# final pools
rel=len(idx["noante"])+sum(1 for d in laws.values() for r in d["refs"] if r["kind"]=="relative" and r["status"]=="deleted_article" and r["loc"]["scope"]=="main")
lnif=sum(1 for d in laws.values() for r in d["refs"] if r["kind"]=="external" and r["status"]=="law_not_in_force_dataset" and r["loc"]["scope"]=="main")
lnif_all=sum(1 for d in laws.values() for r in d["refs"] if r["status"]=="law_not_in_force_dataset")
dai=sum(len(d.get("text_flags",[])) for d in laws.values()); st=sum(len(d["structural"]) for d in laws.values())
mt=len(json.load(open(R+"/data/mis_titles.json")))
tc=json.load(open(R+"/data/textchecks.json"))
print("R-REL",rel,"LNIF main-scope",lnif,"LNIF all",lnif_all,"TXT-DAI",dai,"STRUCT",st,"CITE",mt,"brackets",sum(len(l["brackets"]) for l in tc),"repeats raw",sum(len(l["repeats"]) for l in tc))
# stale theorem names
stale=same=gone=0; still=collections.Counter(); out=collections.Counter(); conf_gone=[]
for x in v:
    if x["cls"] in ("R-INT","R-EXT","R-SUP"):
        n=neg.get(x["lean_thm"])
        if n and n["src"]==x["src_law"] and n["raw"]==x["raw"] and n["loc"]["art"]==x["loc"]["art"]: same+=1
        else: stale+=1
        cur=[n for n in negsig[(x["src_law"],x["raw"],x["loc"]["art"],x["loc"]["para"])] if n["tgt"]==x["tgt_law"]]
        if cur: still[x["cls"]]+=1
        else:
            out[(x["cls"],x["r1"]["verdict"])]+=1
            if x["confirmed"]: conf_gone.append(x["id"])
print("verified rows w/ lean_thm: name still denotes same ref:",same,"stale name:",stale)
print("still in final negative pop:",dict(still)); print("no longer in pop:",dict(out),"confirmed but gone:",conf_gone)
def wilson(k,n,z=1.96):
    p=k/n; den=1+z*z/n; c=(p+z*z/(2*n))/den; h=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/den
    return c-h,c+h
for cls,k,n,N in (("R-INT",6,99,1874),("R-EXT",20,113,3771),("R-SUP",0,30,690),("LNIF",0,25,15961),("STRUCT",0,30,626),("CITE",16,60,290),("TXT-BR",4,40,149)):
    lo,hi=wilson(k,n); print(cls,"est",round(N*k/n),"CI",round(N*lo),round(N*hi))
conf=[x for x in v if x["confirmed"]]
print("confirmed",len(conf),collections.Counter(x["cls"] for x in conf),collections.Counter(x["severity"] for x in conf))
print("ref strong",sum(1 for x in conf if x["cls"] in("R-INT","R-EXT","R-REL") and x["severity"]=="strong"),"text sev",collections.Counter(x["severity"] for x in conf if x["cls"].startswith("TXT")))
