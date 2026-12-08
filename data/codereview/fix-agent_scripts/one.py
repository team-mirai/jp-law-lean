import sys, json
R="."
sys.path.insert(0, R+"/py")
import lint as L
cur={l.split("_")[0]: l.strip() for l in open(R+"/data/current.txt") if l.strip()}
def run(lid):
    res, issues = L.lint(R+"/data/xml/"+cur[lid])
    return res
if __name__ == "__main__":
    lid=sys.argv[1]; art=sys.argv[2] if len(sys.argv)>2 else None; pat=sys.argv[3] if len(sys.argv)>3 else ""
    res=run(lid)
    for r in res["refs"]:
        if (art is None or r["loc"]["art"]==art) and pat in r["ctx"]:
            print(r["loc"]["art"], r["loc"]["para"], r["loc"]["item"], r["raw"], r["kind"], r.get("law"), r["target"], r["status"], r.get("alts"), r.get("alt_used"))
