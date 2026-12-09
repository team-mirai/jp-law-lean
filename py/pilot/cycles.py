"""定義の循環を探し、Lean の `Cycle.check` に渡す証拠を作る。

辺は二種類 (Kernel.lean の `Edge`):
- use: 定義 a の文の中に、定義 b の用語が一語として現れる
- ref: 定義 a の文の中の参照 (「次条各号」「第三条第二号」) が指す区分に、定義 b の用語が一語として現れる

ここの判定はすべて Lean の `Defn.check`・`Edge.check` を一字ずつ写したもので、生成器は Python で通ったものだけを Lean に渡す。
Lean に無い前提は、b の定義の範囲が使われた位置を覆うこと (範囲の句の読みは defs.py) だけで、これで辺を絞る。
"""
import re

import lawrefs as LR

K = "[一二三四五六七八九十百千〇]+"
KANJI_NUM = set("〇一二三四五六七八九十百千")


def word_char(c):
    o = ord(c)
    return 0x4E00 <= o <= 0x9FFF or c == "々" or 0x30A1 <= o <= 0x30FC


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


def body_start(x):
    f = x["form"]
    if f == "toha":
        return x["off"] + len(x["term"]) + 4
    if f == "bare":
        return x.get("e", 0) + 3
    if f == "kakugo":
        return len(x["term"]) + 1
    if f in ("inline", "limit", "other"):
        return x["off"] + len(x["term"]) + 1
    return None


def body_free(seg):
    """Lean の bodyFree: 「」の外で、丸括弧の外の句点、始めより外に閉じる丸括弧・「」が無い"""
    d = q = 0
    for i, c in enumerate(seg):
        if q == 0 and d == 0 and c == "と" and seg[i + 1:i + 2] == "は":
            return False  # 同じ文の次の定義 (「B」とは・Bとは) の始まり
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
        elif c == "。" and d == 0:
            return False
    return True


def body_end(x, t):
    """定義の文の終わり: 位置 p が文の中なのは p < body_end のとき (body_free を一字ずつ延ばす)"""
    s = body_start(x)
    if s is None:
        return None
    i = s
    while i < len(t) and body_free(t[s:i + 1]):
        i += 1
    i = min(i + 1, len(t))  # 終わりの字の位置までは、その手前が body_free
    if x["form"] in ("inline", "limit", "other"):
        i = min(i, x.get("m", 0))
    return i


def pdepth(seg):
    """Lean の pdepth (Nat の引き算は 0 で止まる)"""
    d = q = 0
    for c in seg:
        if c == "「":
            q += 1
        elif c == "」":
            q = max(q - 1, 0)
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            d = max(d - 1, 0)
    return d


def verb_at(s, i):
    """Lean の verbAt"""
    c = s[i]
    return ((c == "を" and s[i + 1:i + 3] in ("いい", "いう", "意味", "指し", "指す", "総称"))
            or (c == "と" and s[i + 1:i + 3] in ("し、", "する")))


def verb_free(seg):
    """Lean の verbFree"""
    d = q = 0
    for i, c in enumerate(seg):
        if q == 0 and d == 0 and verb_at(seg, i):
            return False
        if c == "「":
            q += 1
        elif c == "」":
            q = max(q - 1, 0)
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            d = max(d - 1, 0)
    return True


def until_end(s, d=0):
    """Lean の untilEnd"""
    q = 0
    for i, c in enumerate(s):
        if q == 0 and d == 0 and c == "。":
            return s[:i]
        if c == "「":
            q += 1
        elif c == "」":
            if q == 0:
                return s[:i]
            q -= 1
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            if d == 0:
                return s[:i]
            d -= 1
    return s


NI_VERBS = ("附属す", "附属し", "附属さ", "附帯す", "附帯し", "付属す", "付属し", "設ける", "設けら", "設けて", "設置す", "設置し", "設置さ", "掲げる", "掲げら", "規定す", "規定し", "規定さ", "定める", "定めら", "関する", "関し", "係る", "属する", "属し", "供する", "供さ", "供し", "基づく", "基づき", "準ずる", "準じ", "該当す", "該当し", "接続す", "接続し", "接続さ", "存する", "存し", "要する", "要し", "面する", "面し", "応じ", "対する", "対し", "従い", "従う", "限る", "限り", "限ら", "類する", "相当す", "相当し", "隣接す", "隣接し", "沿う", "沿っ", "沿い", "置か", "置く", "含ま", "包含さ", "帰属す", "帰属し")


