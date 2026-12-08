import pickle, collections, sys, re
R=sys.argv[1]; sys.path.insert(0,R+"/py")
from extract import resolve_in_tree
from resolve import load_tree, parse_key
laws=pickle.load(open("laws.pkl","rb"))
trees={}
def T(l):
    if l not in trees: trees[l]=load_tree(laws[l]["tree"]) if l in laws else None
    return trees[l]
OK=("ok","ok_ambiguous")
tot=0; with_ext=0; masked=collections.Counter(); pmask=0; ptot=0
for lid,d in laws.items():
    if not d["tree"]: continue
    own=T(lid)
    maxart=max(a["hi"][0] for a in d["tree"])
    for r in d["refs"]:
        if r["kind"]!="internal" or r["status"]!="ok" or r["loc"]["scope"]!="main": continue
        if not re.match(r"第[一二三四五六七八九十百千]+条", r["raw"]): continue
        tot+=1
        ext=[l for l,k in r.get("alts",[]) if l!="internal" and l and not l.startswith("LN:") and T(l)]
        if not ext: continue
        with_ext+=1
        a,p,i=parse_key(r["target"])
        for dlt in (1,5,37):
            key=((maxart+dlt,),p,i)
            assert resolve_in_tree(own,key)=="missing_article"
            if any(resolve_in_tree(T(l),key) in OK for l in ext): masked[dlt]+=1
        # paragraph typo: explicit para -> nonexistent para in own article
        if p is not None:
            art=next(x for x in own if x.lo<=a<=x.hi)
            key=(a,max(c.hi[0] for c in art.children)+1,None)
            if resolve_in_tree(own,key)=="missing_paragraph":
                ptot+=1
                if any(resolve_in_tree(T(l),key) in OK for l in ext): pmask+=1
print("internal ok refs starting with explicit 第N条 (main):",tot)
print("  with >=1 external alt law:",with_ext, f"{with_ext/tot:.1%}")
for dlt in (1,5,37): print(f"  article typo -> maxart+{dlt}: rescued by alt in {masked[dlt]} ({masked[dlt]/with_ext:.1%} of those with ext alt, {masked[dlt]/tot:.1%} of all)")
print(f"  paragraph typo -> last para+1: masked {pmask}/{ptot} ({pmask/ptot:.1%}) among refs with ext alt and explicit para")
