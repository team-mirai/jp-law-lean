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
from lawrefs import link_ok, key_tuple, raw_end, quote_depth, raw_shape  # noqa: E402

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
            u = unit_of_loc(idx, lid, r["loc"], units, r["ctx"])
            off = find_offset(units[u]["text"], r["raw"], r["ctx"]) if u is not None else None
            rec = {"law": lid, "ref": ri, "u": u, "off": off, "raw": r["raw"], "tgt": law, "which": which, "key": key,
                   "pos": pos, "status": r["status"]}
            sig = (u, off, r["raw"], law, which, k)
            if sig in seen:
                continue
            seen.add(sig)
            if u is not None and off is not None and agrees(r["raw"], key) and raw_end(units[u]["text"], off, len(r["raw"])):
                refs.append(rec)
            else:
                rec["why"] = ("区分が見つからない" if u is None else "文字列が原文に無い" if off is None
                              else "文字列の番号と抽出の番号が食い違う" if not agrees(r["raw"], key)
                              else "文字列の直後に番号が続く")
                target_only.append(rec)
    return refs, target_only, skipped


def lawref_list(fam, units):
    """略称・題名・「同法」を経由する他法令への参照 (lawrefs.py の結果)。
    via = own (一般語の「法令」の括弧書の中、この法律自身) は通常の Ref に回す"""
    p = F.out_dir(fam) / "lawrefs.json"
    if not p.exists():
        return [], [], [], [], {}
    d = json.loads(p.read_text())
    al = d["aliases"]
    lawrefs, own, bad = [], [], []
    for r in d["refs"]:
        key = parse_key(r["key"])
        pos = find_pos(tree_of(r["target"], "main"), key)
        rec = {"law": r["law_src"], "ref": r["ref"], "u": r["u"], "off": r["off"], "raw": r["raw"], "tgt": r["target"],
               "which": "main", "key": key, "pos": pos, "via": r["via"], "name": r.get("name") or "",
               "poff": r.get("poff"), "alias": r.get("alias"), "status": "ok", "link": r.get("link"),
               "same_word": r.get("same_word"), "chain": r.get("chain") or []}
        text = units[r["u"]]["text"]
        ok = pos is not None and text.startswith(r["raw"], r["off"]) and agrees(r["raw"], key)
        if r["via"] == "own":
            (own if ok else bad).append(rec)
            continue
        num = F.extracted(r["target"]).get("lawnum") or ""
        ok = ok and link_ok(rec, text, d["names"][r["law_src"]], num, key_tuple(key))
        if r["via"] == "alias":
            a = al[r["alias"]]
            at = units[a["u"]]["text"]
            ok = ok and a["off"] >= 1 and at[a["off"] - 1] == "（" and at.startswith(a["text"], a["off"]) and \
                a["text"] == a["num"] + "。以下" + a["mid"] + "「" + a["name"] + "」という" and \
                a["num"].endswith("号") and not set(a["num"]) & set("（）「」。、") and \
                not set(a["mid"]) & set("（）「」。") and a["name"] and not set(a["name"]) & set("「」") and \
                a["name"] == rec["name"] and a["num"] == num and a["lo"] <= a["u"] < a["hi"] and \
                quote_depth(at[:a["off"]]) == 0 and \
                (a["u"] < r["u"] or (a["u"] == r["u"] and a["off"] + len(a["text"]) <= r["poff"])) and \
                a["lo"] <= r["u"] < a["hi"]
        else:
            ok = ok and rec["name"] == F.titles().get(r["target"])
        (lawrefs if ok else bad).append(rec)
    used = sorted({r["alias"] for r in lawrefs if r["via"] == "alias"})
    return lawrefs, own, bad, [(i, al[i]) for i in used], d.get("names", {})


WORD_RE = re.compile(r"[一-鿿々ァ-ー]")
INLINE_TAILS = ("をいう。",)
LIMIT_TAILS = ("に限る。", "を除く。", "を含む。")
OTHER_TAILS = ("。",)


def balanced(s):
    return paren_ok(s)


def dot_free(s):
    d = 0
    for c in s:
        if c == "（":
            d += 1
        elif c == "）":
            d = max(d - 1, 0)
        elif c == "。" and d == 0:
            return False
    return True