def verb_after_ni(cs):
    """Lean の verbAfterNi"""
    return cs.startswith(NI_VERBS)


def topic_free(s, pr=" "):
    """Lean の topicFree"""
    d = q = 0
    for i, c in enumerate(s):
        nx = s[i + 1:i + 2]
        if q == 0 and d == 0 and ((c == "は" and pr != "又") or c == "が" or c == "へ" or (c == "も" and nx != "の")
                                  or (c == "に" and not verb_after_ni(s[i + 1:]))):
            return False
        if c == "「":
            q += 1
        elif c == "」":
            q = max(q - 1, 0)
        elif q > 0:
            pass
        elif c == "（":
            d += 1
        elif c == "）":
            d = max(d - 1, 0)
        pr = c
    return True


def clause_free(s):
    """Lean の clauseFree"""
    d = q = 0
    pr = " "
    for c in s:
        if q == 0 and d == 0 and c == "、" and "ぁ" <= pr <= "ゖ":
            return False
        if c == "「":
            if d == 0:
                pr = c
            q += 1
        elif c == "」":
            if d == 0:
                pr = c
            q = max(q - 1, 0)
        elif q > 0:
            pass
        elif c == "（":
            d += 1
        elif c == "）":
            d = max(d - 1, 0)
        elif d == 0:
            pr = c
    return True


def in_body(x, t, p):
    s = body_start(x)
    if s is None or p < s or not body_free(t[s:p]):
        return False
    seg = t[s:p]
    rest = until_end(t[p:], 0)
    if not (verb_free(seg) or (pdepth(seg) == 0 and topic_free(seg) and topic_free(rest) and clause_free(rest)
                                    and rest.endswith("を含むものとする"))):
        return False
    return p < x.get("m", 0) if x["form"] in ("inline", "limit", "other") else True


def term_at(t, terms, p, w):
    return (bool(w) and t.startswith(w, p) and LR.quote_depth(t[:p]) == 0 and LR.left_edge(terms, t, p, w)
            and (p == 0 or not word_char(t[p - 1])) and not (p + len(w) < len(t) and word_char(t[p + len(w)])))


def fields(units, u):
    return units[u]["id"].split("|") if 0 <= u < len(units) else []


def field_at(units, u, i):
    f = fields(units, u)
    return f[i] if i < len(f) else ""


def num_str(ns):
    return "_".join(str(n) for n in ns)


def nat_of(s):
    """Lean の natOf"""
    n = 0
    for c in s:
        n = n * 10 + max(ord(c) - ord("0"), 0)
    return n


def art_succ(x, y):
    """Lean の artSucc"""
    xs = [nat_of(z) for z in x.split("-")[-1].split("_")]
    y0 = y.split("-")[0]
    if not xs:
        return False
    return y0 in (num_str([xs[0] + 1]), num_str(xs + [2]), num_str(xs[:-1] + [xs[-1] + 1]))


def next_art(units, a, b):
    x, y = field_at(units, a, 2), field_at(units, b, 2)
    if not (a < b and x != y and x != "-" and art_succ(x, y)):
        return False
    head = fields(units, a)[:2]
    if any(fields(units, k)[:2] != head for k in range(a, b + 1)):
        return False
    phase = False
    for k in range(a, b + 1):
        c = field_at(units, k, 2)
        if not phase and c == x:
            continue
        if c != y:
            return False
        phase = True
    return True


def parse(raw):
    """Lean の parseRef (gen_lean.parse_ref) の結果を (条, 項, 号) で返す"""
    import gen_lean as G
    return G.parse_ref(raw)


def unit_para(units, v, para):
    """Lean の unitPara"""
    return field_at(units, v, 3) == (str(para) if para is not None else "1")


def unit_item(units, v, each, item):
    """Lean の unitItem"""
    if field_at(units, v, 5) != "":
        return False
    return field_at(units, v, 4) == num_str(item) if item is not None else (each or field_at(units, v, 4) == "")


def tail_to(units, s, v):
    if not s:
        return unit_para(units, v, None) and unit_item(units, v, False, None)
    if s == "各号":
        return unit_para(units, v, None) and field_at(units, v, 4) != "" and field_at(units, v, 5) == ""
    if not (LR.raw_shape(s) and s.startswith("第")):
        return False
    art, para, item = parse(s)
    return art is None and unit_para(units, v, para) and unit_item(units, v, False, item)


