exec(open('rescue_sim2.py').read().split("random.seed(1)")[0])
import itertools
cnt=0
for lid,d in laws.items():
    for r in d['refs']:
        if r['status']!='ok' or r['kind']!='internal' or r.get('suppl') or not r.get('alts') or '条' not in r['raw']: continue
        a,p,i=parse_key(r['target'])
        key=(a+(99,),p,i)
        if resolve_in_tree(T(lid,False),key)!='missing_article': continue
        for law,k in r['alts']:
            L=lid if law=='internal' else law
            if not L or L.startswith('LN:') or L not in laws: continue
            kk=key if k==r['target'] else parse_key(k)
            st=resolve_in_tree(T(L,False),kk)
            if st in('ok','ok_ambiguous'):
                art=next(x for x in T(L,False) if x.lo<=kk[0]<=x.hi)
                print(lid,r['raw'],r['target'],law,k,'->',kk,'matched node',art.lo,art.hi,art.deleted); cnt+=1; break
        if cnt>=8: break
    if cnt>=8: break
