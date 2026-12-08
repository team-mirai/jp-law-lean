import sys, collections, re
sys.path.insert(0,'.')
from load import load
laws=load()
c=collections.Counter(); ex=[]
for lid,d in laws.items():
    for r in d['refs']:
        if r['status']!='ok_alt': continue
        law,k=r['alt_used']
        a,p,i=k.split('/')
        cur = law=='internal' and a==r['loc']['art'] and p==str(r['loc']['para'])
        tgt_art=r['target'].split('/')[0]
        explicit_art = bool(re.search(r'(前条|次条|同条|条)',r['raw']))
        if cur and k!=r['target']:
            c[('rescued_by_current_location', 'raw_names_article' if explicit_art else 'item_only', 'target_art_is_other' if tgt_art!=r['loc']['art'] else 'same_art')]+=1
            if explicit_art and tgt_art!=r['loc']['art']: ex.append((lid,r['loc'],r['raw'],r['target'],k,r['status_primary'],r['ctx']))
for k,v in c.items(): print(v,k)
for x in ex[:12]: print(x)
