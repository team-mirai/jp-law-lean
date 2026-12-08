"""系統の Lean データと定理を lean/JpLaw/Pilot/<系統名>/ に生成する。

    python3 py/pilot/gen_lean.py appi

入力: units.json (文言)、抽出結果の参照、faults.json (確定した誤り)、reading.json (規範)。
Lean の判定 (`holdsAt`、`parseRef`、`occursAt` など) を Python にも写してあり、通らないはずの定理は出さない。
出さなかったものは理由を付けて lean_index.json に残す。
"""
import json
import re
import shutil
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import family as F  # noqa: E402
from checks import build_index, unit_of_loc, find_offset, ABOLISHED, paren_ok  # noqa: E402

LEAN = F.ROOT / "lean" / "JpLaw" / "Pilot"
REF_KINDS = {"internal", "external", "suppl_to_main", "suppl_internal"}
ST = {"ok": "ok", "ok_ambiguous": "ambiguous", "missing_article": "missingArticle", "deleted_article": "deletedArticle",
      "missing_paragraph": "missingPara", "deleted_paragraph": "deletedPara", "missing_item": "missingItem",
      "deleted_item": "deletedItem"}
ERA = {"明治": "meiji", "大正": "taisho", "昭和": "showa", "平成": "heisei", "令和": "reiwa"}
REFS_PER_THM = 100
NORMS_PER_THM = 150
UNITS_PER_DEF = 200


# ---- Lean の判定を写したもの ----

def lex_le(a, b):
    for x, y in zip(a, b):
        if x < y:
            return True
        if x > y:
            return False
    return len(a) <= len(b)


def covers(lo, hi, k):
    return lex_le(lo, k) and lex_le(k, hi)


def parse_key(k):
    a, p, i = k.split("/")
    return ([int(x) for x in a.split("_")], int(p) if p else None, [int(x) for x in i.split("_")] if i else None)


def find_pos(tree, key):
    """`holdsAt` が通る位置を探す。無ければ None"""
    art, pn, ik = key
    for ai, a in enumerate(tree):
        if not covers(a["lo"], a["hi"], art) or a["del"]:
            continue
        if pn is None and ik is None:
            return (ai, None, None)
        for pi, p in enumerate(a["p"]):
            if p["del"] or (pn is not None and not (p["lo"] <= pn <= p["hi"])):
                continue
            if ik is None:
                return (ai, pi, None)
            for ii, it in enumerate(p["i"]):
                if covers(it["lo"], it["hi"], ik) and not it["del"]:
                    return (ai, pi, ii)
    return None