def tail_ok(s):
    return (not set(s) & set("「」") and balanced(s)
            and ((s.endswith("同じ") and dot_free(s)) or (s.endswith("同じ。") and dot_free(s[:-1]))))


def paren_def_ok(t, x, tails):
    p = x["off"] + len(x["term"])
    e, m = x.get("e", 0), x.get("m", 0)
    return (t.startswith(x["term"] + "（", x["off"]) and len(x["term"]) >= 2 and bool(WORD_RE.fullmatch(x["term"][0]))
            and "、" not in x["term"]
            and (x["off"] == 0 or not WORD_RE.fullmatch(t[x["off"] - 1]) or t[:x["off"]].endswith("その他"))
            and not t[:x["off"] + 1].endswith("その他")
            and p < m < e and t[e:e + 1] == "）" and balanced(t[p + 1:e])
            and any(t.startswith(w, m) and tail_ok(t[m + len(w):e]) for w in tails))


def defn_ok(x, units):
    """Lean の Defn.check を写したもの"""
    if not 0 <= x["u"] < len(units):
        return False  # Lean では区分の文言が空になり通らない
    t = units[x["u"]]["text"]
    term = x["term"]
    if not term or set(term) & set("「」（）"):
        return False
    off = x["off"]
    if quote_depth(t[:off]) != 0:
        return False
    if x["form"] == "toha":
        return t.startswith("「" + term + "」とは", off)
    if x["form"] == "ika":
        return ((t.startswith("「" + term + "」という", off) or t.startswith("「" + term + "」と総称する", off))
                and t[:off].endswith(("以下", "において", "単に")))
    if x["form"] == "inline":
        return paren_def_ok(t, x, INLINE_TAILS)
    if x["form"] == "limit":
        return paren_def_ok(t, x, LIMIT_TAILS)
    if x["form"] == "other":
        return paren_def_ok(t, x, OTHER_TAILS) and not t[:x.get("m", 0) + 1].endswith(INLINE_TAILS + LIMIT_TAILS)
    if x["form"] == "bare":
        p, e = off + len(term), x.get("e", 0)
        return (t.startswith(term, off) and len(term) >= 2 and all(WORD_RE.fullmatch(c) for c in term)
                and quote_depth(t[:off]) == 0 and balanced(t[:off])
                and ((not sent_tail(t[:off]) and term[0] not in "〇一二三四五六七八九十百千")
                     or (sent_tail(t[:off]).endswith("の") and raw_shape(sent_tail(t[:off])[:-1])))
                and t.startswith("とは、", e)
                and (e == p or (t.startswith("（", p) and p + 2 <= e and t[e - 1:e] == "）" and balanced(t[p + 1:e - 1]))))
    e = x.get("e", 0)
    if x["form"] != "kakugo" or not 0 <= e < x["u"]:
        return False
    fu, fe = _fields(units, x["u"]), _fields(units, e)
    return (off == 0 and t.startswith(term + "　")
            and not free_of(["次の各号に掲げる用語の意義は"], units[e]["text"])
            and fu[:4] == fe[:4] and _fget(fu, 4) != "" and _fget(fe, 4) == "" and _fget(fu, 5) == "" and _fget(fe, 5) == "")


def free_of(names, s, d=0):
    """Lean の freeOf: 「」の外 (深さ 0) に names のどれも現れない"""
    for i, c in enumerate(s):
        if d == 0 and any(s.startswith(n, i) for n in names):
            return False
        d = d + 1 if c == "「" else (max(d - 1, 0) if c == "」" else d)
    return True


def _fields(units, u):
    """Lean の fields: id を | で区切る (id が無い区分は空)"""
    return units[u].get("id", "").split("|") if units[u].get("id") else []


def _fget(f, i):
    return f[i] if i < len(f) else ""


def sent_tail(s):
    """Lean の sentTail: 最後の句点より後"""
    return s[s.rfind("。") + 1:]


def defn_term(x):
    return f"⟨{x['u']}, {x['off']}, {cl(x['term'])}, .{x['form']}, {x.get('e', 0)}, {x.get('m', 0)}⟩"


