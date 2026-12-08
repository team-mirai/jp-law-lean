import sys, re, collections
sys.path.insert(0,'.'); sys.path.insert(0,'py')
from load import load
import xml.etree.ElementTree as ET
import extract as E
laws=load()
empty=[lid for lid,d in laws.items() if not d['tree']]
c=collections.Counter(); nref=0; nchain=0; ex=[]
for lid in empty:
    d=laws[lid]
    nref+=sum(1 for r in d['refs'] if r['loc']['scope']=='main')
    root=ET.parse(d['file']).getroot(); main=root.find('.//MainProvision')
    if main is None: c['no_main']+=1; continue
    tags=collections.Counter(ch.tag for ch in main)
    c[tuple(sorted(tags))]+=1
    txt=E.strip_quotes(E.text_of(main))
    n=len(re.findall(r'第'+E.K+r'(?:条)',txt)); nchain+=n
    if n and len(ex)<4: ex.append((lid,d['title'][:30],n,txt[:120]))
print(len(empty),'main-scope refs extracted:',nref,'"第N条/項/号" occurrences in their MainProvision:',nchain)
print(c.most_common(6))
for x in ex: print(x)
