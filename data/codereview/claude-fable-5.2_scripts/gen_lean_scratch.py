import json
import glob
import collections
import shutil
from pathlib import Path

ROOT = Path('<scratch>/review_fable/regen')
EX = Path('data/extracted')
LEAN = ROOT / "lean" / "JpLaw"
DATA_PER_MODULE = 120
SRC_PER_MODULE = 60
CHUNK = 400

OK = {"ok", "ok_ambiguous"}
BAD = {"missing_article": "missingArticle", "deleted_article": "deletedArticle", "missing_paragraph": "missingPara",
       "deleted_paragraph": "deletedPara", "missing_item": "missingItem", "deleted_item": "deletedItem"}
TREE_KINDS = {"internal": "main", "suppl_to_main": "main", "external": "main", "suppl_internal": "suppl", "suppl_local": "suppl-self"}


def lst(xs):
    return "[" + ",".join(str(x) for x in xs) + "]"


def art_term(a):
    paras = ",".join(
        f"⟨{p['lo']},{p['hi']},{'true' if p['del'] else 'false'},[" +
        ",".join(f"⟨{lst(i['lo'])},{lst(i['hi'])},{'true' if i['del'] else 'false'}⟩" for i in p["i"]) + "]⟩"
        for p in a["p"])
    return f"⟨{lst(a['lo'])},{lst(a['hi'])},{'true' if a['del'] else 'false'},[{paras}]⟩"


def tree_defs(name, tree):
    out = []
    parts = []
    for k in range(0, max(len(tree), 1), CHUNK):
        pn = f"{name}_{k // CHUNK}"
        body = ",\n  ".join(art_term(a) for a in tree[k:k + CHUNK])
        out.append(f"def {pn} : Tree := [{body}]")
        parts.append(pn)
    out.append(f"def {name} : Tree := " + " ++ ".join(parts))
    return "\n".join(out)


def key_term(k):
    a, p, i = k.split("/")
    art = "[" + ",".join(a.split("_")) + "]"
    para = f"some {p}" if p else "none"
    item = ("some [" + ",".join(i.split("_")) + "]") if i else "none"
    return f"⟨{art}, {para}, {item}⟩"


def key_str(k):
    a, p, i = k.split("/")
    return f"{a.replace('_', '.')}|{p}|{i.replace('_', '.')}"


def tname(lid, which):
    return ("T_" if which == "main" else "S_") + lid