def ref_to(units, u, p, raw, v):
    t = text_of(units, u)
    if raw.startswith("次条"):
        return field_at(units, u, 1) == "main" and next_art(units, u, v) and tail_to(units, raw[2:], v)
    if raw.startswith("前条"):
        return field_at(units, u, 1) == "main" and next_art(units, v, u) and tail_to(units, raw[2:], v)
    prev = t[p - 1] if 0 < p <= len(t) else " "
    if not (raw.startswith("第") and LR.raw_shape(raw) and (p == 0 or (not word_char(prev) and prev != "）"))):
        return False
    if field_at(units, u, 1) != "main" or fields(units, u)[:2] != fields(units, v)[:2]:
        return False
    art, para, item = parse(raw)
    return (art is not None and field_at(units, v, 2) == num_str(art)
            and unit_para(units, v, para) and unit_item(units, v, t.startswith("各号", p + len(raw)), item))


def lawref_target_ok(units, r, v, lid):
    art, para, item = r["key"]
    _, rpara, ritem = parse(r["raw"])
    each = text_of(units, r["u"]).startswith("各号", r["off"] + len(r["raw"]))
    return (field_at(units, v, 0) == lid and field_at(units, v, 1) == "main" and field_at(units, v, 2) == num_str(art)
            and para == rpara and (item is None) == (ritem is None) and (item is None or list(item) == list(ritem))
            and unit_para(units, v, para) and unit_item(units, v, each, item))


def lawref_ok(units, r, names):
    """Lean の LawRef.check (題名で示し、参照の文字列が直後に続く形) を写したもの"""
    import family as F
    import gen_lean as G
    t = text_of(units, r["u"])
    num = F.extracted(r["tgt"]).get("lawnum") or ""
    return (r["via"] == "title" and r["link"] == "adjacent" and r["name"] == F.titles().get(r["tgt"])
            and not t[:r["poff"]].endswith("前の")
            and t.startswith(r["raw"], r["off"]) and G.agrees(r["raw"], tuple(r["key"]))
            and G.find_pos(G.tree_of(r["tgt"], "main"), tuple(r["key"])) == tuple(r["pos"])
            and LR.link_ok(r, t, names, num, tuple(r["key"])))


TITLE_REF = "(第" + K + "条(?:の" + K + ")*(?:第" + K + "項)?(?:第" + K + "号(?:の" + K + ")*)?)"


def title_refs(units, x, t, s, end, names, titles):
    """定義の文の中の、系統の別の法令を題名で示す参照 (「道路法第二条第一項」)"""
    import gen_lean as G
    out = []
    lids = {u["law"] for u in units} - {x["law"]}
    for lid in sorted(lids):
        title = titles.get(lid)
        if not title:
            continue
        for m in re.compile(re.escape(title) + TITLE_REF).finditer(t, s, end):
            raw = m.group(1)
            key = G.parse_ref(raw)
            pos = G.find_pos(G.tree_of(lid, "main"), key)
            if pos is None:
                continue
            r = {"u": x["u"], "off": m.start(1), "raw": raw, "poff": m.start(), "name": title, "tgt": lid, "src": x["law"],
                 "via": "title", "link": "adjacent", "key": list(key), "pos": list(pos), "chain": []}
            if lawref_ok(units, r, names.get(x["law"], [])):
                out.append(r)
    return out


def def_ref_tail(t, terms, e, w):
    return ((t.startswith("に規定する", e) and term_at(t, terms, e + 5, w))
            or (t.startswith("に定める", e) and term_at(t, terms, e + 4, w)))


def other_law_mark(c, d):
    return d == "第" and ((word_char(c) and c not in "条項" and c not in KANJI_NUM) or c == "）")


def no_other_law(s, q=0):
    """Lean の noOtherLaw"""
    for i in range(len(s) - 1):
        c = s[i]
        if q == 0 and other_law_mark(c, s[i + 1]):
            return False
        q = q + 1 if c == "「" else (max(q - 1, 0) if c == "」" else q)
    return True


def text_of(units, i):
    """Lean の unitText (範囲の外は空)"""
    return units[i]["text"] if 0 <= i < len(units) else ""


