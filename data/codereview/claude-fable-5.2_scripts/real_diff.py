import pickle, random, sys, collections, json
R=sys.argv[1]; sys.path.insert(0,R+"/py")
from extract import resolve_in_tree
from resolve import load_tree, parse_key
import importlib.util
spec=importlib.util.spec_from_file_location("g", R+"/py/gen_lean.py"); g=importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
laws=pickle.load(open("laws.pkl","rb"))
random.seed(11)
MAP={"ok":"ok","ok_ambiguous":"ambiguous","missing_article":"missingArticle","deleted_article":"deletedArticle","missing_paragraph":"missingPara","deleted_paragraph":"deletedPara","missing_item":"missingItem","deleted_item":"deletedItem"}
buckets=collections.defaultdict(list)
for lid,d in laws.items():
    for r in d["refs"]:
        k=r["kind"]; st=r["status"]
        if k not in ("internal","external","suppl_to_main","suppl_internal"): continue
        if st=="ok_alt":
            law,key=r["alt_used"]; law=lid if law=="internal" else law; which="suppl" if r.get("suppl") else "main"; exp=None
            buckets[(k,"ok_alt")].append((law,which,key,None,r["status_primary"],lid,r))
        elif st in MAP:
            law=r["law"] if k=="external" else lid
            which="suppl" if (k=="suppl_internal" or (k=="external" and r.get("suppl"))) else "main"
            buckets[(k,st)].append((law,which,r["target"],st,None,lid,r))
cases=[]
for b,v in sorted(buckets.items()):
    for x in random.sample(v,min(25,len(v))): cases.append(x)
out=["import JpLaw","open JpLaw","set_option maxRecDepth 100000","def cs : List (String × St) := ["]
rows=[]; meta=[]
for law,which,key,st,prim,lid,r in cases:
    tree=load_tree(laws[law]["suppl_tree" if which=="suppl" else "tree"])
    py=resolve_in_tree(tree,parse_key(key))
    meta.append((law,which,key,st,py))
    rows.append(f'  ("{law}|{which}|{key}|py={MAP[py]}", resolve {g.tname(law,which)} {g.key_term(key)})')
    # primary re-check for ok_alt: the primary key in the primary tree should be BAD
out.append(",\n".join(rows)+"]")
out.append('''#eval do
  let mut bad := 0
  for (s, st) in cs do
    let py := (s.splitOn "py=").getD 1 ""
    if toString (repr st) != "JpLaw.St." ++ py then
      bad := bad + 1
      IO.println s!"MISMATCH {s} lean={repr st}"
  IO.println s!"real-data cases={cs.length} mismatches={bad}"''')
open("real_diff.lean","w").write("\n".join(out))
print(len(cases), collections.Counter(m[4] for m in meta))
print("stored status != recomputed-from-JSON status:", sum(1 for m in meta if m[3] is not None and m[3]!=m[4]))
