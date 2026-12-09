import hashlib
import json
import glob
import collections
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EX = ROOT / "data" / "extracted"
LEAN = ROOT / "lean" / "JpLaw"
DATA_PER_MODULE = 120
SRC_PER_MODULE = 60
CHUNK = 400

OK = {"ok", "ok_ambiguous"}
BAD = {"missing_article": "missingArticle", "deleted_article": "deletedArticle", "missing_paragraph": "missingPara",
       "deleted_paragraph": "deletedPara", "missing_item": "missingItem", "deleted_item": "deletedItem"}
TREE_KINDS = {"internal", "suppl_to_main", "external", "suppl_internal", "suppl_local"}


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


def h8(*parts):
    return hashlib.sha1("|".join(str(x) for x in parts).encode()).hexdigest()[:8]


def find_idx(nodes, k):
    return next((n for n, x in enumerate(nodes) if x["lo"] <= k <= x["hi"]), None)


def span(lo, hi):
    if len(lo) == len(hi) and lo[:-1] == hi[:-1]:
        return max(hi[-1] - lo[-1], 0) + 1
    return 1


def noante_claim(tree, tname_, r):
    loc, tgt = r["loc"], r["target"]
    if loc["scope"] != "main":
        return None, "source is in an original supplementary provision, which the Lean trees model only as the first original 附則"
    art = [0] if loc["art"] == "-" else [int(x) for x in loc["art"].split("_")]
    ai = find_idx(tree, art)
    if ai is None:
        return None, "source article not found in the main tree"
    a = tree[ai]
    ak = lst(art)
    pn = loc["para"]
    pi = next((n for n, p in enumerate(a["p"]) if p["lo"] <= pn <= p["hi"]), None)
    if tgt.startswith("prev-"):
        need, unit = int(tgt.split("-")[1]), tgt.split("-")[2]
    else:
        need, unit = None, tgt.split("-")[1]
    if unit == "article":
        if need is None:
            holds, stmt = ai + 1 == len(tree), f"(artIndex {tname_} {ak}).any (fun i => i + 1 == {tname_}.length) = true"
        else:
            holds = sum(span(x["lo"], x["hi"]) for x in tree[:ai]) < need
            stmt = f"(artsBefore {tname_} {ak}).any (fun n => decide (n < {need})) = true"
    else:
        if pi is None:
            return None, "source paragraph not found by number in the main tree"
        paras = a["p"]
        if unit == "paragraph":
            if need is None:
                holds = pi + 1 == len(paras)
                stmt = (f"(paraIndex {tname_} {ak} {pn}).any (fun i => i + 1 == "
                        f"((findArt {tname_} {ak}).map (fun a => a.paras.length)).getD 0) = true")
            else:
                holds = sum(x["hi"] - x["lo"] + 1 for x in paras[:pi]) < need
                stmt = f"(parasBefore {tname_} {ak} {pn}).any (fun n => decide (n < {need})) = true"
        else:
            if not loc.get("item"):
                return None, "item-level reference without a source item number"
            ik = [int(x) for x in loc["item"].split("_")]
            items = paras[pi]["i"]
            ii = find_idx(items, ik)
            if ii is None:
                return None, "source item not found by number in the main tree"
            ikl = lst(ik)
            if need is None:
                holds = ii + 1 == len(items)
                stmt = f"(itemIndex {tname_} {ak} {pn} {ikl}).any (fun i => i + 1 == itemCount {tname_} {ak} {pn}) = true"
            else:
                holds = sum(span(x["lo"], x["hi"]) for x in items[:ii]) < need
                stmt = f"(itemsBefore {tname_} {ak} {pn} {ikl}).any (fun n => decide (n < {need})) = true"
    if not holds:
        return None, "lookup by number disagrees with the source position (duplicate or range numbering)"
    return stmt, None


def pairs_term(g, laws, deps, data_mod):
    pairs, n = [], 0
    for (law, which), keys in sorted(g.items()):
        if law not in laws:
            continue
        deps.add(data_mod[law])
        keys = sorted(set(keys))
        n += len(keys)
        pairs.append(f"({tname(law, which)}, \"{';'.join(key_str(k) for k in keys)}\")")
    return pairs, n