def edge_term(e):
    """定義の循環の辺。lawref は CL_<参照先>・cnames_<参照元> を使う"""
    if e["kind"] == "use":
        return f".use {e['p']}"
    if e["kind"] == "lawref":
        r = e["r"]
        assert r["via"] == "title" and r["link"] == "adjacent", r
        lr = (f"⟨{r['u']}, {r['off']}, {cl(r['raw'])}, {r['poff']}, {cl(r['name'])}, CL_{r['tgt']}, .title, .adjacent, "
              f"{pos_term(tuple(r['pos']))}, {key_term(tuple(r['key']))}⟩")
        return f".lawref {lr} {cl(e['lid'] if 'lid' in e else r['tgt'])} {e['v']} {e['q']}"
    return f".ref {e['p']} {cl(e['raw'])} {e['v']} {e['q']}"


def cycle_names(d):
    """Cycle.check の names: lawrefs.json の法令ごとの法令名の和"""
    p = d / "lawrefs.json"
    return sorted({x for v in (json.loads(p.read_text()).get("names", {}) if p.exists() else {}).values() for x in v})


def cycle_term(ds, edges):
    return "⟨[" + ", ".join(defn_term(x) for x in ds) + "], [" + ", ".join(edge_term(e) for e in edges) + "]⟩"


