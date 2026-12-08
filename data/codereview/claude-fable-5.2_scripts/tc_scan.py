import sys, re, collections, xml.etree.ElementTree as ET
from multiprocessing import Pool
R=sys.argv[1]; sys.path.insert(0,R+"/py")
import textchecks as TC, extract as E
files=[R+"/data/xml/"+l.strip() for l in open(R+"/data/current.txt") if l.strip()]
def scan(f):
    root=ET.parse(f).getroot(); main=root.find(".//MainProvision")
    out={"supp":[], "sub_rep":[], "sub_br":0, "chars":collections.Counter(), "law":f.split("/")[-1][:15], "noart_rep":[], "noart_br":0}
    if main is None: return out
    for a,pn,inum,txt,el in TC.units(main):
        out["chars"]["para+item"]+=len(txt)
        for m in TC.REPEAT_RE.finditer(txt):
            win=txt[max(0,m.start()-25):m.end()+25]
            mo=TC.REPEAT_OK.search(win)
            if mo: out["supp"].append((mo.group(0),m.group(0),win))
    for art in main.iter("Article"):
        for sub in art.iter():
            if sub.tag.startswith("Subitem") and sub.tag[-1].isdigit():
                txt=E.sentences_text(sub); out["chars"]["subitem"]+=len(txt)
                o=E.strip_quotes(txt)
                if o.count("（")!=o.count("）") or txt.count("「")!=txt.count("」"): out["sub_br"]+=1
                for m in TC.REPEAT_RE.finditer(txt):
                    win=txt[max(0,m.start()-25):m.end()+25]
                    if not TC.REPEAT_OK.search(win): out["sub_rep"].append((m.group(0),win))
    pm={c:p for p in main.iter() for c in p}
    for p in main.iter("Paragraph"):
        if pm[p].tag!="Article":
            for el in [p]+p.findall("Item"):
                txt=E.sentences_text(el); out["chars"]["noart"]+=len(txt)
                o=E.strip_quotes(txt)
                if o.count("（")!=o.count("）") or txt.count("「")!=txt.count("」"): out["noart_br"]+=1
                for m in TC.REPEAT_RE.finditer(txt):
                    win=txt[max(0,m.start()-25):m.end()+25]
                    if not TC.REPEAT_OK.search(win): out["noart_rep"].append((m.group(0),win))
    return out
if __name__=="__main__":
    supp=collections.Counter(); ex=collections.defaultdict(list); chars=collections.Counter(); sub_rep=[]; sub_br=0; noart_rep=[]; noart_br=0
    with Pool(10) as pool:
        for o in pool.imap_unordered(scan, files, chunksize=20):
            chars.update(o["chars"]); sub_br+=o["sub_br"]; noart_br+=o["noart_br"]
            sub_rep+= [(o["law"],)+x for x in o["sub_rep"]]; noart_rep+=[(o["law"],)+x for x in o["noart_rep"]]
            for okpat,hit,win in o["supp"]:
                supp[(okpat,hit)]+=1
                if len(ex[(okpat,hit)])<6: ex[(okpat,hit)].append((o["law"],win))
    print("chars:",dict(chars))
    print("suppressed by REPEAT_OK (ok-pattern, hit):")
    for k,v in supp.most_common(): print("  ",v,k)
    for k in [k for k in supp if k[0] in ("がが","にに対")]:
        for e in ex[k]: print("    ",k,e)
    print("Subitem units (never text-checked): bracket-mismatch units:",sub_br,"repeat hits:",len(sub_rep))
    for x in sub_rep[:25]: print("   ",x)
    print("article-less main paragraphs (never text-checked): bracket-mismatch:",noart_br,"repeat hits:",len(noart_rep))
    for x in noart_rep[:10]: print("   ",x)