def ref_tail(t, e):
    """Lean の refTail: (各号)に掲げる"""
    e = e + 2 if t.startswith("各号", e) else e
    return t.startswith("に掲げる", e)


OLD_WORDS = ["前の第", "前の前条", "前の次条", "前の同", "前の規定", "前の附則", "前の別表"]
FOREIGN_WORDS = ["条例", "条約", "協定", "議定書", "規約", "憲章", "協約", "取極", "外国", "規則", "規程"]
OTHER_LAW_WORDS = ["同法", "同令", "同規則", "同省令", "同政令", "同条", "同項", "同号", "他の法", "別に法"] + OLD_WORDS + FOREIGN_WORDS
TITLE_WORDS = ["協定", "条約", "議定書", "規約", "憲章", "協約", "取極", "取決め", "交換公文", "宣言", "法律", "政令", "府令", "省令", "規則", "条例", "勅令"]


def title_after(s):
    """Lean の titleAfter"""
    for i, c in enumerate(s):
        if s.startswith(tuple(TITLE_WORDS), i):
            return True
        if c in "、。（）「」をが":
            return False
    return False


def law_free(units, names, a, p):
    """Lean の lawFree"""
    t = text_of(units, a["u"])
    s = body_start(a) or 0
    return LR.gap_free(list(names) + OTHER_LAW_WORDS, t, s, p) and no_other_law(t[s:p + 1], LR.quote_depth(t[:s]))


def rest_free(s, d=0):
    """Lean の restFree"""
    q = 0
    for i, c in enumerate(s):
        if q == 0 and d == 0 and c == "と" and s[i + 1:i + 2] == "は":
            return False
        if c == "「":
            q += 1
        elif c == "」":
            if q == 0:
                return True
            if q == 1 and d == 0 and s[i + 1:i + 2] == "と":
                return False
            q -= 1
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            if d == 0:
                return True
            d -= 1
        elif c == "。" and d == 0:
            return True
    return True


def each_in(s):
    """Lean の eachIn"""
    d = q = 0
    for i, c in enumerate(s):
        if q == 0 and s.startswith(("それぞれ", "おのおの", "にあつては", "にあっては", "については", "に関しては", "の場合には",
                                     "の場合においては"), i):
            return True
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
        elif c == "。" and d == 0:
            return False
    return False


def rev_head(r):
    """Lean の revHead (r は逆順)"""
    out = []
    d = 0
    for c in r:
        if c == "。" and d == 0:
            break
        out.append(c)
        if c == "）":
            d += 1
        elif c == "（":
            d = max(d - 1, 0)
    return "".join(out)


def name_covers(names, t, p):
    """Lean の nameCovers"""
    return any(i <= p and t.startswith(w, p - i) for w in names for i in range(len(w)))


def shared(units, d):
    """Lean の Defn.shared"""
    s = body_start(d)
    if s is None:
        return False
    t = text_of(units, d["u"])
    return each_in(t[s:]) or (d["form"] == "toha" and rev_head(t[:s][::-1]).count("「") >= 2)


def site_key(d):
    return (d["u"], d["off"] + len(d["term"]))


def ref_hits(units, terms, u, e, b, v, q):
    vt = text_of(units, v)
    rest = vt[len(b["term"]):]
    item = (q == 0 and ref_tail(text_of(units, u), e) and field_at(units, v, 4) != "" and field_at(units, v, 5) == ""
            and term_at(vt, terms, 0, b["term"])
            and rest == "")
    return item or (v == b["u"] and def_ref_tail(text_of(units, u), terms, e, b["term"]))


