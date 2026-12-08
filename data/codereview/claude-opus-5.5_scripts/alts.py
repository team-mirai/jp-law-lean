import sys, collections
sys.path.insert(0,'.')
from load import load
laws=load()
c=collections.Counter(); ex=collections.defaultdict(list)
for lid,d in laws.items():
    for r in d['refs']:
        if r['status']!='ok_alt': continue
        law,k=r['alt_used']
        direct = r.get('implicit') is None
        same_key = (k==r['target'])
        if r['kind'] in('internal','suppl_internal'):
            typ = 'int->otherlaw' if law!='internal' else 'int->internal(diffkey)'
        else:
            typ = 'ext->internal' if law=='internal' else ('ext->otherlaw' if law!=r['law'] else 'ext->samelaw(diffkey)')
        c[(typ, 'samekey' if same_key else 'diffkey', 'implicit='+str(r.get('implicit')))]+=1
        ex[typ].append((lid,r['loc']['art'],r['raw'],r['target'],r.get('law'),law,k,r['status_primary'],r['ctx']))
for k,v in sorted(c.items(), key=lambda x:-x[1]): print(v,k)
import random; random.seed(3)
for t in ex:
    print('==',t)
    for x in random.sample(ex[t],min(4,len(ex[t]))): print('  ',x)
