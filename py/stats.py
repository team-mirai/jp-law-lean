import json,collections,glob,random,sys
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
c=collections.Counter(); bylaw=collections.Counter(); samples=collections.defaultdict(list); nrefs=0
for f in glob.glob('data/extracted/*.json'):
    d=json.load(open(f))
    for r in d['refs']:
        c[(r['kind'],r['status'])]+=1; nrefs+=1
        if r['status'] not in ('ok','pending_external','pending_appdx','ok_ambiguous'):
            bylaw[(d['title'][:30],r['kind'],r['status'])]+=1
            samples[(r['kind'],r['status'])].append((d['title'][:18],r['raw'],r['target'],r.get('implicit'),r['ctx']))
print('refs',nrefs)
for k,v in sorted(c.items(), key=lambda x:-x[1]): print(' ',k,v)
print('--- top laws')
for k,v in bylaw.most_common(15): print(v,k)
for st in sorted(samples, key=lambda k:-len(samples[k]))[:6]:
    print('==',st, len(samples[st]))
    for x in random.sample(samples[st],min(8,len(samples[st]))): print('  ',x)