def main():
    laws = {}
    for f in sorted(glob.glob(str(EX / "*.json"))):
        d = json.load(open(f))
        laws[d["law_id"]] = d
    ids = sorted(laws)
    need_suppl = set()
    groups = {}
    fails = []
    noante = []
    for lid in ids:
        d = laws[lid]
        g = collections.defaultdict(list)
        for r in d["refs"]:
            kind = r["kind"]
            st = r["status"]
            if kind not in TREE_KINDS:
                if kind == "relative" and st == "no_antecedent":
                    noante.append((lid, r))
                continue
            if st == "ok_alt":
                law, k = r["alt_used"]
                law = lid if law == "internal" else law
                which = "suppl" if r.get("suppl") else "main"
                g[(law, which)].append(k)
                if which == "suppl":
                    need_suppl.add(law)
                continue
            if kind == "suppl_local":
                continue
            law = r.get("law") if kind == "external" else lid
            which = "suppl" if (kind == "suppl_internal" or (kind == "external" and r.get("suppl"))) else "main"
            if st in OK:
                g[(law, which)].append(r["target"])
            elif st in BAD:
                fails.append((lid, law, which, r))
            if which == "suppl" and (st in OK or st in BAD):
                need_suppl.add(law)
        groups[lid] = g
    for (_, law, which, _) in fails:
        if which == "suppl":
            need_suppl.add(law)

    if (LEAN / "Data").exists():
        shutil.rmtree(LEAN / "Data")
    if (LEAN / "Check").exists():
        shutil.rmtree(LEAN / "Check")
    (LEAN / "Data").mkdir(parents=True)
    (LEAN / "Check").mkdir(parents=True)

    data_mod = {}
    data_modules = []
    for mi in range(0, len(ids), DATA_PER_MODULE):
        mname = f"D{mi // DATA_PER_MODULE:03d}"
        data_modules.append(mname)
        lines = ["import JpLaw.Basic", "set_option maxRecDepth 200000", "namespace JpLaw", ""]
        for lid in ids[mi:mi + DATA_PER_MODULE]:
            data_mod[lid] = mname
            lines.append(f"/-- {laws[lid]['title']} ({laws[lid]['lawnum']}) -/")
            lines.append(tree_defs(tname(lid, "main"), laws[lid]["tree"]))
            if lid in need_suppl:
                lines.append(tree_defs(tname(lid, "suppl"), laws[lid].get("suppl_tree") or []))
            lines.append("")
        lines.append("end JpLaw")
        (LEAN / "Data" / f"{mname}.lean").write_text("\n".join(lines))

    fails_by_src = collections.defaultdict(list)
    for f in fails:
        fails_by_src[f[0]].append(f)
    noante_by_src = collections.defaultdict(list)
    for lid, r in noante:
        noante_by_src[lid].append(r)

    index = {"positive": {}, "negative": [], "noante": []}
    check_modules = []
    total_pos = 0
    for mi in range(0, len(ids), SRC_PER_MODULE):
        mname = f"C{mi // SRC_PER_MODULE:03d}"
        check_modules.append(mname)
        src_ids = ids[mi:mi + SRC_PER_MODULE]
        deps = set()
        body = []
        for lid in src_ids:
            g = groups[lid]
            pairs = []
            npos = 0
            for (law, which), keys in sorted(g.items()):
                if law not in laws:
                    continue
                deps.add(data_mod[law])
                keys = sorted(set(keys))
                npos += len(keys)
                pairs.append(f"({tname(law, which)}, \"{';'.join(key_str(k) for k in keys)}\")")
            if pairs:
                total_pos += npos
                index["positive"][lid] = npos
                body.append(f"/-- {laws[lid]['title']}: {npos} distinct references resolve -/")
                body.append(f"theorem refs_ok_{lid} : checkGroupsT [{', '.join(pairs)}] = true := by native_decide")
            seen = set()
            for (_, law, which, r) in fails_by_src.get(lid, []):
                if law not in laws:
                    continue
                sig = (law, which, r["target"], r["status"])
                if sig in seen:
                    continue
                seen.add(sig)
                deps.add(data_mod[law])
                n = len(index["negative"])
                thm = f"fail_{lid}_{n}"
                index["negative"].append({"thm": thm, "module": mname, "src": lid, "tgt": law, "which": which,
                                          "target": r["target"], "status": r["status"], "raw": r["raw"], "ctx": r["ctx"],
                                          "loc": r["loc"], "kind": r["kind"]})
                body.append(f"/-- {laws[lid]['title']} {r['loc']['art']}条{r['loc']['para']}項: 「{r['raw']}」 → {laws[law]['title']} -/")
                body.append(f"theorem {thm} : resolve {tname(law, which)} {key_term(r['target'])} = .{BAD[r['status']]} := by decide +kernel")
            for r in noante_by_src.get(lid, []):
                deps.add(data_mod[lid])
                rel = r["rel"]
                art = r["loc"]["art"]
                if r["loc"]["scope"] != "main" or art == "-":
                    continue
                ak = "[" + ",".join(art.split("_")) + "]"
                n = len(index["noante"])
                thm = f"noante_{lid}_{n}"
                tgt = r["target"]
                if tgt.endswith("-paragraph") and tgt.startswith("prev"):
                    need = int(tgt.split("-")[1])
                    stmt = f"((paraIndex T_{lid} {ak} {r['loc']['para']}).getD 1000) < {need}"
                elif tgt.endswith("-article") and tgt.startswith("prev"):
                    need = int(tgt.split("-")[1])
                    stmt = f"((artIndex T_{lid} {ak}).getD 1000) < {need}"
                elif tgt == "next-article":
                    stmt = f"(artIndex T_{lid} {ak}).getD 0 + 1 = T_{lid}.length"
                elif tgt == "next-paragraph":
                    stmt = f"((findArt T_{lid} {ak}).map (fun a => a.paras.length)).getD 0 = (paraIndex T_{lid} {ak} {r['loc']['para']}).getD 1000 + 1"
                else:
                    continue
                index["noante"].append({"thm": thm, "module": mname, "src": lid, "rel": rel, "loc": r["loc"], "ctx": r["ctx"], "target": tgt})
                body.append(f"/-- {laws[lid]['title']} {art}条{r['loc']['para']}項: 「{rel}」に先行する条項が無い -/")
                body.append(f"theorem {thm} : {stmt} := by decide +kernel")
        lines = ["import JpLaw.Basic"] + [f"import JpLaw.Data.{d}" for d in sorted(deps)] + \
                ["set_option maxRecDepth 200000", "set_option maxHeartbeats 0", "namespace JpLaw", ""] + body + ["", "end JpLaw"]
        (LEAN / "Check" / f"{mname}.lean").write_text("\n".join(lines))

    (ROOT / "lean" / "JpLaw.lean").write_text("\n".join(["import JpLaw.Basic"] + [f"import JpLaw.Check.{c}" for c in check_modules]))
    (ROOT / "data" / "lean_index.json").write_text(json.dumps(index, ensure_ascii=False))
    print("data modules", len(data_modules), "check modules", len(check_modules))
    print("positive distinct refs", total_pos, "negative theorems", len(index["negative"]), "noante", len(index["noante"]))


if __name__ == "__main__":
    main()
