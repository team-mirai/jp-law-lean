import sys, collections, re, xml.etree.ElementTree as ET
from pathlib import Path
from multiprocessing import Pool
R=sys.argv[1]
sys.path.insert(0,R+"/py")
import extract as E
files=[R+"/data/xml/"+l.strip() for l in open(R+"/data/current.txt") if l.strip()]
def scan(f):
    root=ET.parse(f).getroot()
    main=root.find(".//MainProvision")
    if main is None: return ("nomain",f,0,0,0)
    arts=list(main.iter("Article"))
    direct=main.findall("Paragraph")
    # paragraphs directly under main or under structural containers w/o article
    pm={c:p for p in main.iter() for c in p}
    orphan=[p for p in main.iter("Paragraph") if pm[p].tag!="Article" and pm[p].tag in ("MainProvision","Part","Chapter","Section","Subsection","Division")]
    txt="".join(E.sentences_text(p)+"".join(E.sentences_text(i) for i in p.iter("Item")) for p in orphan)
    nref=len(re.findall(r"第[一二三四五六七八九十百千]+条|前項|次項|前各項|第[一二三四五六七八九十百千]+項|前号", E.strip_quotes(txt)))
    return ("ok",f,len(arts),len(orphan),nref)
if __name__=="__main__":
    c=collections.Counter(); rows=[]
    with Pool(10) as pool:
        for st,f,na,no,nref in pool.imap_unordered(scan, files, chunksize=20):
            c[st]+=1
            if no:
                rows.append((no,nref,na,Path(f).name))
    print(c)
    print("laws with article-less paragraphs in main:",len(rows),"of which with zero Article:",sum(1 for r in rows if r[2]==0))
    print("orphan paragraphs:",sum(r[0] for r in rows),"ref-like tokens in them:",sum(r[1] for r in rows))
    for r in sorted(rows,reverse=True)[:8]: print(r)