def link_term(r):
    if r["link"] == "carried":
        return ".carried [" + ", ".join(f"({o}, {cl(x)})" for o, x in r["chain"]) + "]"
    return ".adjacent" if r["link"] == "adjacent" else f".same {cl(r['same_word'])}"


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
    if k == "reading2":
        return (f".reading2 .{ev['category']} {ev['u']} {ev['off']} {cl(ev['quote'])} "
                f"{ev['u2']} {ev['off2']} {cl(ev['quote2'])}")
    if k == "substMissing":
        return f".substMissing {ev['u']} {ev['off']} {cl(ev['x'])} {lst(ev['targets'])}"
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
    if k == "reading2":
        return (bool(ev["quote"]) and units[ev["u"]]["text"].startswith(ev["quote"], ev["off"]) and bool(ev["quote2"])
                and units[ev["u2"]]["text"].startswith(ev["quote2"], ev["off2"])
                and (ev["u"] != ev["u2"] or ev["off"] + len(ev["quote"]) <= ev["off2"]
                     or ev["off2"] + len(ev["quote2"]) <= ev["off"]))
    if k == "substMissing":
        x = ev["x"]
        return (bool(x) and not set(x) & set("「」") and quote_depth(units[ev["u"]]["text"][:ev["off"]]) == 0
                and units[ev["u"]]["text"].startswith("「" + x + "」とあるのは", ev["off"]) and bool(ev["targets"])
                and all(units[t]["text"] and x not in units[t]["text"] for t in ev["targets"]))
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
    lawrefs, own, lawref_bad, aliases, law_names = lawref_list(fam, units)
    refs += own
    faults = [f for f in faults if check_fault_py(f, units) or print("Lean で通らない誤りを外した", f["id"])]
    trees = {(r["tgt"], r["which"]) for r in refs + target_only + lawrefs}
    trees |= {(f["evidence"]["tgt"], f["evidence"]["which"]) for f in faults if f["evidence"]["kind"] == "brokenRef"}
    trees |= {(f["law"], "main") for f in faults if f["evidence"]["kind"] == "itemGap"}
    dp0 = d / "defs.json"
    if dp0.exists():  # 定義の循環の、他法令への参照の参照先
        trees |= {(e["r"]["tgt"], "main") for c in json.loads(dp0.read_text()).get("cycles", [])
                  for e in c.get("edges", []) if e["kind"] == "lawref"}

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
    # 略称・題名・「同法」を経由する他法令への参照
    if lawrefs:
        lines.append("/-! ## 略称・題名・「同法」を経由する他法令への参照 -/\n")
        for lid in sorted({r["tgt"] for r in lawrefs}):
            lines.append(f"/-- {F.titles()[lid]} ({F.extracted(lid)['lawnum']}) -/")
            lines.append(f"def L_{lid} : LawTree := ⟨{cl(F.extracted(lid)['lawnum'])}, {cl(F.titles()[lid])}, {tname(lid, 'main')}⟩")
        for i, a in aliases:
            lines.append(f"/-- 略称「{a['name']}」の定義 ({units[a['u']]['id']}) -/")
            lines.append(f"def alias_{i} : Alias := ⟨{a['u']}, {a['off']}, {cl(a['num'])}, {cl(a['mid'])}, {cl(a['name'])}, "
                         f"{a['lo']}, {a['hi']}⟩")
        lines.append("")
        k = 0
        for src in sorted({r["law"] for r in lawrefs}):
            lines.append(f"/-- {F.titles()[src]} で使われる法令名 (系統の文言に現れる 3 字以上の題名、この法令の略称、"
                         "「この法律」の類)。生成器が作る一覧で、信頼の前提 -/")
            lines.append(f"def names_{src} : List (List Char) := [" + ", ".join(cl(x) for x in law_names[src]) + "]")
            terms = []
            for r in [r for r in lawrefs if r["law"] == src]:
                via = f".alias alias_{r['alias']}" if r["via"] == "alias" else ".title"
                terms.append(f"⟨{r['u']}, {r['off']}, {cl(r['raw'])}, {r['poff']}, {cl(r['name'])}, L_{r['tgt']}, {via}, "
                             f"{link_term(r)}, {pos_term(r['pos'])}, {key_term(r['key'])}⟩")
            for i in range(0, len(terms), REFS_PER_THM):
                n = f"lawrefs_{k:03d}"
                k += 1
                thms.append(n)
                lines.append("/-- 法令名を略称・題名・「同法」で示す参照: 法令を示す語が「」の外で参照の手前にあり (直後、"
                             "種類の合う「同法」の先行詞、条を書いた参照から続くもののどれかで、間に他の法令名が無く、長い題名の一部でもない)、"
                             "略称の定義 (法令番号・定義の文の形・適用範囲) か題名で法令に結び付き、文字列が参照の形で原文にあって"
                             "番号と食い違わず (引き継いだ番号も一致し)、参照先が現存する -/")
                lines.append(f"def {n}_data : List LawRef := [\n  " + ",\n  ".join(terms[i:i + REFS_PER_THM]) + "]")
                lines.append(f"theorem {n} : {n}_data.all (LawRef.check units names_{src}) = true := by decide +kernel\n")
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

    # 定義
    dp = d / "defs.json"
    dparts, cparts = [], []
    if dp.exists():
        dd = json.loads(dp.read_text())["defs"]
        ok_defs = [x for x in dd if defn_ok(x, units)]
        lines = imp + opts
        terms = [defn_term(x) for x in ok_defs]
        defs_, dparts = chunked_defs("defns", "Defn", terms, NORMS_PER_THM)
        lines += defs_[:-1]
        for p_ in dparts:
            lines.append(f"/-- 拾った定義の用語が、原文のその位置に定義の形で書かれている (「」とは・以下「」という・"
                         "用語に続く括弧書が「をいう。」「に限る。」などと範囲の語「…同じ。」で閉じる・各号型) -/")
            lines.append(f"theorem {p_}_ok : {p_}.all (Defn.check units) = true := by decide +kernel")
        lines.append(defs_[-1])
        lines.append(f"end JpLaw.Pilot.{mod}")
        (out / "Defs.lean").write_text("\n".join(lines))
        if len(ok_defs) != len(dd):
            print("Lean で通らない定義を外した", len(dd) - len(ok_defs))
        # 定義の循環
        import cycles as CY
        dj = json.loads(dp.read_text())
        cterms = sorted({x["term"] for x in dd})
        cyc = [c for c in dj.get("cycles", []) if "edges" in c and CY.cycle_ok(units, cterms, cycle_names(d), dd, c, defn_ok)]
        if len(cyc) != len(dj.get("cycles", [])):
            print("Lean で通らない循環を外した", len(dj.get("cycles", [])) - len(cyc))
        if cyc:
            lines = imp + opts
            lines.append("/-- 系統の定義の用語の一覧 (用語が、より長い用語の一部として現れているのでないことを確かめるのに使う。"
                         "生成器が作る一覧で、信頼の前提) -/")
            lines.append("def defTerms : List (List Char) := [" + ", ".join(cl(x) for x in cterms) + "]")

            lr_t = sorted({e["r"]["tgt"] for c in cyc for e in c["edges"] if e["kind"] == "lawref"})
            lnames = cycle_names(d)
            for lid in lr_t:
                lines.append(f"/-- {F.titles()[lid]} ({F.extracted(lid)['lawnum']}) -/")
                lines.append(f"def CL_{lid} : LawTree := ⟨{cl(F.extracted(lid)['lawnum'])}, {cl(F.titles()[lid])}, {tname(lid, 'main')}⟩")
            lines.append("/-- 系統の各法令で使われる法令名の和 (Refs.lean の names_<法令ID> を合わせたもの。生成器が作る一覧で、信頼の前提) -/")
            lines.append("def lawNames : List (List Char) := [" + ", ".join(cl(x) for x in lnames) + "]")

            for i, c in enumerate(cyc):
                ds = [dd[k] for k in c["defs"]]
                desc = " → ".join(f"{x['term']} ({units[x['u']]['id']})" for x in ds) + f" → {ds[0]['term']}"
                bor = [f"{ds[(k + 1) % len(ds)]['term']} ({units[ds[(k + 1) % len(ds)]['u']]['id']}) の定義を "
                       f"{units[e['v'] if e['kind'] != 'use' else ds[k]['u']]['id']} で借りる"
                       for k, e in enumerate(c["edges"]) if e.get("borrowed")]
                if bor:
                    desc += "。借用 (信頼の前提。使われた区分の法令が用語を定義しておらず、題名で引き合う系統の別の法令の定義を使う): " + "、".join(bor)
                lines.append(f"/-- 定義の循環: {desc} -/")
                lines.append(f"def cycle_{i} : Cycle := {cycle_term(ds, c['edges'])}")
                lines.append(f"theorem cycle_{i}_ok : cycle_{i}.check units defTerms lawNames = true := by decide +kernel\n")
                cparts.append(f"cycle_{i}_ok")
            lines.append(f"end JpLaw.Pilot.{mod}")
            (out / "Cycles.lean").write_text("\n".join(lines))

    # 公理の表示
    sample = ["JpLaw.Pilot.holdsAt_sound", "JpLaw.Pilot.missingArticle_sound", "JpLaw.Pilot.Ref.check_sound",
              "JpLaw.Pilot.LawRef.check_sound",
              "JpLaw.Pilot.Fault.brokenRef_sound", f"JpLaw.Pilot.{mod}.units_length", f"JpLaw.Pilot.{mod}.faults_length"]
    sample += [f"JpLaw.Pilot.{mod}.{t}" for t in thms]
    sample += [f"JpLaw.Pilot.{mod}.{n}_ok" for _, n in names]
    sample += [f"JpLaw.Pilot.{mod}.{p}_ok" for p in parts] + ([f"JpLaw.Pilot.{mod}.norms_cover"] if full else [])
    sample += [f"JpLaw.Pilot.{mod}.{p}_ok" for p in dparts]
    sample += [f"JpLaw.Pilot.{mod}.{p}" for p in cparts]
    mods = ("Refs", "Faults", "Norms") + (("Defs",) if dparts else ()) + (("Cycles",) if cparts else ())
    lines = [f"import JpLaw.Pilot.{mod}.{x}" for x in mods] + [""] + [f"#print axioms {s}" for s in sample]
    (out / "Axioms.lean").write_text("\n".join(lines))
    (LEAN / f"{mod}.lean").write_text("\n".join(f"import JpLaw.Pilot.{mod}.{x}" for x in mods) + "\n")

    idx = {"refs_linked": len(refs), "refs_target_only": len(target_only), "refs_skipped": skipped,
           "lawrefs": len(lawrefs), "lawrefs_own": len(own), "lawrefs_rejected": lawref_bad,
           "lawref_list": lawrefs, "aliases_used": [i for i, _ in aliases],
           "target_only": target_only, "ref_theorems": thms, "faults": [i for i, _ in names], "norms": len(norms),
           "norm_units_covered": len(covered), "units": len(units), "norms_cover_theorem": full,
           "defn_theorems": dparts, "cycle_theorems": cparts,
           "trees": sorted(f"{a}:{w}" for a, w in trees)}
    (d / "lean_index.json").write_text(json.dumps(idx, ensure_ascii=False, indent=1))
    print(f"参照 (文字列とも照合) {len(refs)} (うち一般語の「法令」の括弧書 {len(own)})  参照先だけ {len(target_only)}  "
          f"位置なし {len(skipped)}  略称・題名経由 {len(lawrefs)} (外した {len(lawref_bad)})  木 {len(trees)}  "
          f"誤り {len(names)}  規範 {len(norms)} (区分 {len(covered)}/{len(units)})")


if __name__ == "__main__":
    main()
