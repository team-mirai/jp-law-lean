import json,glob,collections,os
R="."
S="<scratch>"
BAD={"missing_article","missing_paragraph","missing_item","deleted_article","deleted_paragraph","deleted_item"}
OKS={"ok","ok_alt","ok_ambiguous"}
def keyed(d):
    out=collections.defaultdict(list)
    for r in d["refs"]:
        out[(json.dumps(r["loc"],sort_keys=True),r["raw"],r["ctx"],r["kind"]=="relative")].append(r)
    return out
trans=collections.Counter(); newly=[]; moved=collections.Counter(); unmatched_before=collections.Counter(); new_refs=collections.Counter()
for f in sorted(glob.glob(R+"/data/extracted/*.json")):
    lid=os.path.basename(f)[:-5]
    a=json.load(open(f)); b=json.load(open(S+"/before_extracted/"+lid+".json"))
    ka,kb=keyed(a),keyed(b)
    for k in set(ka)|set(kb):
        la,lb=ka.get(k,[]),kb.get(k,[])
        for i in range(max(len(la),len(lb))):
            ra=la[i] if i<len(la) else None; rb=lb[i] if i<len(lb) else None
            sa=ra["status"] if ra else "(absent)"; sb=rb["status"] if rb else "(absent)"
            if sa!=sb: trans[(sb,sa)]+=1
            if rb and ra and sb in OKS and sa in BAD:
                newly.append({"src_law":lid,"loc":ra["loc"],"raw":ra["raw"],"ctx":ra["ctx"],"kind":ra["kind"],"law":ra.get("law"),
                              "target":ra["target"],"status":sa,"before_status":sb,"before_kind":rb["kind"],"before_law":rb.get("law"),
                              "before_target":rb["target"],"before_alt_used":rb.get("alt_used")})
                moved[(ra["kind"],sa)]+=1
json.dump(newly,open(R+"/data/newly_bad.json","w"),ensure_ascii=False,indent=1)
json.dump({f"{k[0]} -> {k[1]}":v for k,v in trans.most_common()},open(S+"/fixcheck/transitions.json","w"),ensure_ascii=False,indent=1)
print("newly bad",len(newly))
for k,v in moved.most_common(): print(" ",k,v)
print("before_status of newly bad",collections.Counter(n["before_status"] for n in newly))
print("top transitions")
for k,v in trans.most_common(40): print(" ",k,v)
