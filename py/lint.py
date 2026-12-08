import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import extract as E
import textchecks as TC
from future import resolves_in_future
from resolve import load_tree, resolve_ref

ROOT = Path(__file__).resolve().parent.parent
BAD = {"missing_article", "missing_paragraph", "missing_item", "deleted_article", "deleted_paragraph", "deleted_item"}
CHECKED_KINDS = ("internal", "external", "suppl_internal", "suppl_to_main", "suppl_local")
_LAWS = {}
_INDEX = None


def index():
    global _INDEX
    if _INDEX is None:
        d = json.load(open(ROOT / "data" / "index.json"))
        _INDEX = (d["titles"], d["lawnums"])
    return _INDEX


def stored_law(law_id):
    if law_id not in _LAWS:
        f = ROOT / "data" / "extracted" / f"{law_id}.json"
        if not f.exists():
            _LAWS[law_id] = None
        else:
            d = json.load(open(f))
            _LAWS[law_id] = {False: load_tree(d["tree"]), True: load_tree(d["suppl_tree"]),
                             "suppl_extract": d.get("suppl_extract", False)}
    return _LAWS[law_id]


def lint(xml_path):
    titles, lawnums = index()
    res = E.process_law((str(xml_path), (titles, lawnums)))
    own = {False: load_tree(res["tree"]), True: load_tree(res["suppl_tree"]), "suppl_extract": res.get("suppl_extract", False)}
    law_of = lambda law: own if law == res["law_id"] else stored_law(law)
    tree_of = lambda law, suppl: None if law_of(law) is None else law_of(law)[suppl]
    suppl_extract = lambda law: law_of(law)["suppl_extract"]
    issues = []
    for r in res["refs"]:
        if r["kind"] == "external" and r["law"].startswith("LN:"):
            issues.append({"type": "law_not_in_force", "ref": r})
            continue
        st = resolve_ref(r, res["law_id"], tree_of, suppl_extract)
        if st in BAD and r["kind"] in CHECKED_KINDS:
            tl = {"external": r.get("law"), "internal": res["law_id"], "suppl_to_main": res["law_id"]}.get(r["kind"])
            future = tl is not None and st.startswith("missing_") and resolves_in_future(tl, r["target"], bool(r.get("suppl")))
            issues.append({"type": "not_yet_in_force" if future else st, "ref": r})
        if r["kind"] == "relative" and st in ("no_antecedent", "deleted_article", "deleted_paragraph", "deleted_item"):
            issues.append({"type": "relative_" + st, "ref": r})
    for t in res.get("text_flags", []):
        issues.append({"type": "missing_dai", "ref": t})
    tc = TC.check(str(xml_path))
    for b in tc["brackets"]:
        issues.append({"type": "bracket", "ref": b})
    for x in tc["repeats"]:
        issues.append({"type": "repeat", "ref": x})
    for s in res["structural"]:
        issues.append({"type": "struct_" + s["kind"], "ref": s})
    return res, issues


def main():
    if len(sys.argv) < 2:
        sys.exit("usage: lint.py LAW_XML")
    res, issues = lint(sys.argv[1])
    info = [i for i in issues if i["type"] == "not_yet_in_force"]
    issues = [i for i in issues if i["type"] != "not_yet_in_force"]
    print(f"# {res['title']} ({res['lawnum']}): 参照 {len(res['refs'])} 件を検査、指摘 {len(issues)} 件（未施行条への参照 {len(info)} 件は除外）")
    for i in issues:
        r = i["ref"]
        loc = r.get("loc", {})
        print(f"- [{i['type']}] {loc.get('art', r.get('art', ''))}条{loc.get('para', r.get('para', ''))}項: 「{r.get('raw', r.get('hit', ''))}」 … {r.get('ctx', r.get('sent', ''))[:90]}")


if __name__ == "__main__":
    main()
