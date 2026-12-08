import sys, random, json
sys.path.insert(0,'.'); sys.path.insert(0, 'py')
from load import load
from resolve import load_tree, parse_key
from extract import resolve_in_tree
laws=load()
ids=sorted(laws)[:120]
random.seed(7)
M={"ok":"ok","ok_ambiguous":"ambiguous","missing_article":"missingArticle","deleted_article":"deletedArticle","missing_paragraph":"missingPara","deleted_paragraph":"deletedPara","missing_item":"missingItem","deleted_item":"deletedItem"}
cases=[]
for lid in ids:
    t=laws[lid]['tree']
    if not t: continue
    tree=load_tree(t)
    for _ in range(40):
        a=random.choice(t)
        art=list(a['lo'])
        r=random.random()
        if r<0.2: art=art+[random.randint(1,3)]
        elif r<0.3: art=[art[0]+random.randint(1,3)]
        if a['p'] and random.random()<0.7:
            p=random.choice(a['p']); pn=p['lo']+(random.randint(0,2) if random.random()<0.3 else 0)
            if random.random()<0.5: pn=None
            if p['i'] and random.random()<0.7:
                i=list(random.choice(p['i'])['lo'])
                if random.random()<0.3: i=i+[random.randint(1,2)]
                if random.random()<0.2: i=[i[0]+random.randint(1,4)]
            else: i=None
        else:
            pn=None; i=None
        key=(tuple(art),pn,tuple(i) if i else None)
        st=resolve_in_tree(tree,key)
        cases.append((lid,key,M[st]))
lines=['import JpLaw.Data.D000','open JpLaw','def cases : List (String × Tree × Key × St) := [']
body=[]
for lid,(a,p,i),st in cases:
    body.append(f'("{lid} {a} {p} {i}", T_{lid}, ⟨[{",".join(map(str,a))}], {"some "+str(p) if p is not None else "none"}, {"some ["+",".join(map(str,i))+"]" if i else "none"}⟩, .{st})')
lines.append(',\n'.join(body)); lines.append(']')
lines.append('def main : IO Unit := do\n  let bad := cases.filter (fun (_, t, k, s) => resolve t k != s)\n  IO.println s!"cases {cases.length} mismatches {bad.length}"\n  for (n,t,k,s) in bad.take 20 do IO.println s!"{n} lean={repr (resolve t k)} py={repr s}"')
open('Diff.lean','w').write('\n'.join(lines))
import collections; print(len(cases), collections.Counter(c[2] for c in cases))
