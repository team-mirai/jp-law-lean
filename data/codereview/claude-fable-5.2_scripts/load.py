import json, glob, pickle, collections, sys
R="."
laws={}
for f in glob.glob(R+"/data/extracted/*.json"):
    d=json.load(open(f)); laws[d["law_id"]]=d
pickle.dump(laws, open("laws.pkl","wb"))
c=collections.Counter()
for d in laws.values():
    for r in d["refs"]:
        c[(r["kind"], r["status"])]+=1
print(len(laws), sum(c.values()))
for k,v in sorted(c.items(), key=lambda x:-x[1]): print(k,v)
print("errors", sum(1 for d in laws.values() if "error" in d))
