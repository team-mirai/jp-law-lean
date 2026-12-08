import sys, re
from multiprocessing import Pool
sys.path.insert(0,'py')
import xml.etree.ElementTree as ET
from textchecks import REPEAT_RE, REPEAT_OK
from extract import sentences_text, strip_quotes
ROOT='.'
def f(path):
    root=ET.parse(path).getroot(); main=root.find('.//MainProvision'); out=[]
    if main is None: return out
    for art in main.iter('Article'):
        for sub in art.iter():
            if sub.tag.startswith('Subitem') and sub.tag[-1].isdigit():
                txt=sentences_text(sub)
                if not txt: continue
                o=strip_quotes(txt)
                if o.count('（')!=o.count('）') or txt.count('「')!=txt.count('」'): out.append(('bracket',path.split('/')[-1][:15],art.get('Num'),txt[:80]))
                for m in REPEAT_RE.finditer(txt):
                    w=txt[max(0,m.start()-25):m.end()+25]
                    if not REPEAT_OK.search(w): out.append(('repeat',path.split('/')[-1][:15],art.get('Num'),w))
    return out
if __name__=='__main__':
  files=[ROOT+'/data/xml/'+l.strip() for l in open(ROOT+'/data/current.txt') if l.strip()]
  with Pool(10) as p: res=[x for r in p.map(f,files,chunksize=20) for x in r]
  import collections; print(collections.Counter(r[0] for r in res))
  for r in res:
    if r[0]=='bracket' or not re.search(r"(まで|から).{0,6}でで|でで(ない|なけ|ある|あつ|あっ|終了|ん)|のの(ど|れん|ぞ|り|こ)|おのおの|ととも", r[3]): print(r)
