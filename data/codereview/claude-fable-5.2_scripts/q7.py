import pickle, sys, collections, json
R=sys.argv[1]; sys.path.insert(0,R+"/py")
import lint as L
laws=pickle.load(open("laws.pkl","rb"))
cur={l.split("_")[0]:l.strip() for l in open(R+"/data/current.txt")}
# pick 300 laws having suppl_extract_skip or suppl BAD refs and compare lint verdict vs pipeline verdict per ref
import random; random.seed(4)
cands=[lid for lid,d in laws.items() if any(r["status"]=="suppl_extract_skip" or r["kind"] in("suppl_to_main","suppl_internal") for r in d["refs"])]
pick=random.sample(cands,250)
agree=collections.Counter(); ex=[]
BAD=L.BAD
for lid in pick:
    res,issues=L.lint(R+"/data/xml/"+cur[lid])
    flagged=collections.Counter()
    for i in issues:
        r=i["ref"]
        if "kind" in r and "raw" in r and "loc" in r: flagged[(r["kind"],r["raw"],r["loc"]["art"],r["loc"]["para"],r.get("target"))]+=1
    for r in laws[lid]["refs"]:
        if r["kind"] in ("relative","appdx","suppl_local"): continue
        k=(r["kind"],r["raw"],r["loc"]["art"],r["loc"]["para"],r.get("target"))
        pipe_bad = r["status"] in BAD
        lint_bad = flagged[k]>0
        agree[(r["kind"],r["status"],"lint flags" if lint_bad else "lint silent")]+=1
for k,v in sorted(agree.items()):
    if (k[1] in BAD) != (k[2]=="lint flags"): print("DISAGREE",k,v)
print("total refs compared",sum(agree.values()))
