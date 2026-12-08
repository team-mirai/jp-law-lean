import sys, re, collections
from multiprocessing import Pool
sys.path.insert(0,'py')
import xml.etree.ElementTree as ET
import extract as E
ROOT='.'
def f(path):
    root=ET.parse(path).getroot(); main=root.find('.//MainProvision'); c=collections.Counter(); ex={}
    if main is None: return c,ex
    for s in main.iter('Sentence'):
        t=E.strip_quotes(E.text_of(s))
        for m in E.START_RE.finditer(t):
            cm=E.CHAIN_RE.match(t,m.start())
            if not cm or cm.end()==m.start(): continue
            g=cm.groupdict()
            if not (g['art'] or g['para'] or g['item']): continue
            if E.chain_is_term(t,cm.end()):
                kind='art' if g['art'] else ('para' if g['para'] else 'item')
                k=(kind,t[cm.end():cm.end()+2]); c[k]+=1; ex.setdefault(k,t[max(0,m.start()-15):cm.end()+8])
    return c,ex
if __name__=='__main__':
    files=[ROOT+'/data/xml/'+l.strip() for l in open(ROOT+'/data/current.txt') if l.strip()]
    C=collections.Counter(); EX={}
    with Pool(10) as p:
        for c,ex in p.imap_unordered(f,files,chunksize=20): C.update(c); [EX.setdefault(k,v) for k,v in ex.items()]
    print('total skipped by chain_is_term', sum(C.values()))
    bykind=collections.Counter()
    for (k,_),v in C.items(): bykind[k]+=v
    print(bykind)
    for k,v in C.most_common(40):
        if k[0]=='art': print(v,k,EX[k])
