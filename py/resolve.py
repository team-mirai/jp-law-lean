import json
import glob
import re
import collections
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from extract import Node, resolve_in_tree

ROOT = Path(__file__).resolve().parent.parent
EX = ROOT / "data" / "extracted"


def load_tree(tj):
    arts = []
    for a in tj:
        n = Node(tuple(a["lo"]), tuple(a["hi"]), "article", a.get("title", ""))
        n.deleted = a["del"]
        for p in a["p"]:
            pn = Node((p["lo"],), (p["hi"],), "paragraph")
            pn.deleted = p["del"]
            for i in p["i"]:
                inode = Node(tuple(i["lo"]), tuple(i["hi"]), "item")
                inode.deleted = i["del"]
                pn.children.append(inode)
            n.children.append(pn)
        arts.append(n)
    return arts


def parse_key(k):
    a, p, i = k.split("/")
    return (tuple(int(x) for x in a.split("_")), int(p) if p else None, tuple(int(x) for x in i.split("_")) if i else None)


BAD = {"missing_article", "missing_paragraph", "missing_item", "deleted_article", "deleted_paragraph", "deleted_item"}
KATA = str.maketrans({chr(c): chr(c - 0x60) for c in range(0x30A1, 0x30F7)})


def norm_title(t):
    return re.sub(r"[\s　]", "", t)


def loose(t):
    t = norm_title(t).translate(KATA)
    t = re.sub(r"[のびにへヘ・、]", "", t)
    return t.replace("及", "及").replace("ヶ", "ケ")


OK = ("ok", "ok_ambiguous")


def resolve_ref(r, src, tree_of, suppl_extract):
    if r["status"] == "pending_external":
        tgt = r["law"]
        suppl = bool(r.get("suppl"))
        if tgt.startswith("LN:"):
            r["status"] = "law_not_in_force_dataset"
        elif tree_of(tgt, False) is None:
            r["status"] = "law_unknown"
        elif suppl and suppl_extract(tgt):
            r["status"] = "suppl_extract_skip"
        else:
            tree = tree_of(tgt, suppl)
            r["status"] = resolve_in_tree(tree, parse_key(r["target"])) if tree else "no_tree"
    if r["status"] in BAD:
        for law, k in r.get("alts") or []:
            target_law = src if law == "internal" else law
            if not target_law or target_law.startswith("LN:"):
                continue
            tree = tree_of(target_law, bool(r.get("suppl")))
            if tree and resolve_in_tree(tree, parse_key(k)) in OK:
                r["status_primary"] = r["status"]
                r["status"] = "ok_alt"
                r["alt_used"] = [law, k]
                break
    return r["status"]


def main():
    laws = {}
    for f in glob.glob(str(EX / "*.json")):
        d = json.load(open(f))
        laws[d["law_id"]] = d
    trees = {(lid, False): load_tree(d["tree"]) for lid, d in laws.items()}
    trees.update({(lid, True): load_tree(d["suppl_tree"]) for lid, d in laws.items()})
    tree_of = lambda law, suppl: trees.get((law, suppl))
    suppl_extract = lambda law: laws[law].get("suppl_extract", False)
    stats = collections.Counter()
    mis_titles = []
    for lid, d in laws.items():
        for r in d["refs"]:
            pending = r["status"] == "pending_external"
            st = resolve_ref(r, lid, tree_of, suppl_extract)
            if pending:
                stats[r.get("status_primary", st)] += 1
            if st == "ok_alt":
                stats["rescued_by_alt"] += 1
        for c in d.get("citations", []):
            if not c["law"] or c["law"] not in laws:
                continue
            title = norm_title(laws[c["law"]]["title"])
            name = norm_title(c["name"])
            if name.endswith(title) or loose(name).endswith(loose(title)):
                continue
            if re.match(r"(明治|大正|昭和|平成|令和)", title):
                continue
            tail = re.split(r"[、]", name)[-1]
            if len(tail) >= 4 and (title.endswith(tail) or loose(title).endswith(loose(tail))):
                continue
            if re.search(r"(改正前|廃止前|旧|失効前|改正後|による改正|この政令|この法律)", name):
                continue
            mis_titles.append({"law_id": lid, "title": d["title"], "cited_name": c["name"], "lawnum": c["lawnum"],
                               "target_law": c["law"], "target_title": title, "loc": c["loc"], "ctx": c["ctx"]})
    for lid, d in laws.items():
        (EX / f"{lid}.json").write_text(json.dumps(d, ensure_ascii=False))
    (ROOT / "data" / "mis_titles.json").write_text(json.dumps(mis_titles, ensure_ascii=False, indent=0))
    print(stats)
    print("citation name mismatches", len(mis_titles))


if __name__ == "__main__":
    main()
