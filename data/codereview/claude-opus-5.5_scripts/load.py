import json, glob, pickle, os
ROOT='.'
P='<scratch>/review_opus/laws.pkl'
def load():
    if os.path.exists(P): return pickle.load(open(P,'rb'))
    laws={}
    for f in sorted(glob.glob(ROOT+'/data/extracted/*.json')):
        d=json.load(open(f)); laws[d['law_id']]=d
    pickle.dump(laws,open(P,'wb'),protocol=5)
    return laws
