"""抽出が法令に結び付けられなかった参照 (status = law_unresolved) を、系統の側で解決する。

全法令の抽出 (py/extract.py) は変えず、系統の文言だけを使う。解決の仕方は 3 通り。

1. 略称: 系統の文言の「（<法令番号>。以下[この章において]「X」という。）」から略称の表を作る。
   参照の直前が略称 X で、略称の定義より後の区分にあり、定義の適用範囲 (法令全体・章・節・条) の中にあるとき、
   法令番号の法令に結び付ける。
2. 「同法」: 同じ区分の手前で最も近い法令名 (題名か略称) を先行詞とする。
3. 「法令（条例を含む。第六十六条…において同じ。）」: 一般語の「法令」に続く括弧書の中の参照は、この法律自身への参照。

「同条第一号」「第二項」のように、法令名を書かずに前の参照から続くもの (抽出の implicit = inherited、
または「同条」で始まる relative) は、
同じ区分で直前に解決した参照の法令を引き継ぐ。
出力は data/pilot/<系統>/lawrefs.json。Lean では LawRef (略称・題名) か Ref (この法律自身) として証明する。
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import family as F  # noqa: E402
from extract import lawnum_from_text, strip_quotes  # noqa: E402
from checks import build_index, unit_of_loc, find_offset  # noqa: E402

K = "[一二三四五六七八九十百千〇]+"
LAWNUM = r"(?:明治|大正|昭和|平成|令和)(?:元|" + K + r")年[^（）。、「」]{0,20}?第" + K + "号"
ALIAS_RE = re.compile(r"（(" + LAWNUM + r")。以下((?:この(?:章|節|款|目|条|項)(?:[、及びから第一二三四五六七八九十百千〇章節款目まで並]*?)?)において)?((?:単に)?)「([^」「]{1,40})」という。?）")
SAME = ("同法", "同令", "同規則", "同省令", "同政令")


def lawnums():
    return json.loads((F.DATA / "index.json").read_text())["lawnums"]


def chapter_of(struct):
    return struct.split(" > ")[0] if struct else ""


def aliases(units):
    """略称の表。適用範囲は、範囲の語 (この章・この節・この条) と定義のある区分の構造から決める"""
    ln = lawnums()
    out = []
    for n, u in enumerate(units):
        if u["scope"] != "main":
            continue
        for m in ALIAS_RE.finditer(u["text"]):
            if quote_depth(u["text"][:m.start()]) != 0:
                continue  # 読み替え後の文言など「」の中の定義は、この法令の略称ではない
            num_text, scope_txt, name = m.group(1), m.group(2) or "", m.group(4)
            law = ln.get(lawnum_from_text(num_text) or "")
            if not law:
                continue
            unit = "law"
            if scope_txt.startswith("この章"):
                unit = "chapter"
            elif scope_txt.startswith(("この節", "この款", "この目")):
                unit = "section"
            elif scope_txt.startswith("この条"):
                unit = "article"
            elif scope_txt.startswith("この項"):
                unit = "para"
            text = u["text"][m.start(1): m.end(4) + len("」という")]
            mid = scope_txt + m.group(3)
            assert text == num_text + "。以下" + mid + "「" + name + "」という", text
            out.append({"u": n, "off": m.start(1), "text": text, "mid": mid, "name": name, "num": num_text, "law": law,
                        "src_law": u["law"], "scope": unit, "scope_text": scope_txt,
                        "chapter": chapter_of(u.get("struct", "")), "struct": u.get("struct", ""), "art": u["art"],
                        "para": u["para"]})
    for a in out:
        a["lo"], a["hi"] = alias_range(a, units)
    return out


def alias_range(a, units):
    """略称を使える区分の範囲 [lo, hi)。定義のある区分を含み、範囲の条件を満たす連続した区分"""
    def inside(u):
        if u["law"] != a["src_law"] or u["scope"] != "main":
            return False
        if a["scope"] == "chapter":
            return chapter_of(u.get("struct", "")) == a["chapter"]
        if a["scope"] == "section":
            return u.get("struct", "") == a["struct"]
        if a["scope"] == "article":
            return u["art"] == a["art"]
        if a["scope"] == "para":
            return u["art"] == a["art"] and u["para"] == a["para"]
        return True
    lo = a["u"]
    while lo > 0 and inside(units[lo - 1]):
        lo -= 1
    hi = a["u"] + 1
    while hi < len(units) and inside(units[hi]):
        hi += 1
    return lo, hi


def quote_depth(s):
    d = 0
    for c in s:
        d = d + 1 if c == "「" else (max(d - 1, 0) if c == "」" else d)
    return d


def gap_free(names, t, a, b):
    """Lean の gapFree を写したもの"""
    d = quote_depth(t[:a])
    seg = t[a:b] if b > a else ""
    for i, c in enumerate(seg):
        if d == 0 and any(seg.startswith(n, i) for n in names):
            return False
        d = d + 1 if c == "「" else (max(d - 1, 0) if c == "」" else d)
    return True


OWN_WORDS = ["この法律", "この政令", "この命令", "この規則"]
REF_CHARS = set("一二三四五六七八九十百千〇第条項号の同")
NAME_FOLLOW = set("第（、及並又若にはをがと。）")
NAME_PRECEDE = set("（、。」）にはをがとびの　「")
KANJI_NUM = set("〇一二三四五六七八九十百千")
SAME_KIND = {"同法": "法律第", "同令": "令第", "同政令": "政令第", "同規則": "規則第", "同省令": "省令第"}
K_RE = re.compile(K)


def law_names(units, titles, al, lid):
    """法令 lid で使われる法令名の一覧 (Lean の names_<lid>): 系統の文言に現れる 2 字以上の題名、lid の略称、「この法律」の類、「施行令」「施行規則」。
    「同法」の類は含めない: 間にある「同法」は、間に他の法令名が無い以上、同じ語を先行詞とするため"""
    text = "\n".join(u["text"] for u in units if u["law"] == lid)
    names = {t for t in titles if len(t) >= 2 and t in text}
    names |= {"施行令", "施行規則"}  # 「同法施行令第六条」のように、題名を書かずに別の法令を指す語
    names |= {a["name"] for a in al if a["src_law"] == lid}
    names |= set(OWN_WORDS)
    return sorted(names)


def raw_shape(raw):
    """Lean の rawShape: 参照の字だけからなり、「第」か「同条」で始まり、条・項・号か枝番号で終わる"""
    if not (raw and all(c in REF_CHARS for c in raw) and (raw.startswith("第") or raw.startswith("同条"))):
        return False
    r = raw.rstrip("".join(KANJI_NUM))
    if r == raw:
        return raw[-1] in "条項号"
    return r.endswith("の")


def raw_end(t, off, n):
    """Lean の rawEnd: 文字列の直後に番号の続き (漢数字、「の二」、「第…」) が無い"""
    rest = t[off + n:off + n + 2]
    if not rest:
        return True
    c = rest[0]
    if c in KANJI_NUM:
        return False
    if len(rest) == 2 and c in "の第" and rest[1] in KANJI_NUM:
        return False
    return True


def paren_stay(s):
    """Lean の parenStay: 「」の外の丸括弧が、始めの深さより外に閉じない"""
    d = q = 0
    for c in s:
        if c == "「":
            q += 1
        elif c == "」":
            q = max(q - 1, 0)
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            if d == 0:
                return False
            d -= 1
    return True


def kanji_val(ds):
    tot, cur = 0, 0
    for c in ds:
        if c in "〇一二三四五六七八九":
            cur = cur * 10 + "〇一二三四五六七八九".index(c)
        elif c in "十百千":
            tot += (cur or 1) * {"十": 10, "百": 100, "千": 1000}[c]
            cur = 0
    return tot + cur


def parse_ref(s):
    """Lean の parseRef を写したもの: (条, 項, 号)。書かれていない部分は None"""
    art = para = item = None
    i = 0
    while i < len(s):
        if s[i] == "第":
            j = i + 1
            while j < len(s) and s[j] in "〇一二三四五六七八九十百千":
                j += 1
            if j == i + 1:
                i += 1
                continue
            n = kanji_val(s[i + 1:j])
            if j < len(s) and s[j] in "条号":
                kind = s[j]
                j += 1
                bs = []
                while j < len(s) and s[j] == "の":
                    k = j + 1
                    while k < len(s) and s[k] in "〇一二三四五六七八九十百千":
                        k += 1
                    if k == j + 1:
                        break
                    bs.append(kanji_val(s[j + 1:k]))
                    j = k
                if kind == "条":
                    art = [n] + bs
                else:
                    item = [n] + bs
            elif j < len(s) and s[j] == "項":
                para = n
                j += 1
            i = j
        else:
            i += 1
    return art, para, item


def inherit(acc, s):
    art, para, item = parse_ref(s)
    if art is not None:
        return (art, para, item)
    if s.startswith("同条") or para is not None:
        return (acc[0], para, item)
    return (acc[0], acc[1], item)


def level_free(t, a, b):
    return gap_free(["条", "項", "号", "附則", "別表", "。"], t, a, b)


JOIN_CHARS = set("、及び並に又は若しくからまで")


def join_gap(t, a, b):
    """Lean の joinGap: a から b の手前までが並べる語の字だけ"""
    return all(c in JOIN_CHARS for c in t[a:max(a, b)])


def same_before(t, o, num):
    return any(len(w) <= o and t.startswith(w, o - len(w)) and SAME_KIND[w] in num for w in SAME)


def left_edge(names, t, poff, name):
    for w in names:
        if len(w) <= len(name):
            continue
        for i in range(len(w) - len(name) + 1):
            if poff >= i and t.startswith(w, poff - i):
                return False
    return True


def parse_key_str(k):
    """抽出の番号の文字列 (「11/2/」) → (条, 項, 号)"""
    a, p, i = k.split("/")
    return ([int(x) for x in a.split("_")], int(p) if p else None, [int(x) for x in i.split("_")] if i else None)


def key_tuple(key):
    """抽出の番号 (Lean の Key と同じ形: 条のリスト, 項, 号のリスト)"""
    return (list(key[0]), key[1], list(key[2]) if key[2] is not None else None)


def link_ok(rec, text, names, num, key=None):
    """Lean の LawRef.check のうち、文字列と法令を示す語の結び付きの部分を写したもの (via の検査は除く)"""
    p, n, off, raw = rec["poff"], rec["name"], rec["off"], rec["raw"]
    e = p + len(n)
    if not (e <= off and n and text.startswith(n, p) and text.startswith(raw, off) and raw_shape(raw)
            and raw_end(text, off, len(raw)) and quote_depth(text[:p]) == 0 and quote_depth(text[:off]) == 0):
        return False
    if e >= len(text) or text[e] not in NAME_FOLLOW or (p > 0 and text[p - 1] not in NAME_PRECEDE):
        return False
    if not left_edge(names, text, p, n) or not gap_free(names, text, e, off):
        return False
    art = parse_ref(raw)[0]
    if rec["link"] == "adjacent":
        return e == off and art is not None and raw.startswith("第")
    if rec["link"] == "same":
        w = rec["same_word"]
        return (w in SAME and SAME_KIND[w] in num and len(w) <= off and text.startswith(w, off - len(w))
                and e <= off - len(w) and art is not None and raw.startswith("第"))
    chain = rec.get("chain") or []
    if not chain:
        return False
    o, s0 = chain[0]
    a0, p0, i0 = parse_ref(s0)
    if a0 is None or not (o == e or same_before(text, o, num)) or e > o or not s0.startswith("第"):
        return False
    if not paren_stay(text[e:off]):
        return False
    pos = o
    for i, (o2, s2) in enumerate(chain):
        if (o2 < pos or not level_free(text, pos, o2) or not text.startswith(s2, o2) or not raw_shape(s2)
                or not raw_end(text, o2, len(s2)) or quote_depth(text[:o2]) != 0
                or (i > 0 and parse_ref(s2)[0] is not None and not join_gap(text, pos, o2))):
            return False
        pos = o2 + len(s2)
    if pos > off or not level_free(text, pos, off):
        return False
    if parse_ref(raw)[0] is not None and not join_gap(text, pos, off):
        return False
    acc = (a0, p0, i0)
    for _, s2 in chain[1:]:
        acc = inherit(acc, s2)
    acc = inherit(acc, raw)
    return key is None or tuple(acc) == tuple(key)


def in_range(a, n):
    return a["lo"] <= n < a["hi"]


def alias_applies(a, units, n, poff):
    """略称 a が区分 n の位置 poff で使えるか: 同じ法令、定義より後、適用範囲の中"""
    u = units[n]
    if u["law"] != a["src_law"] or u["scope"] != "main":
        return False
    if n < a["u"] or (n == a["u"] and poff < a["off"] + len(a["text"])):
        return False
    if a["scope"] == "chapter":
        return chapter_of(u.get("struct", "")) == a["chapter"]
    if a["scope"] == "section":
        return u.get("struct", "") == a["struct"]
    if a["scope"] == "article":
        return u["art"] == a["art"]
    if a["scope"] == "para":
        return u["art"] == a["art"] and u["para"] == a["para"]
    return True


def law_mentions(text, end, names):
    """text[:end] の中の法令名 (題名・略称) の出現。(開始位置, 語, 種類, 法令ID) のリスト"""
    out = []
    for name, (kind, lid) in names.items():
        start = 0
        while (i := text.find(name, start, end)) >= 0:
            start = i + 1
            out.append((i, name, kind, lid))
    return out


def resolve(fam, units):
    idx = build_index(units)
    al = aliases(units)
    titles = F.titles()
    by_title = {}
    for lid, t in titles.items():
        by_title.setdefault(t, lid)
    out, unresolved = [], []
    nums = {v: k for k, v in lawnums().items()}
    names_by_law = {lid: law_names(units, by_title, al, lid) for lid in F.members(fam)}
    for lid in F.members(fam):
        refs = F.extracted(lid)["refs"]
        names = names_by_law[lid]
        prev = {}  # 区分ごとに、直前に解決した参照の (法令, 法令を示す語の位置, 語, 経由)
        order = sorted(range(len(refs)), key=lambda i: (str(refs[i]["loc"]), i))
        for ri in order:
            r = refs[ri]
            n = unit_of_loc(idx, lid, r["loc"], units, r["ctx"])
            if n is None:
                if r["status"] == "law_unresolved":
                    unresolved.append({"law": lid, "ref": ri, "raw": r["raw"], "why": "区分が見つからない"})
                continue
            text = units[n]["text"]
            off = find_offset(text, r["raw"], r["ctx"])
            if r["status"] != "law_unresolved":
                if r["kind"] == "external" and r.get("law") and off is not None:
                    prev[n] = {"law": r["law"], "via": None, "off": off}
                continue
            if off is None:
                unresolved.append({"law": lid, "ref": ri, "raw": r["raw"], "why": "文字列が原文に無い"})
                continue
            before = text[:off]
            rec = {"law_src": lid, "ref": ri, "u": n, "off": off, "raw": r["raw"], "key": r["target"],
                   "ctx": r["ctx"], "implicit": r.get("implicit")}
            # 1. 略称
            hit = None
            for a in al:
                if before.endswith(a["name"]) and alias_applies(a, units, n, off - len(a["name"])):
                    if hit is None or len(a["name"]) > len(hit["name"]):
                        hit = a
            if hit:
                rec.update(target=hit["law"], via="alias", alias=al.index(hit), name=hit["name"], poff=off - len(hit["name"]),
                           link="adjacent")
            # 2. 同法
            elif before.endswith(SAME):
                # 鉤括弧の中 (読み替え後の文言など) の法令名は先行詞にしない
                masked = strip_quotes(text)
                mb = masked[:off]
                mention_names = {t: ("title", l) for t, l in by_title.items() if len(t) >= 3 and t in mb}
                mention_names.update({a["name"]: ("alias", al.index(a)) for a in al
                                      if a["name"] in mb and alias_applies(a, units, n, mb.rfind(a["name"]))})
                ms = [m for m in law_mentions(masked, off - 2, mention_names)]
                # 最も近い (終わりが最も後ろの) 法令名。重なりは長いほうを取る
                ms.sort(key=lambda m: (m[0] + len(m[1]), len(m[1])))
                if ms:
                    i, name, kind, val = ms[-1]
                    if kind == "title":
                        rec.update(target=val, via="title", name=name, poff=i)
                    else:
                        rec.update(target=al[val]["law"], via="alias", alias=val, name=name, poff=i)
                    rec["same"] = True
                    rec["link"] = "same"
                    rec["same_word"] = next(w for w in SAME if before.endswith(w))
            # 3. 一般語の「法令」に続く括弧書
            elif re.search(r"法令（[^（）]*$", before):
                rec.update(target=lid, via="own", name="", poff=None)
            # 前の参照から続くもの
            if ("target" not in rec and n in prev and prev[n].get("via")
                    and (r.get("implicit") == "inherited" or (r.get("implicit") == "relative" and r["raw"].startswith("同条")))):
                p = prev[n]
                rec.update(target=p["law"], via=p["via"], alias=p.get("alias"), name=p["name"], poff=p["poff"], inherited=True,
                           link="carried", chain=p["chain"])
            if "target" not in rec:
                unresolved.append({"law": lid, "ref": ri, "raw": r["raw"], "why": "法令名が特定できない", "ctx": r["ctx"]})
                prev.pop(n, None)
                continue
            if rec["via"] != "own":
                num = nums.get(rec["target"], "")
                key = key_tuple(parse_key_str(r["target"]))
                ok = link_ok(rec, text, names, num, key) and (rec["via"] != "alias" or in_range(al[rec["alias"]], n))
                if not ok:
                    unresolved.append({"law": lid, "ref": ri, "raw": r["raw"], "why": "法令を示す語とのつながりを確かめられない",
                                       "ctx": r["ctx"], "rec": rec})
                    prev.pop(n, None)
                    continue
                # 次の参照が引き継ぐ並び: 法令を示す語に続く最初の参照から、この参照まで
                chain = (rec.get("chain") or []) + [(off, r["raw"])]
                prev[n] = {"law": rec["target"], "via": rec["via"], "alias": rec.get("alias"), "name": rec["name"],
                           "poff": rec["poff"], "off": off, "chain": chain}
            out.append(rec)
    return al, out, unresolved


def main():
    fam = F.arg_family()
    d = F.out_dir(fam)
    units = json.loads((d / "units.json").read_text())
    al, refs, unresolved = resolve(fam, units)
    titles = {t: lid for lid, t in F.titles().items()}
    names = {lid: law_names(units, titles, al, lid) for lid in F.members(fam)}
    (d / "lawrefs.json").write_text(json.dumps({"aliases": al, "refs": refs, "unresolved": unresolved, "names": names},
                                               ensure_ascii=False, indent=1))
    from collections import Counter
    print("略称", len(al), [(a["name"], a["law"], a["scope"]) for a in al])
    print("解決", len(refs), dict(Counter(r["via"] for r in refs)), "解決できない", len(unresolved))
    for x in unresolved:
        print("  ", x)


if __name__ == "__main__":
    main()
