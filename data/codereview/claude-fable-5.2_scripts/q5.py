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
tot=0; with_alt=0; masked=collections.Counter(); bad_tot=collections.Counter(); 
maxart={}
for lid,d in laws.items():
    for r in d["refs"]:
        if r["kind"]=="external" and r["loc"]["scope"]=="main" and not r.get("suppl"):
            if r["status"]=="ok":
                tot+=1
                if not r.get("alts"): continue
                with_alt+=1
                tl=r["law"]
                if tl not in maxart: maxart[tl]=max(a["hi"][0] for a in laws[tl]["tree"])
                a,p,i=parse_key(r["target"])
                for dlt in (1,37):
                    key=((maxart[tl]+dlt,),p,i)
                    for law,k in r["alts"]:
                        l2=lid if law=="internal" else law
                        if k!=r["target"] or not l2 or l2.startswith("LN:") or not T(l2): continue
                        if resolve_in_tree(T(l2),key) in OK: masked[dlt]+=1; break
print("external ok refs (main, non-suppl):",tot," with alts (non-direct):",with_alt,f"{with_alt/tot:.1%}")
for dlt in (1,37): print(f"  article typo -> target maxart+{dlt}: masked {masked[dlt]} ({masked[dlt]/with_alt:.1%} of non-direct, {masked[dlt]/tot:.1%} of all)")
# actual rescue rate among BAD-with-alts
c=collections.Counter()
for d in laws.values():
    for r in d["refs"]:
        if r["kind"] in ("internal","external","suppl_internal") :
            if r["status"]=="ok_alt": c[(r["kind"],"rescued")]+=1
            elif r["status"] in ("missing_article","missing_paragraph","missing_item","deleted_article","deleted_paragraph","deleted_item"):
                c[(r["kind"],"bad_with_alts" if r.get("alts") else "bad_no_alts")]+=1
print(sorted(c.items()))
