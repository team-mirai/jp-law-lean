import sys, json, collections, random
R="."
sys.path.insert(0, R+"/py")
import lint as L
cur={l.split("_")[0]: l.strip() for l in open(R+"/data/current.txt") if l.strip()}
random.seed(int(sys.argv[2]) if len(sys.argv)>2 else 4)
ids=sorted(cur)
cands=[]
for lid in ids:
    d=json.load(open(f"{R}/data/extracted/{lid}.json"))
    if any(r["status"] in ("suppl_extract_skip","ok_alt") or r["kind"] in ("suppl_to_main","suppl_internal","suppl_local") for r in d["refs"]):
        cands.append(lid)
pick=random.sample(cands, min(int(sys.argv[1]), len(cands)))
agree=collections.Counter(); bad=[]; flag_dis=collections.Counter()
for lid in pick:
    d=json.load(open(f"{R}/data/extracted/{lid}.json"))
    res, issues = L.lint(R+"/data/xml/"+cur[lid])
    flagged={id(i["ref"]) for i in issues if i["type"] in L.BAD or i["type"]=="not_yet_in_force"}
    assert len(res["refs"])==len(d["refs"]), lid
    for a,b in zip(res["refs"], d["refs"]):
        st_l = "law_not_in_force_dataset" if a["status"]=="pending_external" and a["law"].startswith("LN:") else a["status"]
        same = st_l==b["status"] and a.get("alt_used")==b.get("alt_used")
        agree[same]+=1
        if not same and len(bad)<5: bad.append((lid,a["raw"],a["kind"],st_l,b["status"],a.get("alt_used"),b.get("alt_used")))
        if b["kind"] in L.CHECKED_KINDS and (b["status"] in L.BAD) != (id(a) in flagged): flag_dis[(b["kind"],b["status"])]+=1
print("laws",len(pick),"refs compared",sum(agree.values()),"status+alt agree",agree[True],"disagree",agree[False])
print("BAD-vs-flag disagreements by kind",dict(flag_dis))
for x in bad: print(x)
