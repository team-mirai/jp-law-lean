import sys, collections, xml.etree.ElementTree as ET
from pathlib import Path
from multiprocessing import Pool
R=sys.argv[1]
files=[R+"/data/xml/"+l.strip() for l in open(R+"/data/current.txt") if l.strip()]
STRUCT={"Part","Chapter","Section","Subsection","Division","MainProvision"}
def scan(f):
    root=ET.parse(f).getroot()
    main=root.find(".//MainProvision")
    out=collections.Counter(); ex=[]
    if main is None: return f,out,ex,0,0
    pm={c:p for p in main.iter() for c in p}
    total=0; nested=0
    for a in main.iter("Article"):
        total+=1
        p=pm[a]
        if p.tag not in STRUCT:
            nested+=1
            chain=[]
            q=a
            while q in pm:
                q=pm[q]; chain.append(q.tag)
            out[">".join(chain[:4])]+=1
            if len(ex)<3: ex.append((a.get("Num"), chain[:6]))
    pnum=collections.Counter()
    for p in main.iter("Paragraph"):
        n=p.get("Num","")
        if not n.isdigit(): pnum[n]+=1
    return f,out,ex,total,nested,pnum
if __name__=="__main__":
    tot=collections.Counter(); T=N=0; laws=[]; pn=collections.Counter()
    with Pool(10) as pool:
        for f,out,ex,t,n,*rest in pool.imap_unordered(scan, files, chunksize=20):
            tot.update(out); T+=t; N+=n
            if rest: pn.update(rest[0])
            if n: laws.append((n,t,Path(f).name,ex))
    print("articles under MainProvision via iter:",T,"nested (parent not structural):",N,"laws affected:",len(laws))
    for k,v in tot.most_common(15): print(v,k)
    for x in sorted(laws,reverse=True)[:12]: print(x)
    print("non-digit Paragraph Num:", pn.most_common(10))
