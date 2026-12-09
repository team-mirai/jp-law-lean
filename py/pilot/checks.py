"""機械チェック: 参照の失敗、括弧、号の欠番、廃止された名称、期限切れの日付。

結果は data/pilot/<系統>/mech.json に、判定前の候補として書く。
括弧と号の欠番の判定は、Lean の `balanced` と `jumps` と同じ定義にしてある。
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from extract import kanji_num  # noqa: E402
import family as F  # noqa: E402

REF_KINDS = {"internal", "external", "suppl_to_main", "suppl_internal"}
BAD = {"missing_article", "deleted_article", "missing_paragraph", "deleted_paragraph", "missing_item", "deleted_item"}

ABOLISHED = json.loads((Path(__file__).resolve().parent / "abolished.json").read_text())
for _a in ABOLISHED:
    # 法令番号の中の旧省名 (「昭和五十年労働省令第三号」) は正しい書き方なので除く
    _a["excl"] = _a["excl"] + [[f"年{_a['name']}令第", 1], [f"年{_a['name']}告示第", 1]]


K = "[一二三四五六七八九十百千〇]+"
DATE_RE = re.compile(r"(明治|大正|昭和|平成|令和)(元|" + K + r")年(" + K + r")月(" + K + r")日")
ERA_BASE = {"明治": 1867, "大正": 1911, "昭和": 1925, "平成": 1988, "令和": 2018}
# 期限として書かれている日付だけを拾う (「〜日まで」「〜日までに」「〜日以前」など)
DEADLINE_TAIL = re.compile(r"^(?:まで|までに|までの間|以前|前に|前の|限り)")


def paren_ok(s):
    d = q = 0
    for c in s:
        if c == "「":
            q += 1
        elif c == "」":
            if q == 0:
                return False
            q -= 1
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            if d == 0:
                return False
            d -= 1
    return d == 0 and q == 0


def unit_of_loc(index, lid, loc, units=None, ctx=None):
    """参照の位置 (loc) の区分。細分の中の参照は、units と ctx があれば、文脈を含む細分の区分を返す"""
    scope = "main" if loc["scope"] == "main" else "suppl"
    key = (lid, scope, loc["art"], str(loc["para"]), loc.get("item") or "")
    n = index.get(key)
    if n is None or units is None or not ctx or ctx in units[n]["text"]:
        return n
    m = n + 1
    while m < len(units) and units[m]["law"] == lid and units[m]["art"] == loc["art"] and units[m]["sub"]:
        if ctx in units[m]["text"]:
            return m
        m += 1
    return n


def build_index(units):
    idx = {}
    for n, u in enumerate(units):
        if u["sub"]:
            continue
        k = (u["law"], u["scope"], u["art"], u["para"], u["item"] or "")
        idx.setdefault(k, n)
    return idx


# 抽出 (py/extract.py) は、参照の文字列の前 45 字・後 30 字 (相対参照は前 40 字・後 20 字) を文脈 ctx に切り出す
CTX_BEFORE = (45, 40)
CTX_AFTER = (30, 20)


def find_offset(text, raw, ctx):
    """参照の文字列の、区分の文の中での位置。同じ文字列が複数あるときは、文脈の切り出し幅から正しい出現を選ぶ"""
    if ctx and ctx in text:
        base = text.index(ctx)
        cands = []
        i = ctx.find(raw)
        while i >= 0:
            cands.append(i)
            i = ctx.find(raw, i + 1)
        if cands:
            for i in cands:
                if i in CTX_BEFORE:
                    return base + i
            for i in cands:
                if len(ctx) - (i + len(raw)) in CTX_AFTER and (base == 0 or i < max(CTX_BEFORE)):
                    return base + i
            return base + cands[0]
    i = text.find(raw)
    return i if i >= 0 else None


def broken_refs(fam, units, idx):
    out = []
    for lid in F.members(fam):
        for ri, r in enumerate(F.extracted(lid)["refs"]):
            if r["kind"] not in REF_KINDS or r["status"] not in BAD:
                continue
            u = unit_of_loc(idx, lid, r["loc"], units, r["ctx"])
            off = find_offset(units[u]["text"], r["raw"], r["ctx"]) if u is not None else None
            tgt = r.get("law") if r["kind"] == "external" else lid
            which = "suppl" if (r["kind"] == "suppl_internal" or (r["kind"] == "external" and r.get("suppl"))) else "main"
            out.append({"check": "broken_ref", "category": "reference", "law": lid, "ref_index": ri, "unit": u, "off": off,
                        "raw": r["raw"], "ctx": r["ctx"], "target_law": tgt, "tree": which, "key": r["target"],
                        "status": r["status"], "implicit": r.get("implicit")})
    # 略称・題名・「同法」を経由して法令に結び付けた参照 (lawrefs.py) のうち、参照先が無いもの
    lp = F.out_dir(fam) / "lawrefs.json"
    if lp.exists():
        from gen_lean import resolve, parse_key, tree_of
        for r in json.loads(lp.read_text())["refs"]:
            st = resolve(tree_of(r["target"], "main"), parse_key(r["key"]))
            if st != "ok":
                out.append({"check": "broken_ref", "category": "reference", "law": r["law_src"], "ref_index": r["ref"],
                            "unit": r["u"], "off": r["off"], "raw": r["raw"], "ctx": r["ctx"], "target_law": r["target"],
                            "tree": "main", "key": r["key"], "status": st, "implicit": r.get("implicit"),
                            "via": r["via"], "law_word": r.get("name")})
    return out


def brackets(units):
    return [{"check": "bracket", "category": "wording", "law": u["law"], "unit": n, "text": u["text"]}
            for n, u in enumerate(units) if u["text"] and u["scope"] == "main" and not paren_ok(u["text"])]


def item_gaps(fam):
    out = []
    for lid in F.members(fam):
        for ai, a in enumerate(F.extracted(lid)["tree"]):
            for pi, p in enumerate(a["p"]):
                for ii in range(len(p["i"]) - 1):
                    x, y = p["i"][ii], p["i"][ii + 1]
                    if len(y["lo"]) == 1 and x["hi"][0] + 1 < y["lo"][0]:
                        out.append({"check": "item_gap", "category": "wording", "law": lid, "pos": [ai, pi, ii],
                                    "prev": x["hi"], "next": y["lo"], "art": a["title"]})
    return out


def stale_names(units):
    out = []
    for n, u in enumerate(units):
        if u["scope"] != "main":
            continue
        t = u["text"]
        for ai, a in enumerate(ABOLISHED):
            start = 0
            while (off := t.find(a["name"], start)) >= 0:
                start = off + 1
                if any(j <= off and t.startswith(e, off - j) for e, j in a["excl"]):
                    continue
                out.append({"check": "stale_name", "category": "outdated", "law": u["law"], "unit": n, "off": off,
                            "abolished": ai, "name": a["name"], "ctx": t[max(0, off - 40): off + len(a["name"]) + 40]})
    return out


def expired(units):
    out = []
    by, bm, bd = F.BASE_DATE
    for n, u in enumerate(units):
        if u["scope"] != "main":
            continue
        t = u["text"]
        for m in DATE_RE.finditer(t):
            y = 1 if m.group(2) == "元" else kanji_num(m.group(2))
            mo, d = kanji_num(m.group(3)), kanji_num(m.group(4))
            g = ERA_BASE[m.group(1)] + y
            if (g, mo, d) >= (by, bm, bd) or not DEADLINE_TAIL.match(t[m.end():]):
                continue
            out.append({"check": "expired", "category": "outdated", "law": u["law"], "unit": n, "off": m.start(),
                        "era": m.group(1), "y": y, "m": mo, "d": d, "text": m.group(0),
                        "ctx": t[max(0, m.start() - 60): m.end() + 40]})
    return out


def definitions(fam, units):
    """定義の突き合わせ (defs.py の結果) から候補を作る: 食い違う定義、循環、範囲外の使用"""
    p = F.out_dir(fam) / "defs.json"
    if not p.exists():
        return []
    d = json.loads(p.read_text())
    D = d["defs"]

    def brief(k):
        x = D[k]
        u = units[x["u"]]
        return {"u": x["u"], "off": x["off"], "art": u["art"], "scope_text": x["scope_text"] or "(範囲の語なし)",
                "form": x["form"], "body": x["body"][:300]}
    out = []
    for c in d["conflicts"]:
        a = D[c["defs"][0]]
        out.append({"check": "definition", "kind": "conflict", "category": "logic", "law": c["law"], "term": c["term"],
                    "unit": a["u"], "off": a["off"], "defs": [brief(k) for k in c["defs"]]})
    for c in d["cycles"]:
        a = D[c["defs"][0]]
        out.append({"check": "definition", "kind": "cycle", "category": "logic", "law": a["law"], "term": a["term"],
                    "unit": a["u"], "off": a["off"], "defs": [brief(k) for k in c["defs"]], "terms": c["terms"]})
    for g in d["leak_groups"]:
        x = g["uses"][0]
        out.append({"check": "definition", "kind": "scope_leak", "category": "logic", "law": g["law"], "term": g["term"],
                    "unit": x["u"], "off": x["off"], "defs": [brief(k) for k in x["defs"]],
                    "uses": [{"u": y["u"], "off": y["off"], "ctx": y["ctx"]} for y in g["uses"][:5]], "n_uses": len(g["uses"])})
    return out


YOMIKAE_RE = re.compile(r"中「([^」]{1,120})」とあ(?:るのは|り)")
# 並ぶ参照の間の語。参照の文字列そのものは含めない (by_unit に無い参照を、つなぎの語として読み飛ばさない)
YOMIKAE_GAP = re.compile(r"^(?:及び|並びに|、|から|まで|の規定)*(?:ただし書|本文|後段|前段|各号列記以外の部分|柱書|表)?$")


def provision_text(units_of_law, key):
    """法令の区分の並びから、参照先 (条/項/号) とその下の区分の文をつないだもの"""
    a, p, i = key
    art = "_".join(map(str, a))
    out = []
    for u in units_of_law:
        if u["scope"] != "main" or u["art"] != art:
            continue
        if p is not None and u["para"] != str(p):
            continue
        if i is not None and (u["item"] or "") != "_".join(map(str, i)):
            continue
        out.append(u["text"])
    return "\n".join(out)


def unit_matches(u, key):
    a, p, i = key
    return (u["art"] == "_".join(map(str, a)) and (p is None or u["para"] == str(p))
            and (i is None or (u["item"] or "") == "_".join(map(str, i))))


def unit_key(u):
    """区分の (条, 項, 号) の番号。target_units の照合に使う"""
    a = [int(x) for x in u["art"].split("_")]
    p = int(u["para"]) if u.get("para") and str(u["para"]).isdigit() else None
    i = [int(x) for x in u["item"].split("_")] if u.get("item") and all(x.isdigit() for x in u["item"].split("_")) else None
    return (a, p, i)


def target_units(units, chain, extra=()):
    """参照先がすべて系統の中にあるとき、参照先の区分の番号 (Lean の substMissing の証拠に使う)。無ければ None。
    extra は範囲 (「第一号から第三号まで」) の間の号の (法令, 番号)"""
    out = []
    for tgt, key in [(r["tgt"], r["key"]) for r in chain] + list(extra):
        a, p, i = key
        art = "_".join(map(str, a))
        ns = [n for n, u in enumerate(units) if u["law"] == tgt and u["scope"] == "main" and u["art"] == art
              and (p is None or u["para"] == str(p))
              and (i is None or (u["item"] or "") == "_".join(map(str, i)))]
        if not ns:
            return None
        out += ns
    return sorted(set(out))


def yomikae(fam, units):
    """読み替え規定: 「<参照先>中「X」とあるのは「Y」と」の X が、参照先の条文に実在するか"""
    from gen_lean import ref_list, lawref_list
    import units as U
    refs, _, _ = ref_list(fam, units)
    lawrefs, own, _, _, _ = lawref_list(fam, units)
    by_unit = {}
    for r in refs + own + lawrefs:
        if r["u"] is not None and r["off"] is not None and r["which"] == "main":
            by_unit.setdefault(r["u"], []).append(r)
    # 「前項」「前条第二項」のような相対参照 (Lean の参照の証明には入れていないもの) も、読み替えの参照先として使う
    from gen_lean import parse_key
    from lawrefs import parse_ref
    idx = build_index(units)
    for lid in F.members(fam):
        for r in F.extracted(lid)["refs"]:
            if r["kind"] != "relative" or r["status"] not in ("ok", "ok_ambiguous") or r["target"].count("/") != 2:
                continue
            n = unit_of_loc(idx, lid, r["loc"], units, r["ctx"])
            if n is None:
                continue
            off = find_offset(units[n]["text"], r["raw"], r["ctx"])
            if off is not None and units[n]["scope"] == "main":
                # 抽出の相対参照は項・号を落としていることがある (「次条第一項」→ 8//): 文字列から補う
                a, p, i = parse_key(r["target"])
                _, rp, ri = parse_ref(r["raw"])
                p = p if p is not None else rp
                i = i if i is not None else ri
                by_unit.setdefault(n, []).append({"u": n, "off": off, "raw": r["raw"], "tgt": lid, "which": "main",
                                                  "key": (a, p, i)})
    same_re = re.compile(r"(同条|同項)((?:第[一二三四五六七八九十百千〇]+項)?)((?:第[一二三四五六七八九十百千〇]+号)?)"
                         r"(?:の規定)?(?:ただし書|本文|後段|前段|各号列記以外の部分|柱書)?$")
    texts = {}

    def law_units(lid):
        if lid not in texts:
            fam_us = [u for u in units if u["law"] == lid]
            texts[lid] = fam_us if fam_us else U.law_units(lid)
        return texts[lid]
    out, pend, stats = [], [], {"clauses": 0, "checked": 0, "no_ref": 0}
    for n, u in enumerate(units):
        t = u["text"]
        for m in YOMIKAE_RE.finditer(t):
            stats["clauses"] += 1
            x = m.group(1)
            # 「中」の手前に、つなぎの語だけを挟んで並ぶ参照
            rs = sorted((r for r in by_unit.get(n, []) if r["off"] + len(r["raw"]) <= m.start()), key=lambda r: -r["off"])
            seen_off = set()
            rs = [r for r in rs if not (r["off"] in seen_off or seen_off.add(r["off"]))]  # 同じ位置の重複 (内部参照と相対参照)
            chain, end = [], m.start()
            for r in rs:
                gap = t[r["off"] + len(r["raw"]):end]
                if YOMIKAE_GAP.match(gap):
                    chain.append(r)
                    end = r["off"]
                else:
                    break
            if not chain:
                # 「同項中」「同条第二項中」: 手前で最も近い参照の条・項を引き継ぐ
                sm = same_re.search(t[:m.start()])
                if sm and rs:
                    from defs import kanji_num
                    r0 = rs[0] if rs[0]["off"] + len(rs[0]["raw"]) <= sm.start() else (rs[1] if len(rs) > 1 else None)
                    if r0 is not None:
                        a0, p0, _ = r0["key"]
                        p = kanji_num(sm.group(2)[1:-1]) if sm.group(2) else (p0 if sm.group(1) == "同項" else None)
                        i = [kanji_num(sm.group(3)[1:-1])] if sm.group(3) else None
                        if sm.group(1) == "同項" and p0 is None:
                            r0 = None
                        else:
                            chain = [dict(r0, key=(a0, p, i), raw=sm.group(0), off=sm.start(), same_of=r0["raw"])]
            if not chain:
                stats["no_ref"] += 1
                continue
            stats["checked"] += 1
            body = "\n".join(provision_text(law_units(r["tgt"]), r["key"]) for r in chain)
            # 範囲 (「第一号から第三号までの規定中」「第三十条から第三十二条まで及び第五号の規定中」) は両端だけを拾っているので、
            # 「から」で結ばれた隣り合う二つ (chain は「中」に近い順) ごとに、参照先の法令の区分の並びで両端の間の区分を足す
            extra = []
            for j in range(len(chain) - 1):
                a0, a1 = chain[j + 1], chain[j]
                if (t[a0["off"] + len(a0["raw"]):a1["off"]] != "から" or not t.startswith("まで", a1["off"] + len(a1["raw"]))
                        or a0["tgt"] != a1["tgt"]):
                    continue
                lu = [u for u in law_units(a0["tgt"]) if u["scope"] == "main"]
                ins = [k for k, u in enumerate(lu) if unit_matches(u, a0["key"])]
                ine = [k for k, u in enumerate(lu) if unit_matches(u, a1["key"])]
                if not ins or not ine or ins[0] > ine[-1]:
                    continue
                for u in lu[ins[0]:ine[-1] + 1]:
                    extra.append((a0["tgt"], unit_key(u)))
                    body += "\n" + u["text"]
            if x in body:
                continue
            pend.append((n, m, x, chain, body, extra))
    # 「第百十条の規定により読み替えて適用する第七十五条第一項」のような重ねた読み替えでは、
    # 先の読み替えの後の文言 (「Y」) に X があればよい
    ys = {}
    for n, u in enumerate(units):
        for m in re.finditer(r"とあるのは、?「([^」]{1,200})」", u["text"]):
            ys.setdefault(u["law"], []).append(m.group(1))
    for n, m, x, chain, body, extra in pend:
        u = units[n]
        t = u["text"]
        if "読み替えて適用する" in t[:m.start()] and any(x in y for y in ys.get(u["law"], [])):
            stats["chained_ok"] = stats.get("chained_ok", 0) + 1
            continue
        if True:
            out.append({"check": "yomikae", "category": "reference", "law": u["law"], "unit": n, "off": m.start(1) - 1,
                        "quote": "「" + x + "」", "phrase": x, "ctx": t[max(0, m.start() - 40):m.end() + 20],
                        "targets": [{"law": r["tgt"], "raw": r["raw"], "key": r["key"], "off": r["off"]} for r in reversed(chain)],
                        "target_units": target_units(units, chain, extra),
                        "target_text": body[:1500]})
    print("読み替え", stats, "参照先に文言が無い", len(out))
    return out


def main():
    fam = F.arg_family()
    d = F.out_dir(fam)
    units = json.loads((d / "units.json").read_text())
    idx = build_index(units)
    cands = (broken_refs(fam, units, idx) + brackets(units) + item_gaps(fam) + stale_names(units) + expired(units)
             + definitions(fam, units) + yomikae(fam, units))
    for n, c in enumerate(cands):
        c["id"] = f"M{n:04d}"
    (d / "mech.json").write_text(json.dumps(cands, ensure_ascii=False, indent=1))
    from collections import Counter
    print("機械チェックの候補", len(cands), dict(Counter(c["check"] for c in cands)))


if __name__ == "__main__":
    main()
