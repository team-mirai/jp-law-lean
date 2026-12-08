import json,collections,glob,sys
files = sys.argv[1:] or sorted(glob.glob('data/extracted/*.json'))
for f in files:
    d=json.load(open(f))
    c=collections.Counter((r['kind'],r.get('status')) for r in d['refs'])
    print(d['title'], d.get('n_articles'), 'refs',len(d['refs']))
    for k,v in sorted(c.items(), key=lambda x:-x[1]): print('   ',k,v)
    print('   structural', collections.Counter(s['kind'] for s in d['structural']))
    bad=[r for r in d['refs'] if r.get('status') not in ('ok','pending_external','ok_ambiguous','pending_appdx')]
    for r in bad[:12]: print('   BAD', r['loc']['scope'][:12], r['loc']['art'], r['loc']['para'], r['loc']['item'], r['raw'], r['kind'], r['status'], r['target'], '|', r['ctx'])