def main():
    laws = {}
    for f in sorted(glob.glob(str(EX / "*.json"))):
        d = json.load(open(f))
        laws[d["law_id"]] = d
    ids = sorted(laws)
    need_suppl = set()
    groups, alt_groups = {}, {}
    fails = []
    noante = []
    for lid in ids:
        d = laws[lid]
        g = collections.defaultdict(list)
        ga = collections.defaultdict(list)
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
                ga[(law, which)].append(k)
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
        alt_groups[lid] = {}
        for lw, keys in ga.items():
            proved = set(g.get(lw, ()))
            rest = [k for k in keys if k not in proved]
            if rest:
                alt_groups[lid][lw] = rest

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

    index = {"positive": {}, "positive_alt": {}, "negative": [], "noante": [], "noante_unproven": []}
    check_modules = []
    total_pos = total_alt = 0
    for mi in range(0, len(ids), SRC_PER_MODULE):
        mname = f"C{mi // SRC_PER_MODULE:03d}"
        check_modules.append(mname)
        src_ids = ids[mi:mi + SRC_PER_MODULE]
        deps = set()
        body = []
        for lid in src_ids:
            pairs, npos = pairs_term(groups[lid], laws, deps, data_mod)
            if pairs:
                total_pos += npos
                index["positive"][lid] = npos
                body.append(f"/-- {laws[lid]['title']}: {npos} distinct references resolve -/")
                body.append(f"theorem refs_ok_{lid} : checkGroupsT [{', '.join(pairs)}] = true := by native_decide")
            pairs, nalt = pairs_term(alt_groups[lid], laws, deps, data_mod)
            if pairs:
                total_alt += nalt
                index["positive_alt"][lid] = nalt
                body.append(f"/-- {laws[lid]['title']}: {nalt} references resolve only under an alternative reading -/")
                body.append(f"theorem alt_ok_{lid} : checkGroupsT [{', '.join(pairs)}] = true := by native_decide")
            names = set()
            neg = {}
            for (_, law, which, r) in fails_by_src.get(lid, []):
                if law not in laws:
                    continue
                thm = f"fail_{lid}_{h8(law, which, r['target'], r['status'])}"
                if thm in neg:
                    if r["loc"] not in neg[thm]["locs"]:
                        neg[thm]["locs"].append(r["loc"])
                    continue
                deps.add(data_mod[law])
                neg[thm] = {"thm": thm, "module": mname, "src": lid, "tgt": law, "which": which,
                            "target": r["target"], "status": r["status"], "raw": r["raw"], "ctx": r["ctx"],
                            "loc": r["loc"], "locs": [r["loc"]], "kind": r["kind"]}
                index["negative"].append(neg[thm])
                body.append(f"/-- {laws[lid]['title']} {r['loc']['art']}条{r['loc']['para']}項: 「{r['raw']}」 → {laws[law]['title']} -/")
                body.append(f"theorem {thm} : resolve {tname(law, which)} {key_term(r['target'])} = .{BAD[r['status']]} := by decide +kernel")
            for r in noante_by_src.get(lid, []):
                entry = {"src": lid, "rel": r["rel"], "loc": r["loc"], "ctx": r["ctx"], "target": r["target"]}
                stmt, why = noante_claim(laws[lid]["tree"], tname(lid, "main"), r)
                if stmt is None:
                    index["noante_unproven"].append({**entry, "reason": why})
                    continue
                loc = r["loc"]
                thm = f"noante_{lid}_{h8(loc['art'], loc['para'], loc.get('item'), loc.get('unit'), r['rel'], r['target'])}"
                if thm in names:
                    continue
                names.add(thm)
                deps.add(data_mod[lid])
                index["noante"].append({"thm": thm, "module": mname, **entry})
                body.append(f"/-- {laws[lid]['title']} {loc['art']}条{loc['para']}項: 「{r['rel']}」に対応する条項が無い -/")
                body.append(f"theorem {thm} : {stmt} := by decide +kernel")
        lines = ["import JpLaw.Basic"] + [f"import JpLaw.Data.{d}" for d in sorted(deps)] + \
                ["set_option maxRecDepth 200000", "set_option maxHeartbeats 0", "namespace JpLaw", ""] + body + ["", "end JpLaw"]
        (LEAN / "Check" / f"{mname}.lean").write_text("\n".join(lines))

    (ROOT / "lean" / "JpLaw.lean").write_text("\n".join(["import JpLaw.Basic"] + [f"import JpLaw.Check.{c}" for c in check_modules]))
    (ROOT / "data" / "lean_index.json").write_text(json.dumps(index, ensure_ascii=False))
    print("data modules", len(data_modules), "check modules", len(check_modules))
    print("positive distinct refs", total_pos, "alt-only distinct refs", total_alt, "negative theorems", len(index["negative"]),
          "noante", len(index["noante"]), "noante_unproven", len(index["noante_unproven"]))


if __name__ == "__main__":
    main()
