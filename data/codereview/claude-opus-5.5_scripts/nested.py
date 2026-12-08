import sys, collections
from multiprocessing import Pool
import xml.etree.ElementTree as ET
ROOT='.'
STRUCT={'MainProvision','Part','Chapter','Section','Subsection','Division'}
def f(path):
    root=ET.parse(path).getroot(); main=root.find('.//MainProvision'); out=[]
    if main is None: return out
    def walk(n,anc):
        for c in n:
            if c.tag=='Article' and any(a not in STRUCT for a in anc): out.append((path.split('/')[-1][:15],c.get('Num'),'/'.join(anc[-3:])))
            walk(c,anc+[c.tag] if c.tag!='Article' else anc+['Article'])
    walk(main,['MainProvision'])
    return out
if __name__=='__main__':
    files=[ROOT+'/data/xml/'+l.strip() for l in open(ROOT+'/data/current.txt') if l.strip()]
    with Pool(10) as p: res=[x for r in p.map(f,files,chunksize=20) for x in r]
    print(len(res), len(set(r[0] for r in res))); print(collections.Counter(r[2] for r in res).most_common(5)); print(res[:5])