def edge_ok(units, terms, names, a, b, ev):
    t = text_of(units, a["u"])
    if ev["kind"] == "use":
        return (in_body(a, t, ev["p"]) and term_at(t, terms, ev["p"], b["term"]) and law_free(units, names, a, ev["p"])
                and not name_covers(names, t, ev["p"]) and not t[:ev["p"]].endswith("前の")
                and t[ev["p"] + len(b["term"]):ev["p"] + len(b["term"]) + 1] != "（"
                and not title_after(t[ev["p"] + len(b["term"]):])
                and rest_free(t[ev["p"] + len(b["term"]):], pdepth(t[body_start(a) or 0:ev["p"]])))
    if ev["kind"] == "lawref":
        r = ev["r"]
        return (r["u"] == a["u"] and in_body(a, t, r["off"]) and lawref_ok(units, r, names)
                and rest_free(t[r["off"] + len(r["raw"]):], pdepth(t[body_start(a) or 0:r["off"]]))
                and lawref_target_ok(units, r, ev["v"], ev["lid"] if "lid" in ev else r["tgt"])
                and ref_hits(units, terms, a["u"], r["off"] + len(r["raw"]), b, ev["v"], ev["q"]))
    p, raw, v, q = ev["p"], ev["raw"], ev["v"], ev["q"]
    return (in_body(a, t, p) and bool(raw) and t.startswith(raw, p) and LR.quote_depth(t[:p]) == 0
            and LR.raw_end(t, p, len(raw)) and law_free(units, names, a, p) and not t[:p].endswith("前の")
            and rest_free(t[p + len(raw):], pdepth(t[body_start(a) or 0:p]))
            and ref_to(units, a["u"], p, raw, v)
            and ref_hits(units, terms, a["u"], p + len(raw), b, v, q))


def cycle_ok(units, terms, names, defs, c, defn_ok):
    """Lean の Cycle.check を写したもの"""
    ds = [defs[i] for i in c["defs"]]
    n = len(ds)
    return (n >= 2 and len(c["edges"]) == n and all(defn_ok(x, units) for x in ds)
            and len({(units[x["u"]]["id"].split("|")[0], x["term"]) for x in ds}) == n
            and len({site_key(x) for x in ds}) == n and not any(shared(units, x) for x in ds)
            and all(edge_ok(units, terms, names, ds[i], ds[(i + 1) % n], c["edges"][i]) for i in range(n)))


REF_RE = re.compile(r"(?:次条|前条)(?:各号|第" + K + r"項(?:第" + K + r"号(?:の" + K + r")*)?|第" + K + r"号(?:の" + K + r")*)?"
                    r"|第" + K + r"条(?:の" + K + r")*(?:第" + K + r"項)?(?:第" + K + r"号(?:の" + K + r")*)?")


def ref_targets(units, u, p, raw):
    """参照が指す区分 (同じ法令・範囲の中を探す)"""
    lo, hi = u, u
    head = fields(units, u)[:2]
    while lo > 0 and fields(units, lo - 1)[:2] == head:
        lo -= 1
    while hi + 1 < len(units) and fields(units, hi + 1)[:2] == head:
        hi += 1
    return [v for v in range(lo, hi + 1) if v != u and ref_to(units, u, p, raw, v)]


def law_wide(defs, units):
    """法令全体に及ぶ定義 (「この法律において」・各号型・「」の無い定義のうち法令全体のもの): 法令 → {用語: [定義]}"""
    own = {}
    for n, u in enumerate(units):
        if u["scope"] == "main":
            own.setdefault(u["law"], set()).add(n)
    out = {}
    for i, x in enumerate(defs):
        if x["form"] in ("toha", "bare", "kakugo") and own.get(x["law"], set()) <= set(x["scope"]):
            out.setdefault(x["law"], {}).setdefault(x["term"], []).append(i)
    return out


def related(units, titles):
    """系統の法令の組 (A, B) で、どちらかがもう一方の題名を本文で引くもの"""
    text = {}
    for u in units:
        text.setdefault(u["law"], []).append(u["text"])
    text = {k: "\n".join(v) for k, v in text.items()}
    return {(a, b) for a in text for b in text if a != b and (titles.get(b, "\0") in text[a] or titles.get(a, "\0") in text[b])}


