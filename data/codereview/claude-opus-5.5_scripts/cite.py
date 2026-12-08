import sys, re, collections
sys.path.insert(0,'.'); sys.path.insert(0,'py')
from load import load
from resolve import norm_title, loose
laws=load()
SUP=re.compile(r"(改正前|廃止前|旧|失効前|改正後|による改正|この政令|この法律)")
sup=[]; flagged=0
for lid,d in laws.items():
    for c in d.get('citations',[]):
        if not c['law'] or c['law'] not in laws: continue
        title=norm_title(laws[c['law']]['title']); name=norm_title(c['name'])
        if name.endswith(title) or loose(name).endswith(loose(title)): continue
        if re.match(r"(明治|大正|昭和|平成|令和)", title): continue
        tail=re.split(r"[、]", name)[-1]
        if len(tail)>=4 and (title.endswith(tail) or loose(title).endswith(loose(tail))): continue
        m=SUP.search(name)
        if m:
            # distance from the marker to the end of name
            sup.append((len(name)-m.end(), m.group(0), lid, c['name'][-45:], title))
            continue
        flagged+=1
print('flagged',flagged,'suppressed by context regex',len(sup))
far=[s for s in sup if s[0]>=15 and s[1] not in('改正前','廃止前','失効前','改正後','による改正')]
print('suppressed where marker is >=15 chars before the cited name end:',len(far), collections.Counter(s[1] for s in far))
for s in far[:15]: print(s)
