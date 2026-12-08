import sys, re, glob, collections
sys.path.insert(0,'.')
from load import load, ROOT
laws=load()
OK={"ok","ok_ambiguous"}
TK={"internal","suppl_to_main","external","suppl_internal","suppl_local"}
exp=collections.defaultdict(set)
for lid,d in laws.items():
    for r in d['refs']:
        k=r['kind']; st=r['status']
        if k not in TK: continue
        if st=='ok_alt':
            law,key=r['alt_used']; law=lid if law=='internal' else law
            w='S_' if r.get('suppl') else 'T_'
            exp[lid].add((w+law,key)); continue
        if k=='suppl_local': continue
        law=r.get('law') if k=='external' else lid
        w='S_' if (k=='suppl_internal' or (k=='external' and r.get('suppl'))) else 'T_'
        if st in OK: exp[lid].add((w+law,key:=r['target']))
got=collections.defaultdict(set)
pat=re.compile(r'theorem refs_ok_(\S+) : checkGroupsT \[(.*)\] = true')
pp=re.compile(r'\(([TS]_\S+?), "([^"]*)"\)')
for f in glob.glob(ROOT+'/lean/JpLaw/Check/*.lean'):
    for line in open(f):
        m=pat.match(line)
        if not m: continue
        for t,ks in pp.findall(m.group(2)):
            for k in ks.split(';'):
                a,p,i=k.split('|')
                got[m.group(1)].add((t,a.replace('.','_')+'/'+p+'/'+i.replace('.','_')))
E=sum(len(v) for v in exp.values()); G=sum(len(v) for v in got.values())
print('expected',E,'got',G)
diff=[(l,x) for l in exp for x in exp[l]-got.get(l,set())]
extra=[(l,x) for l in got for x in got[l]-exp.get(l,set())]
print('missing in lean',len(diff), diff[:5]); print('extra in lean',len(extra),extra[:5])
