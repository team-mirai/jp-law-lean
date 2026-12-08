import sys, collections, random
sys.path.insert(0,'.'); sys.path.insert(0,'py')
from load import load
from resolve import load_tree, parse_key
from extract import resolve_in_tree, key_str
laws=load()
trees={}; strees={}
def T(l,s):
    D=strees if s else trees
    if l not in D: D[l]=load_tree(laws[l]['suppl_tree' if s else 'tree'])
    return D[l]
def alt_ok(lid,r,key,pert=None):
    for law,k in r['alts']:
        if law=='internal': law=lid
        if not law or law.startswith('LN:') or law not in laws: continue
        t=T(law,r.get('suppl',False))
        if not t: continue
        if k==r['target']: kk=key
        else:
            kk=parse_key(k)
            if pert=='item': kk=(kk[0],kk[1],key[2])
        if resolve_in_tree(t,kk) in ('ok','ok_ambiguous'): return True
    return False
random.seed(1)
res=collections.Counter()
n_alt=collections.Counter()
for lid,d in laws.items():
    for r in d['refs']:
        if r['status']!='ok' or r['kind'] not in ('internal','external') or r.get('suppl'): continue
        if not r.get('alts'):
            n_alt[(r['kind'],'noalts')]+=1; continue
        n_alt[(r['kind'],'alts')]+=1
        if random.random()>0.15: continue
        a,p,i=parse_key(r['target'])
        tl=lid if r['kind']=='internal' else r['law']
        t=T(tl,False)
        art=next(x for x in t if x.lo<=a<=x.hi)
        # perturbation 1: paragraph beyond max (only when explicit para)
        if p is not None and '項' in r['raw']:
            mx=max(pp.hi[0] for pp in art.children)
            key=(a,mx+1,None)
            assert resolve_in_tree(t,key)=='missing_paragraph'
            res[(r['kind'],'para+1',alt_ok(lid,r,key))]+=1
        # perturbation 2: nonexistent branch article a+(99,)
        key=(a+(99,),p,i)
        if '条' in r['raw'] and resolve_in_tree(t,key)=='missing_article':
            res[(r['kind'],'art_branch99',alt_ok(lid,r,key))]+=1
        # perturbation 3: item beyond max in the target paragraph
        if i is not None and p is not None:
            pp=next(x for x in art.children if x.lo<=(p,)<=x.hi)
            if pp.children:
                key=(a,p,(max(x.hi[0] for x in pp.children)+1,))
                if resolve_in_tree(t,key)=='missing_item':
                    res[(r['kind'],'item+1',alt_ok(lid,r,key,'item'))]+=1
print(n_alt)
for kind in ('internal','external'):
    for pert in ('para+1','art_branch99','item+1'):
        y=res[(kind,pert,True)]; n=res[(kind,pert,False)]
        if y+n: print(kind,pert,'trials',y+n,'rescued',y,f'{y/(y+n):.1%}')