KD = {"〇": 0, "一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6, "七": 7, "八": 8, "九": 9}
KU = {"十": 10, "百": 100, "千": 1000}


def kanji_val(cs):
    tot = cur = 0
    for c in cs:
        if c in KD:
            cur = cur * 10 + KD[c]
        elif c in KU:
            tot += (cur or 1) * KU[c]
            cur = 0
    return tot + cur


def is_kn(c):
    return c in KD or c in KU


def take_num(s, i):
    j = i
    while j < len(s) and is_kn(s[j]):
        j += 1
    return s[i:j], j


def branches(s, i):
    bs = []
    while i < len(s) and s[i] == "の":
        ds, j = take_num(s, i + 1)
        if not ds:
            break
        bs.append(kanji_val(ds))
        i = j
    return bs, i


def parse_ref(s):
    art = para = item = None
    i = 0
    while i < len(s):
        if s[i] != "第":
            i += 1
            continue
        ds, j = take_num(s, i + 1)
        if not ds:
            i += 1
            continue
        n = kanji_val(ds)
        c = s[j] if j < len(s) else ""
        if c == "条":
            bs, i = branches(s, j + 1)
            art = [n] + bs
        elif c == "項":
            para, i = n, j + 1
        elif c == "号":
            bs, i = branches(s, j + 1)
            item = [n] + bs
        else:
            i = j
    return art, para, item


def agrees(raw, key):
    a, p, i = parse_ref(raw)
    return (a is None or a == key[0]) and (p is None or p == key[1]) and (i is None or i == key[2])


def resolve(tree, key):
    art, pn, ik = key
    a = next((x for x in tree if covers(x["lo"], x["hi"], art)), None)
    if a is None:
        return "missing_article"
    if a["del"]:
        return "deleted_article"
    if pn is None and ik is None:
        return "ok"
    if pn is not None:
        p = next((x for x in a["p"] if x["lo"] <= pn <= x["hi"]), None)
        if p is None:
            return "missing_paragraph"
        if p["del"]:
            return "deleted_paragraph"
        if ik is None:
            return "ok"
        it = next((x for x in p["i"] if covers(x["lo"], x["hi"], ik)), None)
        return "missing_item" if it is None else ("deleted_item" if it["del"] else "ok")
    if not a["p"]:
        return "missing_paragraph"
    p, rest = a["p"][0], a["p"][1:]
    it = next((x for x in p["i"] if covers(x["lo"], x["hi"], ik)), None)
    if it is not None:
        return "deleted_item" if it["del"] else "ok"
    if not rest:
        return "missing_item"
    found = [next((x for x in pp["i"] if covers(x["lo"], x["hi"], ik)), None) for pp in rest]
    if any(x is not None and not x["del"] for x in found):
        return "ok_ambiguous"
    return "deleted_item" if any(x is not None for x in found) else "missing_item"


# ---- Lean の項 ----

def lst(xs):
    return "[" + ",".join(str(x) for x in xs) + "]"


def s_lit(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def cl(s):
    """文字のリストの項。カーネルでは String より速く評価できる"""
    return "[" + ",".join("'" + c.replace("\\", "\\\\").replace("'", "\\'") + "'" for c in s) + "]"


def b(x):
    return "true" if x else "false"


def art_term(a):
    paras = ",".join(
        f"⟨{p['lo']},{p['hi']},{b(p['del'])},[" + ",".join(f"⟨{lst(i['lo'])},{lst(i['hi'])},{b(i['del'])}⟩" for i in p["i"]) + "]⟩"
        for p in a["p"])
    return f"⟨{lst(a['lo'])},{lst(a['hi'])},{b(a['del'])},[{paras}]⟩"


def key_term(k):
    a, p, i = k
    return f"⟨{lst(a)}, {'some ' + str(p) if p is not None else 'none'}, {'some ' + lst(i) if i is not None else 'none'}⟩"


def pos_term(p):
    ai, pi, ii = p
    return f"⟨{ai}, {'some ' + str(pi) if pi is not None else 'none'}, {'some ' + str(ii) if ii is not None else 'none'}⟩"


def tname(lid, which):
    return ("T_" if which == "main" else "S_") + lid


def tree_of(lid, which):
    e = F.extracted(lid)
    return e["tree"] if which == "main" else (e.get("suppl_tree") or [])


def date_term(d):
    return f"⟨{d[0]}, {d[1]}, {d[2]}⟩"


def abolished_term(a):
    excl = ", ".join(f"({cl(e)}, {j})" for e, j in a["excl"])
    return (f"{{ name := {cl(a['name'])}, abolished := {date_term(a['abolished'])}, "
            f"successor := {s_lit(a['successor'])}, excl := [{excl}] }}")


# ---- 生成 ----

def ref_list(fam, units):
    idx = build_index(units)
    refs, target_only, skipped = [], [], []
    seen = set()
    for lid in F.members(fam):
        for ri, r in enumerate(F.extracted(lid)["refs"]):
            if r["status"] == "ok_alt":
                law, k = r["alt_used"]
                law = lid if law == "internal" else law
                which = "suppl" if r.get("suppl") else "main"
            elif r["kind"] in REF_KINDS and r["status"] in ("ok", "ok_ambiguous"):
                law = r.get("law") if r["kind"] == "external" else lid
                which = "suppl" if (r["kind"] == "suppl_internal" or (r["kind"] == "external" and r.get("suppl"))) else "main"
                k = r["target"]
            else:
                continue
            if r["kind"] == "suppl_local":
                continue
            key = parse_key(k)
            pos = find_pos(tree_of(law, which), key)
            if pos is None:
                skipped.append({"law": lid, "ref": ri, "reason": "位置が見つからない"})
                continue
            u = unit_of_loc(idx, lid, r["loc"])
            off = find_offset(units[u]["text"], r["raw"], r["ctx"]) if u is not None else None
            rec = {"law": lid, "ref": ri, "u": u, "off": off, "raw": r["raw"], "tgt": law, "which": which, "key": key,
                   "pos": pos, "status": r["status"]}
            sig = (u, off, r["raw"], law, which, k)
            if sig in seen:
                continue
            seen.add(sig)
            if u is not None and off is not None and agrees(r["raw"], key):
                refs.append(rec)
            else:
                rec["why"] = "区分が見つからない" if u is None else ("文字列が原文に無い" if off is None else "文字列の番号と抽出の番号が食い違う")
                target_only.append(rec)
    return refs, target_only, skipped


def fault_term(f, units):
    ev = f["evidence"]
    k = ev["kind"]
    if k == "brokenRef":
        return (f".brokenRef {ev['u']} {ev['off']} {cl(ev['raw'])} {tname(ev['tgt'], ev['which'])} "
                f"{key_term(ev['key'])} .{ST[ev['status']]}")
    if k == "bracket":
        return f".bracket {ev['u']}"
    if k == "itemGap":
        ai, pi, ii = ev["pos"]
        return f".itemGap {tname(f['law'], 'main')} {ai} {pi} {ii}"
    if k == "staleName":
        return f".staleName {ev['u']} {ev['off']} abolished_{ev['abolished']}"
    if k == "expired":
        return f".expired {ev['u']} {ev['off']} .{ERA[ev['era']]} {ev['y']} {ev['m']} {ev['d']}"
    if k == "reading":
        return f".reading .{ev['category']} {ev['u']} {ev['off']} {cl(ev['quote'])}"
    raise ValueError(k)


def check_fault_py(f, units):
    ev = f["evidence"]
    k = ev["kind"]
    if k in ("brokenRef", "staleName", "expired", "reading"):
        t = units[ev["u"]]["text"]
    if k == "brokenRef":
        st = resolve(tree_of(ev["tgt"], ev["which"]), ev["key"])
        return t.startswith(ev["raw"], ev["off"]) and agrees(ev["raw"], ev["key"]) and st == ev["status"] and st not in ("ok", "ok_ambiguous")
    if k == "bracket":
        return bool(units[ev["u"]]["text"]) and not paren_ok(units[ev["u"]]["text"])
    if k == "itemGap":
        return True
    if k == "staleName":
        return t.startswith(ABOLISHED[ev["abolished"]]["name"], ev["off"])
    if k == "expired":
        return True
    if k == "reading":
        return bool(ev["quote"]) and t.startswith(ev["quote"], ev["off"])
    return False


def chunked_defs(name, typ, terms, per):
    out, parts = [], []
    for i in range(0, max(len(terms), 1), per):
        pn = f"{name}_{i // per}"
        out.append(f"def {pn} : List {typ} := [\n  " + ",\n  ".join(terms[i:i + per]) + "]")
        parts.append(pn)
    out.append(f"def {name} : List {typ} := " + " ++ ".join(parts))
    return out, parts


def main():
    fam = F.arg_family()
    d = F.out_dir(fam)
    mod = fam.capitalize()
    units = json.loads((d / "units.json").read_text())
    faults = json.loads((d / "faults.json").read_text()) if (d / "faults.json").exists() else []
    reading = json.loads((d / "reading.json").read_text()) if (d / "reading.json").exists() else {"norms": []}
    out = LEAN / mod
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    hdr = ["import JpLaw.Pilot.Kernel"]
    opts = ["set_option maxRecDepth 100000", "set_option maxHeartbeats 0", "namespace JpLaw.Pilot." + mod,
            "open JpLaw JpLaw.Pilot", ""]

    refs, target_only, skipped = ref_list(fam, units)
    faults = [f for f in faults if check_fault_py(f, units) or print("Lean で通らない誤りを外した", f["id"])]
    trees = {(r["tgt"], r["which"]) for r in refs + target_only}
    trees |= {(f["evidence"]["tgt"], f["evidence"]["which"]) for f in faults if f["evidence"]["kind"] == "brokenRef"}
    trees |= {(f["law"], "main") for f in faults if f["evidence"]["kind"] == "itemGap"}

    # 木
    lines = hdr + opts
    for lid, which in sorted(trees):
        t = tree_of(lid, which)
        lines.append(f"/-- {F.titles().get(lid, lid)} ({'本則' if which == 'main' else '原始附則'}) -/")
        parts = []
        for i in range(0, max(len(t), 1), 300):
            pn = f"{tname(lid, which)}_{i // 300}"
            lines.append(f"def {pn} : Tree := [" + ",\n  ".join(art_term(a) for a in t[i:i + 300]) + "]")
            parts.append(pn)
        lines.append(f"def {tname(lid, which)} : Tree := " + " ++ ".join(parts) + "\n")
    lines.append(f"end JpLaw.Pilot.{mod}")
    (out / "Trees.lean").write_text("\n".join(lines))

    # 文言
    lines = hdr + opts
    for n, u in enumerate(units):
        lines.append(f"/-- {u['id']} -/\ndef x_{n} : List Char := {cl(u['text'])}")
    terms = [f"⟨{s_lit(u['id'])}, x_{n}⟩" for n, u in enumerate(units)]
    defs, _ = chunked_defs("units", "TextUnit", terms, UNITS_PER_DEF)
    lines += defs + [f"\ntheorem units_length : units.length = {len(units)} := by decide +kernel", "", f"end JpLaw.Pilot.{mod}"]
    (out / "Text.lean").write_text("\n".join(lines))

    imp = hdr + [f"import JpLaw.Pilot.{mod}.Trees", f"import JpLaw.Pilot.{mod}.Text"]

    # 参照
    lines = imp + opts
    thms = []
    for i in range(0, len(refs), REFS_PER_THM):
        chunk = refs[i:i + REFS_PER_THM]
        body = ",\n  ".join(f"⟨{r['u']}, {r['off']}, {cl(r['raw'])}, {tname(r['tgt'], r['which'])}, {pos_term(r['pos'])}, "
                            f"{key_term(r['key'])}⟩" for r in chunk)
        n = f"refs_{i // REFS_PER_THM:03d}"
        thms.append(n)
        lines.append(f"/-- 参照 {i + 1}〜{i + len(chunk)}: 文字列が原文にあり、番号と食い違わず、参照先が現存する -/")
        lines.append(f"def {n}_data : List Ref := [\n  {body}]")
        lines.append(f"theorem {n} : {n}_data.all (Ref.check units) = true := by decide +kernel\n")
    for i in range(0, len(target_only), REFS_PER_THM):
        chunk = target_only[i:i + REFS_PER_THM]
        body = ",\n  ".join(f"⟨{r['u'] if r['u'] is not None else 0}, 0, {cl(r['raw'])}, {tname(r['tgt'], r['which'])}, "
                            f"{pos_term(r['pos'])}, {key_term(r['key'])}⟩" for r in chunk)
        n = f"targets_{i // REFS_PER_THM:03d}"
        thms.append(n)
        lines.append(f"/-- 文字列と照合できない参照 (前項・同条など): 参照先が現存することだけを確かめる -/")
        lines.append(f"def {n}_data : List Ref := [\n  {body}]")
        lines.append(f"theorem {n} : {n}_data.all Ref.checkTarget = true := by decide +kernel\n")
    lines.append(f"end JpLaw.Pilot.{mod}")
    (out / "Refs.lean").write_text("\n".join(lines))

    # 誤り
    lines = imp + opts
    for i, a in enumerate(ABOLISHED):
        lines.append(f"def abolished_{i} : Abolished := {abolished_term(a)}")
    lines.append("")
    names = []
    for f in faults:
        n = "f_" + f["id"]
        names.append((f["id"], n))
        lines.append(f"/-- {f['id']} [{f['category']}/{f.get('type', '')}] {F.titles()[f['law']]} {f['where']}: {f['summary'][:200]} -/")
        lines.append(f"def {n} : Fault := {fault_term(f, units)}")
        lines.append(f"theorem {n}_ok : {n}.check units = true := by decide +kernel\n")
    lines.append("/-- 確定した誤りの一覧 (ID と値) -/")
    lines.append("def faults : List (String × Fault) := [" + ", ".join(f"({s_lit(i)}, {n})" for i, n in names) + "]")
    lines.append(f"\ntheorem faults_length : faults.length = {len(names)} := by decide +kernel")
    lines.append(f"end JpLaw.Pilot.{mod}")
    (out / "Faults.lean").write_text("\n".join(lines))

    # 規範
    lines = imp + opts
    norms = sorted(reading["norms"], key=lambda x: (x["u"], x["off"]))
    terms = [f"⟨{n['u']}, .{n['kind']}, {s_lit(n['subject'])}, {n['off']}, {cl(n['quote'])}⟩" for n in norms]
    defs, parts = chunked_defs("norms", "Norm", terms, NORMS_PER_THM)
    lines += defs[:-1]
    for p in parts:
        lines.append(f"theorem {p}_ok : {p}.all (Norm.check units) = true := by decide +kernel")
    lines.append(defs[-1])
    covered = sorted({n["u"] for n in norms})
    full = covered == list(range(len(units)))
    if full:
        lines.append("/-- すべての区分に、原文を引用した規範が 1 件以上ある -/")
        lines.append("theorem norms_cover : coversAll (norms.map (·.u)) 0 units.length = true := by decide +kernel")
    lines.append(f"end JpLaw.Pilot.{mod}")
    (out / "Norms.lean").write_text("\n".join(lines))

    # 公理の表示
    sample = ["JpLaw.Pilot.holdsAt_sound", "JpLaw.Pilot.missingArticle_sound", "JpLaw.Pilot.Ref.check_sound",
              "JpLaw.Pilot.Fault.brokenRef_sound", f"JpLaw.Pilot.{mod}.units_length", f"JpLaw.Pilot.{mod}.faults_length"]
    sample += [f"JpLaw.Pilot.{mod}.{t}" for t in thms]
    sample += [f"JpLaw.Pilot.{mod}.{n}_ok" for _, n in names]
    sample += [f"JpLaw.Pilot.{mod}.{p}_ok" for p in parts] + ([f"JpLaw.Pilot.{mod}.norms_cover"] if full else [])
    lines = [f"import JpLaw.Pilot.{mod}.{x}" for x in ("Refs", "Faults", "Norms")] + [""] + [f"#print axioms {s}" for s in sample]
    (out / "Axioms.lean").write_text("\n".join(lines))
    (LEAN / f"{mod}.lean").write_text("\n".join(f"import JpLaw.Pilot.{mod}.{x}" for x in ("Refs", "Faults", "Norms")) + "\n")

    idx = {"refs_linked": len(refs), "refs_target_only": len(target_only), "refs_skipped": skipped,
           "target_only": target_only, "ref_theorems": thms, "faults": [i for i, _ in names], "norms": len(norms),
           "norm_units_covered": len(covered), "units": len(units), "norms_cover_theorem": full,
           "trees": sorted(f"{a}:{w}" for a, w in trees)}
    (d / "lean_index.json").write_text(json.dumps(idx, ensure_ascii=False, indent=1))
    print(f"参照 (文字列とも照合) {len(refs)}  参照先だけ {len(target_only)}  位置なし {len(skipped)}  木 {len(trees)}  "
          f"誤り {len(names)}  規範 {len(norms)} (区分 {len(covered)}/{len(units)})")


if __name__ == "__main__":
    main()
