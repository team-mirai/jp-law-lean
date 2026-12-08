import sys, random
R=sys.argv[1]
sys.path.insert(0, R+"/py")
from extract import resolve_in_tree
from resolve import load_tree
import importlib.util
spec=importlib.util.spec_from_file_location("g", R+"/py/gen_lean.py"); g=importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
random.seed(7)
MAP={"ok":"ok","ok_ambiguous":"ambiguous","missing_article":"missingArticle","deleted_article":"deletedArticle","missing_paragraph":"missingPara","deleted_paragraph":"deletedPara","missing_item":"missingItem","deleted_item":"deletedItem"}
def rt(maxlen=3, hi=4):
    return [random.randint(0,hi) for _ in range(random.randint(1,maxlen))]
def rng():
    a=rt(); 
    if random.random()<0.3:
        b=rt()
        return a,b
    return a,a
def mk_tree():
    arts=[]
    for _ in range(random.randint(0,5)):
        lo,hi=rng()
        ps=[]
        for _ in range(random.randint(0,4)):
            pl=random.randint(0,4); ph=pl if random.random()<0.7 else random.randint(0,5)
            its=[]
            for _ in range(random.randint(0,4)):
                il,ih=rng()
                its.append({"lo":il,"hi":ih,"del":random.random()<0.2})
            ps.append({"lo":pl,"hi":ph,"del":random.random()<0.2,"i":its})
        arts.append({"lo":lo,"hi":hi,"del":random.random()<0.15,"p":ps})
    return arts
cases=[]
import collections
cnt=collections.Counter()
for _ in range(int(sys.argv[2])):
    t=mk_tree()
    nodes=load_tree(t)
    for _ in range(6):
        a=rt() if (not t or random.random()<0.2) else random.choice([random.choice(t)["lo"], random.choice(t)["hi"], random.choice(t)["lo"]+[random.randint(0,3)]]); p=random.choice([None,None,0,1,2,3,4,5]); i=random.choice([None,None]+[rt() for _ in range(3)])
        st=resolve_in_tree(nodes,(tuple(a),p,tuple(i) if i is not None else None))
        cnt[st]+=1
        k="_".join(map(str,a))+"/"+("" if p is None else str(p))+"/"+("" if i is None else "_".join(map(str,i)))
        cases.append((t,k,MAP[st]))
print(cnt, file=sys.stderr)
out=["import JpLaw.Basic","open JpLaw","set_option maxRecDepth 100000","set_option maxHeartbeats 0"]
names=[]
for c in range(0,len(cases),150):
    rows=[]
    for t,k,st in cases[c:c+150]:
        tree="["+",".join(g.art_term(a) for a in t)+"]"
        rows.append(f"  ({tree}, {g.key_term(k)}, .{st}, \"{g.key_str(k)}\")")
    out.append(f"def cases{c} : List (Tree × Key × St × String) := [\n"+",\n".join(rows)+"]"); names.append(f"cases{c}")
out.append("def cases : Array (Tree × Key × St × String) := (" + " ++ ".join(names) + ").toArray")
out.append("""def main : IO Unit := do
  let mut bad := 0
  let mut bad2 := 0
  for (t, k, st, ks) in cases do
    if resolve t k != st then
      bad := bad + 1
      if bad < 6 then IO.println s!"MISMATCH {repr t} {repr k} lean={repr (resolve t k)} py={repr st}"
    if resolve t (parseKey ks) != st then bad2 := bad2 + 1
  IO.println s!"cases={cases.size} mismatches={bad} parseKey-path mismatches={bad2}"
#eval main""")
open(sys.argv[3],"w").write("\n".join(out))