def edges(defs, units, covering, terms, defn_ok, names=None, titles=None):
    """(a, b) → 証拠。b の定義の範囲が、用語の現れる区分を覆うものに限る。
    区分の法令が用語を定義していないときは、題名で引き合う系統の別の法令の、法令全体に及ぶ定義を借りる
    (道路法第三条第一号の「高速自動車国道」→ 高速自動車国道法第四条。証拠の borrowed に記録する)"""
    out = {}
    wide = law_wide(defs, units)
    rel = related(units, titles or {})
    names = names or {}
    allnames = sorted({w for v in names.values() for w in v})  # Cycle.check の names (法令名の和)

    def cov_at(v):
        lid = units[v]["law"]
        cov = dict(covering.get((lid, v), {}))
        borrowed = set()
        for other, ts in wide.items():
            if other == lid or (lid, other) not in rel:
                continue
            for tm, js in ts.items():
                if tm not in cov and not any(defs[j]["law"] == lid for js2 in [wide.get(lid, {}).get(tm, [])] for j in js2):
                    cov[tm] = js
                    borrowed.add(tm)
        return cov, borrowed

    for a, x in enumerate(defs):
        if body_start(x) is None or not defn_ok(x, units) or shared(units, x):
            continue
        t = units[x["u"]]["text"]
        s, end = body_start(x), body_end(x, t)

        anchored = {}
        for j, y in enumerate(defs):
            anchored.setdefault(y["u"], []).append(j)

        def add_anchor(v, e, ev):
            """参照の後が「に規定する」と、参照先の区分にある定義の用語"""
            for j in anchored.get(v, []):
                if j != a and (a, j) not in out and def_ref_tail(t, terms, e, defs[j]["term"]) and defn_ok(defs[j], units) and \
                        (defs[j]["term"], defs[j]["law"]) != (x["term"], x["law"]):
                    if edge_ok(units, terms, allnames, x, defs[j], ev):
                        out[(a, j)] = ev

        def add(v, q, ev):
            cov, borrowed = cov_at(v)
            for tm, js in cov.items():
                if not term_at(units[v]["text"], terms, q, tm):
                    continue
                for j in js:
                    if j != a and (a, j) not in out and defn_ok(defs[j], units) and \
                            (defs[j]["term"], defs[j]["law"]) != (x["term"], x["law"]):
                        if edge_ok(units, terms, allnames, x, defs[j], ev):
                            out[(a, j)] = dict(ev, borrowed=True) if tm in borrowed else ev

        for p in range(s, end):
            if word_char(t[p]) and (p == 0 or not word_char(t[p - 1])):
                add(x["u"], p, {"kind": "use", "p": p})
        for m in REF_RE.finditer(t, s, end):
            p, raw = m.start(), m.group(0)
            if LR.quote_depth(t[:p]) != 0 or not LR.raw_end(t, p, len(raw)):
                continue
            for v in ref_targets(units, x["u"], p, raw):
                ev0 = {"kind": "ref", "p": p, "raw": raw, "v": v, "q": 0, "src": x["law"]}
                add_anchor(v, p + len(raw), ev0)
                add(v, 0, ev0)
        for r in title_refs(units, x, t, s, end, names, titles or {}):
            if not in_body(x, t, r["off"]):
                continue
            for v in range(len(units)):
                if lawref_target_ok(units, r, v, r["tgt"]):
                    ev0 = {"kind": "lawref", "r": r, "v": v, "q": 0}
                    add_anchor(v, r["off"] + len(r["raw"]), ev0)
                    add(v, 0, ev0)
    return out


def find(defs, units, covering, defn_ok, names=None, titles=None, max_len=6):
    terms = sorted({x["term"] for x in defs})
    ev = edges(defs, units, covering, terms, defn_ok, names, titles)
    adj = {}
    for (a, b) in ev:
        adj.setdefault(a, set()).add(b)
    seen, out = set(), []

    def dfs(start, v, path, onpath, tset):
        for w in sorted(adj.get(v, ())):
            if w == start and len(path) >= 2:
                key = frozenset(path)
                if key not in seen:
                    seen.add(key)
                    out.append(list(path))
            elif w not in onpath and w > start and len(path) < max_len and (defs[w]["law"], defs[w]["term"]) not in tset:
                onpath.add(w)
                path.append(w)
                tset.add((defs[w]["law"], defs[w]["term"]))
                dfs(start, w, path, onpath, tset)
                tset.discard((defs[w]["law"], defs[w]["term"]))
                path.pop()
                onpath.discard(w)
    for s in sorted(adj):
        dfs(s, s, [s], {s}, {(defs[s]["law"], defs[s]["term"])})
    cycles = []
    for c in out:
        n = len(c)
        if any((c[i], c[j]) in ev for i in range(n) for j in range(n) if j != i and j != (i + 1) % n):
            continue  # 弦のある閉路は、より短い閉路を含む
        if len({site_key(defs[i]) for i in c}) != n:
            continue  # 同じ括弧書から取った二つの用語 (「車両の附属物」と「附属物」)

        es = [ev[(c[i], c[(i + 1) % len(c)])] for i in range(len(c))]
        cycles.append({"defs": c, "terms": [defs[i]["term"] for i in c], "edges": es})
    return cycles, terms, len(ev)
