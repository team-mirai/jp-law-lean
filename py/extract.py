import json
import re
import sys
import xml.etree.ElementTree as ET
from multiprocessing import Pool
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
XML_DIR = ROOT / "data" / "xml"
OUT_DIR = ROOT / "data" / "extracted"

KDIG = {"〇": 0, "一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6, "七": 7, "八": 8, "九": 9}
KUNIT = {"十": 10, "百": 100, "千": 1000}
K = "[一二三四五六七八九十百千〇]+"


def kanji_num(s):
    total, cur = 0, 0
    for ch in s:
        if ch in KDIG:
            cur = cur * 10 + KDIG[ch]
        elif ch in KUNIT:
            total += (cur or 1) * KUNIT[ch]
            cur = 0
    return total + cur


def branch_num(s):
    return tuple(kanji_num(p) for p in re.split("[のノ]", s))


def num_attr(s):
    try:
        return tuple(int(x) for x in s.split("_"))
    except ValueError:
        return (0,)


def parse_num_range(s):
    if ":" in s:
        a, b = s.split(":", 1)
        return num_attr(a), num_attr(b)
    v = num_attr(s)
    return v, v


def text_of(el):
    if el is None:
        return ""
    parts = []

    def walk(n):
        if n.tag == "Rt":
            return
        if n.text:
            parts.append(n.text)
        for c in n:
            walk(c)
            if c.tail:
                parts.append(c.tail)

    walk(el)
    return re.sub(r"\s+", "", "".join(parts))


def sentences_text(el):
    out = []
    for child in el:
        tag = child.tag
        if tag in ("ParagraphSentence", "ItemSentence") or (tag.startswith("Subitem") and tag.endswith("Sentence")):
            cols = child.findall("Column")
            if cols:
                out.append("　".join(text_of(c) for c in cols))
            else:
                out.append("".join(text_of(s) for s in child.iter("Sentence")))
    return "".join(out)


def is_deleted_text(t):
    return t.strip() in ("削除", "削除。")


class Node:
    __slots__ = ("lo", "hi", "deleted", "children", "kind", "title")

    def __init__(self, lo, hi, kind, title=""):
        self.lo, self.hi, self.kind, self.title = lo, hi, kind, title
        self.deleted = False
        self.children = []


def find_child(children, key):
    for c in children:
        if c.lo <= key <= c.hi:
            return c
    return None


LAWKIND = r"(法律|政令|勅令|太政官布告|太政官達|太政官布達|[^第（）、。「」]{1,24}?(?:省令|府令|庁令|規則|令|告示|訓令)|条約)"
LAWNUM_RE = re.compile(r"(明治|大正|昭和|平成|令和)(元|" + K + r")年(?:[^（）、。「」第]{0,12}?)" + LAWKIND + r"第(" + K + r")号")


def lawnum_from_text(s):
    m = LAWNUM_RE.search(s)
    if not m:
        return None
    y = 1 if m.group(2) == "元" else kanji_num(m.group(2))
    return f"{m.group(1)}{y}年{m.group(3)}第{kanji_num(m.group(4))}号"


def own_articles(el):
    for c in el:
        if c.tag == "Article":
            yield c
        elif c.tag not in ("AmendProvision", "NewProvision"):
            yield from own_articles(c)


def build_articles(provision_el):
    arts = []
    for art in own_articles(provision_el):
        lo, hi = parse_num_range(art.get("Num", "0"))
        n = Node(lo, hi, "article", text_of(art.find("ArticleTitle")))
        paras = art.findall("Paragraph")
        all_del = True
        for p in paras:
            plo, phi = parse_num_range(p.get("Num", "1"))
            pn = Node(plo, phi, "paragraph")
            pn.deleted = is_deleted_text(sentences_text(p)) and not p.findall("Item")
            all_del = all_del and pn.deleted
            for it in p.findall("Item"):
                ilo, ihi = parse_num_range(it.get("Num", "1"))
                inode = Node(ilo, ihi, "item")
                inode.deleted = is_deleted_text(sentences_text(it)) and it.find("Subitem1") is None
                pn.children.append(inode)
            n.children.append(pn)
        n.deleted = bool(paras) and all_del
        arts.append((n, art))
    return arts


NO_ARTICLE = (0,)
STRUCT_TAGS = ("Part", "Chapter", "Section", "Subsection", "Division")


def loose_paragraphs(el):
    out = []
    for c in el:
        if c.tag == "Paragraph":
            out.append(c)
        elif c.tag in STRUCT_TAGS:
            out.extend(loose_paragraphs(c))
    return out


def provision_articles(provision_el):
    arts = build_articles(provision_el)
    if arts:
        return arts, False
    paras = loose_paragraphs(provision_el)
    if not paras:
        return [], False
    fake_el = ET.Element("Article")
    fake_el.extend(paras)
    wrapper = ET.Element("X")
    wrapper.append(fake_el)
    return build_articles(wrapper), True


def strip_quotes(s):
    out, depth = [], 0
    for ch in s:
        if ch == "「":
            depth += 1
            out.append("〓")
        elif ch == "」" and depth:
            depth -= 1
            out.append("〓")
        else:
            out.append("〓" if depth else ch)
    return "".join(out)


def is_ideograph(ch):
    return "一" <= ch <= "鿿" or ch in "々〆ヶ"


REL = r"前各項|前各号|前各条|前(?P<reln>" + K + r")(?P<relu>条|項|号)|前条|次条|同条|前項|次項|同項|前号|次号|同号"
BR = r"(?:[のノ](?!一(?![〇一二三四五六七八九十百千]))" + K + r")"
CHAIN_RE = re.compile(
    r"(?P<rel>" + REL + r")?"
    r"(?P<suppl>附則)?"
    r"(?P<art>第" + K + r"条" + BR + r"*)?"
    r"(?P<para>第" + K + r"項)?"
    r"(?P<item>第" + K + r"号" + BR + r"*)?"
)
START_RE = re.compile(r"(?:" + REL.replace("?P<reln>", "").replace("?P<relu>", "") + r")|附則第|第" + K + r"(?:条|項|号)|別表|第" + K + r"(?:編|章|節|款|目)|同(?:編|章|節|款|目)")
STRUCT_RE = re.compile(r"(?:同(?:編|章|節|款|目))?(?:第" + K + r"(?:編|章|節|款|目)" + BR + r"*)*")
APPDX_RE = re.compile(r"別表(?:第(" + K + r")(?:の(" + K + r"))?)?")
CONNECTOR_RE = re.compile(r"^(?:及び|又は|並びに|若しくは|および|または|ならびに|もしくは|並ニ|又ハ|若ハ|若クハ|及ビ|及|並|又|ヨリ|迄|ニ|、|・|から|まで|ないし|乃至|，|ただし書|本文|前段|後段|中段|各号列記以外の部分|各号|柱書|[イロハニホヘトチリヌルヲワカヨタレソツネナラムウヰノオクヤマケフコエテアサキユメミシヱヒモセス])*$")
LAWISH_END = ("法", "令", "規則", "法律", "条約", "協定", "規程", "条例", "憲章", "議定書", "細則", "勅令", "布告", "基準", "要綱", "定款", "規約", "協約", "指針", "要領", "告示", "訓令", "通達", "規格", "準則", "約款", "宣言", "決議")
TABLE_PREFIX = re.compile(r"(の項|欄|欄の|同表の|表の|の項の|の部)$")
LAWNUM_TAIL = re.compile(r"(明治|大正|昭和|平成|令和)(元|" + K + r")年" + LAWKIND + r"第" + K + r"号$")
BARE_LAWNUM_TAIL = re.compile(r"(法律|政令|勅令|省令|府令|規則|告示|太政官布告)第" + K + r"号$")
JUNYO_RE = re.compile(r"^(?:の規定)?(?:において|により|によって)(?:読み替えて|読替えて)?(?:準用|適用)(?:する|される)$")
APPX_PREFIX = re.compile(r"(別表|様式|別記|別紙|備考|付表|附表|附録|付録|別図|書式|別添|別冊|表|図)(第?" + K + r"(?:[のノ]" + K + r")*)?(?:の" + K + r")?の?$")
EXT_NUMBERED = re.compile(r"(規則|告示|訓令|通達|規程|指令)[〇一二三四五六七八九十百千]+[―－\-][〇一二三四五六七八九十百千―－\-]+$")
STALE_ANY = re.compile(r"(改正前|廃止前|失効前|削除前|改正する前|廃止される前)")
SCOPE_NOTE = re.compile(r"(?:(?:及び|又は|並びに|、|から|まで|ただし書|本文|前段|後段|各号列記以外の部分|[イロハニホヘトチリヌルヲワカヨタレソツネナラム]|（[０-９0-9一二三四五六七八九十]+）|第" + K + r"(?:条|項|号)(?:[のノ]" + K + r")*)*)(?:において|に限り|を除き)(?:単に)?(?:「|〓|同じ)")
PAREN_LEAD = re.compile(r"^(?:及び|又は|並びに|若しくは|、|から|まで|ただし書|本文|前段|後段|各号列記以外の部分|各号|の規定|各号に掲げる[^、。（）]{0,20}|に規定する[^、。（）]{0,20}|に掲げる[^、。（）]{0,20})*(?:の規定)?$")
PAREN_STRIP = re.compile(r"（[^（）]*）")


def remove_parens(s):
    prev = None
    while prev != s:
        prev = s
        s = PAREN_STRIP.sub("", s)
    return s


def classify_prefix(text, start, ctx):
    pre = text[max(0, start - max(120, ctx["max_title"])):start]
    while pre.endswith("）"):
        depth, i = 0, len(pre) - 1
        while i >= 0:
            if pre[i] == "）":
                depth += 1
            elif pre[i] == "（":
                depth -= 1
                if depth == 0:
                    break
            i -= 1
        if i < 0:
            break
        inner = pre[i + 1:-1]
        if LAWNUM_RE.match(inner):
            ln = lawnum_from_text(inner)
            before = re.split(r"[、。「」（）〓]", pre[:i])[-1]
            if STALE_ANY.search(before) or before.startswith(("旧", "新")):
                return ("unknown_external", "stale:" + before[-20:])
            return ("external", ctx["lawnums"].get(ln, "LN:" + ln))
        pre = pre[:i]
    seg = re.split(r"[、。「」（）〓]", pre)[-1]
    if not seg:
        return ("internal", None)
    if APPX_PREFIX.search(seg) or TABLE_PREFIX.search(seg):
        return ("appendix", None)
    mln = LAWNUM_TAIL.search(seg)
    if mln:
        if STALE_ANY.search(seg[:mln.start()]):
            return ("unknown_external", "stale-num")
        ln = lawnum_from_text(mln.group(0))
        return ("external", ctx["lawnums"].get(ln, "LN:" + ln))
    if BARE_LAWNUM_TAIL.search(seg):
        return ("unknown_external", seg[-12:])
    for tok in ("同法", "同令", "同規則", "同条約", "同省令", "同政令", "同府令", "同協定", "同告示", "同訓令"):
        if seg.endswith(tok) and not (len(seg) > len(tok) and is_ideograph(seg[-len(tok) - 1])):
            return ("same_external", tok)
    for tok in ("この法律", "この政令", "この省令", "この府令", "この規則", "この命令", "本法", "この条約", "この告示", "この訓令"):
        if seg.endswith(tok) and not (tok == "本法" and len(seg) > 2 and is_ideograph(seg[-3])):
            return ("internal", None)
    best = None
    for L in range(min(len(seg), max(40, ctx["max_title"])), 0, -1):
        sfx = seg[-L:]
        before = seg[-L - 1] if L < len(seg) else ""
        if sfx in ctx["abbrev"] and (not before or not is_ideograph(before)):
            if ctx["abbrev"][sfx] is None:
                return ("unknown_external", "stale-abbrev:" + sfx)
            best = ("abbrev", sfx, L)
            break
        if L >= 2 and sfx in ctx["titles"] and (not before or not is_ideograph(before)):
            best = ("title", sfx, L)
            break
    if best:
        kind, name, L = best
        if STALE_ANY.search(seg[:-L]):
            return ("unknown_external", seg[-L - 6:])
        val = ctx["abbrev"][name] if kind == "abbrev" else ctx["titles"][name]
        return ("external", val)
    if seg.endswith(LAWISH_END) or EXT_NUMBERED.search(seg):
        return ("unknown_external", seg[-14:])
    return ("internal", None)


ABBREV_RE = re.compile(r"（((?:明治|大正|昭和|平成|令和)(?:元|" + K + r")年[^（）]*?第" + K + r"号)[^（）]*?以下(?:単に)?「([^」]{1,40})」という。?）")


def law_abbrevs(alltext, own_title, own_id, titles, lawnums):
    ab = {}
    longest = max(map(len, titles), default=40)
    for m in ABBREV_RE.finditer(alltext):
        ln = lawnum_from_text(m.group(1))
        if ln:
            ab.setdefault(m.group(2), lawnums.get(ln, "LN:" + ln))
    for m in re.finditer(r"([^、。「」（）]{2,}?)（以下(?:単に)?「([^」]{1,40})」という。?）", alltext):
        name = m.group(1)
        for L in range(min(len(name), longest), 1, -1):
            if name[-L:] in titles:
                ab.setdefault(m.group(2), titles[name[-L:]])
                break
    for suffix in ("施行令", "施行規則", "施行細則", "の施行に関する政令", "の施行に関する省令", "施行法"):
        if own_title.endswith(suffix):
            base = own_title[: -len(suffix)]
            if base in titles:
                ab.setdefault("法", titles[base])
            if suffix in ("施行規則", "施行細則") and base + "施行令" in titles:
                ab.setdefault("令", titles[base + "施行令"])
    ab = {k: (None if (k.startswith("旧") or STALE_ANY.search(k)) else v) for k, v in ab.items() if v != own_id}
    return ab


def resolve_in_tree(arts, key):
    art = find_child(arts, key[0])
    if art is None:
        return "missing_article"
    if art.deleted:
        return "deleted_article"
    para_no, item_no = key[1], key[2]
    if para_no is None and item_no is None:
        return "ok"
    if para_no is not None:
        p = find_child(art.children, (para_no,))
        if p is None:
            return "missing_paragraph"
        if p.deleted:
            return "deleted_paragraph"
    else:
        if not art.children:
            return "missing_paragraph"
        p = art.children[0]
        if len(art.children) > 1 and not find_child(p.children, item_no):
            found = [it for it in (find_child(pp.children, item_no) for pp in art.children[1:]) if it is not None]
            if any(not it.deleted for it in found):
                return "ok_ambiguous"
            return "deleted_item" if found else "missing_item"
    if item_no is not None:
        it = find_child(p.children, item_no)
        if it is None:
            return "missing_item"
        if it.deleted:
            return "deleted_item"
    return "ok"


def key_str(key):
    a = "_".join(map(str, key[0]))
    p = "" if key[1] is None else str(key[1])
    i = "" if key[2] is None else "_".join(map(str, key[2]))
    return f"{a}/{p}/{i}"


def paren_groups(text):
    gid = [0] * (len(text) + 1)
    parent = {0: None}
    open_pos = {0: -1}
    stack = [0]
    nxt = 1
    for i, ch in enumerate(text):
        if ch == "（":
            parent[nxt] = stack[-1]
            open_pos[nxt] = i
            stack.append(nxt)
            gid[i] = stack[-2]
            nxt += 1
            continue
        if ch == "）" and len(stack) > 1:
            gid[i] = stack[-1]
            stack.pop()
            continue
        gid[i] = stack[-1]
    gid[len(text)] = stack[-1]
    return gid, parent, open_pos


class Unit:
    main_nodes = None
    bare_to_main = False

    def __init__(self, scope, art_node, art_idx, art_nodes, pi, pnum, item_idx, item_num, tag, text, raw, no_article):
        self.scope, self.a, self.art_idx, self.art_nodes = scope, art_node, art_idx, art_nodes
        self.pi, self.pnum, self.item_idx, self.item_num, self.tag = pi, pnum, item_idx, item_num, tag
        self.text, self.raw, self.no_article = text, raw, no_article


def span(n):
    if len(n.lo) == len(n.hi) and n.lo[:-1] == n.hi[:-1]:
        return max(n.hi[-1] - n.lo[-1], 0) + 1
    return 1


def covered(nodes):
    return sum(span(n) for n in nodes)


def prev_all_deleted(nodes, need, every):
    n = 0
    for x in reversed(nodes):
        if not x.deleted:
            return False
        n += span(x)
        if n >= need and not every:
            break
    return True


def relative_base(u, rel, reln, relu):
    a, arts = u.a, u.art_nodes
    if rel == "次条" or rel in ("前条", "前各条") or relu == "条":
        if u.no_article:
            return None, None
        if rel == "次条":
            if u.art_idx + 1 >= len(arts):
                return {"status": "no_antecedent", "target": "next-article"}, None
            t = arts[u.art_idx + 1]
            return {"status": "deleted_article" if t.deleted else "ok", "target": key_str((t.lo, None, None))}, (t.lo, None, None)
        need = kanji_num(reln) if reln else 1
        if covered(arts[:u.art_idx]) < need:
            return {"status": "no_antecedent", "target": f"prev-{need}-article"}, None
        if need > 1 or rel == "前各条":
            st = "deleted_article" if prev_all_deleted(arts[:u.art_idx], need, rel == "前各条") else "ok"
            return {"status": st, "target": f"prev-{need}-article"}, None
        t = arts[u.art_idx - 1]
        return {"status": "deleted_article" if t.deleted else "ok", "target": key_str((t.lo, None, None))}, (t.lo, None, None)
    if rel == "次項" or rel in ("前項", "前各項") or relu == "項":
        if rel == "次項":
            if u.pi + 1 >= len(a.children):
                return {"status": "no_antecedent", "target": "next-paragraph"}, None
            t = a.children[u.pi + 1]
            return {"status": "deleted_paragraph" if t.deleted else "ok", "target": str(t.lo[0])}, (a.lo, t.lo[0], None)
        need = kanji_num(reln) if reln else 1
        if covered(a.children[:u.pi]) < need:
            return {"status": "no_antecedent", "target": f"prev-{need}-paragraph"}, None
        if need > 1 or rel == "前各項":
            st = "deleted_paragraph" if prev_all_deleted(a.children[:u.pi], need, rel == "前各項") else "ok"
            return {"status": st, "target": f"prev-{need}-paragraph"}, None
        t = a.children[u.pi - 1]
        return {"status": "deleted_paragraph" if t.deleted else "ok", "target": str(t.lo[0])}, (a.lo, t.lo[0], None)
    if rel == "次号" or rel in ("前号", "前各号") or relu == "号":
        if u.item_idx is None or u.tag.startswith("Subitem"):
            return None, None
        p = a.children[u.pi]
        if rel == "次号":
            if u.item_idx + 1 >= len(p.children):
                return {"status": "no_antecedent", "target": "next-item"}, None
            t = p.children[u.item_idx + 1]
            return {"status": "deleted_item" if t.deleted else "ok", "target": "_".join(map(str, t.lo))}, (a.lo, u.pnum, t.lo)
        need = kanji_num(reln) if reln else 1
        if covered(p.children[:u.item_idx]) < need:
            return {"status": "no_antecedent", "target": f"prev-{need}-item"}, None
        if need == 1 and rel == "前号":
            t = p.children[u.item_idx - 1]
            return {"status": "deleted_item" if t.deleted else "ok", "target": "_".join(map(str, t.lo))}, (a.lo, u.pnum, t.lo)
        st = "deleted_item" if prev_all_deleted(p.children[:u.item_idx], need, rel == "前各号") else "ok"
        return {"status": st, "target": f"prev-{need}-item"}, None
    return None, None


TERM_OK_AFTER = set("及又並若中本前後各柱列括第乃至迄等以但")
LAWNUM_PART = re.compile(r"(年|法律|政令|勅令|省令|府令|規則|告示|条約|布告|太政官達|令|訓令|号外|号)$")
NOT_REF_PRE = re.compile(r"台風$|第[0-9０-９]+(?:条|項)(?:[のノ][0-9０-９]+)*$")
MISSING_DAI = re.compile(r"(?<![第〇一二三四五六七八九十百千])" + K + r"条(?:[のノ]" + K + r")*$")


def chain_is_term(text, end):
    if end >= len(text):
        return False
    ch = text[end]
    return is_ideograph(ch) and ch not in TERM_OK_AFTER


CITE_RE = re.compile(r"([^、。「」（）〓]{1,80}?)（((?:明治|大正|昭和|平成|令和)(?:元|" + K + r")年[^（）、。]{0,24}?第" + K + r"号)[。）]")


def extract_unit(result, ctx, u, suppl_arts, relative_only):
    text = u.text
    if not relative_only:
        for cmx in CITE_RE.finditer(text):
            ln = lawnum_from_text(cmx.group(2))
            if ln:
                result["citations"].append({"name": cmx.group(1)[-60:], "lawnum": ln, "law": ctx["lawnums"].get(ln),
                                            "loc": {"art": key_str((u.a.lo, None, None)).split("/")[0], "para": u.pnum},
                                            "ctx": u.raw[max(0, cmx.start() - 10):cmx.end() + 10]})
    gid, parent, open_pos = paren_groups(text)
    last_by_gid = {}
    recent = {"art": None, "para": None, "item": None, "any": None, "struct": None}
    xart_hist = []
    seen_ext = []
    loc = {"scope": u.scope, "art": "-" if u.no_article else key_str((u.a.lo, None, None)).split("/")[0],
           "para": u.pnum, "item": "_".join(map(str, u.item_num)) if u.item_num else None, "unit": u.tag}
    pos = 0
    for m in START_RE.finditer(text):
        s = m.start()
        if s < pos:
            continue
        if m.group(0) == "別表":
            am = APPDX_RE.match(text, s)
            pos = am.end()
            if relative_only:
                continue
            cls, val = classify_prefix(text, s, ctx)
            if cls not in ("internal", "appendix"):
                continue
            n1 = kanji_num(am.group(1)) if am.group(1) else 0
            n2 = kanji_num(am.group(2)) if am.group(2) else 0
            result["refs"].append({"loc": loc, "raw": text[s:am.end()], "ctx": u.raw[max(0, s - 40):am.end() + 20],
                                   "kind": "appdx", "target": f"{n1}_{n2}" if n2 else str(n1), "status": "pending_appdx"})
            continue
        if m.group(0)[-1] in "編章節款目":
            sm = STRUCT_RE.match(text, s)
            pos = sm.end() if sm else m.end()
            my_gid = gid[s]
            L = last_by_gid.get(my_gid)
            if m.group(0).startswith("同"):
                src = recent.get("struct") or recent["art"] or recent["any"]
                sctx = src["ctx"] if src else ("unknown_external", "同章")
            elif L is not None and L["end"] <= s and CONNECTOR_RE.match(remove_parens(text[L["end"]:s])):
                sctx = L["ctx"]
            else:
                sctx = classify_prefix(text, s, ctx)
            last_by_gid[my_gid] = {"end": pos, "full": None, "ctx": sctx, "suppl": False, "xart": False, "main": False}
            recent["struct"] = last_by_gid[my_gid]
            if sctx[0] == "external" and sctx[1] not in seen_ext:
                seen_ext.append(sctx[1])
            continue
        cm = CHAIN_RE.match(text, s)
        if not cm or cm.end() == s:
            pos = m.end()
            continue
        pos = cm.end()
        g = cm.groupdict()
        if not (g["rel"] or g["art"] or g["para"] or g["item"]):
            continue
        if chain_is_term(text, cm.end()):
            continue
        if g["item"] and not (g["rel"] or g["art"] or g["para"]) and LAWNUM_PART.search(text[max(0, s - 12):s]):
            last_by_gid[gid[s]] = {"end": cm.end(), "full": None, "ctx": ("lawnum", None), "suppl": False, "xart": False, "main": False}
            continue
        if not (g["rel"] or g["art"]) and NOT_REF_PRE.search(text[max(0, s - 12):s]):
            last_by_gid[gid[s]] = {"end": cm.end(), "full": None, "ctx": ("not_ref", None), "suppl": False, "xart": False, "main": False}
            continue
        if text.startswith("の項", cm.end()):
            last_by_gid[gid[s]] = {"end": cm.end(), "full": None, "ctx": ("appendix", None), "suppl": False, "xart": False, "main": False}
            continue
        if not g["rel"] and not g["art"] and MISSING_DAI.search(text[:s]):
            md = MISSING_DAI.search(text[:s])
            result["text_flags"].append({"kind": "missing_dai", "loc": loc, "raw": md.group(0) + text[s:cm.end()],
                                         "ctx": u.raw[max(0, md.start() - 30):cm.end() + 20]})
            last_by_gid[gid[s]] = {"end": cm.end(), "full": None, "ctx": ("unknown_external", "missing_dai"), "suppl": False, "xart": False, "main": False}
            continue
        raw_s = text[s:cm.end()]
        ctx_s = u.raw[max(0, s - 45):min(len(u.raw), cm.end() + 30)]
        my_gid = gid[s]
        inherit = None
        inherit_paren = False
        ctx_only = None
        same_law = None
        L = last_by_gid.get(my_gid)
        if L is not None and L["end"] <= s:
            btw = remove_parens(text[L["end"]:s])
            if CONNECTOR_RE.match(btw):
                inherit = L
            elif JUNYO_RE.match(btw):
                ctx_only = L["ctx"]
        scope_note = SCOPE_NOTE.match(text, cm.end()) is not None
        if scope_note and inherit is None:
            ctx_only = None
        elif inherit is None and my_gid != 0 and L is None and not g["rel"]:
            P = last_by_gid.get(parent.get(my_gid))
            op = open_pos[my_gid]
            if P is not None and P["end"] <= op and PAREN_LEAD.match(text[P["end"]:op]):
                if g["art"]:
                    ctx_only = P["ctx"]
                else:
                    inherit = P
                    inherit_paren = True
            elif P is None or P["end"] > op:
                pc = classify_prefix(text, op, ctx)
                if pc[0] != "internal":
                    ctx_only = pc

        art_key = branch_num(g["art"][1:].replace("条", "")) if g["art"] else (NO_ARTICLE if g["suppl"] else None)
        para_key = kanji_num(g["para"][1:-1]) if g["para"] else None
        item_key = branch_num(g["item"][1:].replace("号", "")) if g["item"] else None
        cls, val, suppl = "internal", None, bool(g["suppl"])
        explicit_art = bool(g["art"])
        explicit_para = bool(g["para"])

        if g["rel"]:
            rel = g["rel"]
            if rel.startswith("同"):
                src = {"同条": recent["art"], "同項": recent["para"], "同号": recent["item"]}[rel]
                if inherit is not None and rel in inherit.get("same", ()) and "（" in text[inherit["end"]:s]:
                    src = inherit
                if src is None:
                    last_by_gid[my_gid] = {"end": cm.end(), "full": None, "ctx": ("unknown_external", "同"), "suppl": False}
                    continue
                cls, val, suppl = src["ctx"][0], src["ctx"][1], src["suppl"]
                ra, rp, ri = src["full"]
                base = {"同条": (ra, None, None), "同項": (ra, rp, None), "同号": (ra, rp, ri)}[rel]
                explicit_art = src.get("xart", False)
                explicit_para = explicit_para or rel != "同条"
                main_flag = src.get("main", False)
            else:
                rec, base = relative_base(u, rel, g["reln"], g["relu"])
                if rec is not None:
                    result["refs"].append({"loc": loc, "raw": raw_s, "ctx": ctx_s, "kind": "relative", "rel": rel, **rec})
                if base is None:
                    last_by_gid[my_gid] = {"end": cm.end(), "full": None, "ctx": ("internal", None), "suppl": False}
                    continue
                explicit_art = explicit_art or rel in ("前条", "次条")
                explicit_para = explicit_para or rel in ("前項", "次項")
                main_flag = False
            if art_key is None:
                art_key = base[0]
                if para_key is None:
                    para_key = base[1]
                if item_key is None and not (g["art"] or g["para"]):
                    item_key = base[2]
            implicit = "relative"
            only_rel = not (g["art"] or g["para"] or g["item"])
        elif inherit is not None and inherit["full"] is not None:
            cls, val = inherit["ctx"]
            paragraph_only_suppl = inherit["full"][0] == NO_ARTICLE
            suppl = suppl or (inherit.get("suppl", False) and not (g["art"] and paragraph_only_suppl))
            if art_key is None:
                art_key = inherit["full"][0]
                if para_key is None and item_key is not None:
                    para_key = inherit["full"][1]
            implicit = "inherited"
            only_rel = False
            explicit_art = explicit_art or inherit.get("xart", False)
            main_flag = bool(g["art"]) or inherit.get("main", False)
        else:
            if inherit is not None:
                cls, val = inherit["ctx"]
            else:
                cls, val = classify_prefix(text, s, ctx)
                if cls == "internal" and ctx_only is not None and not explicit_internal(text, s):
                    cls, val = ctx_only
                if cls == "same_external":
                    same_law = val
                    src = same_law_antecedent(xart_hist, recent["any"], val, ctx)
                    if src is not None and src["ctx"][0] == "external":
                        cls, val = src["ctx"]
                    else:
                        cls, val = "unknown_external", "同"
            implicit = None
            only_rel = False
            main_flag = bool(g["art"]) and not suppl
            if art_key is None:
                if cls != "internal":
                    last_by_gid[my_gid] = {"end": cm.end(), "full": None, "ctx": (cls, val), "suppl": suppl}
                    continue
                art_key = u.a.lo
                implicit = "current-article"
                if u.bare_to_main:
                    main_flag = True
                    implicit = "main-provision"
                elif para_key is None and item_key is not None:
                    para_key = u.pnum
        full = (art_key, para_key, item_key)
        if suppl:
            main_flag = False
        self_ref = cls == "internal" and (scope_note or explicit_internal(text, s) or bool(inherit and inherit.get("self")))
        ext_chain = inherit is not None and inherit["ctx"][0] != "internal"
        paren_origin = inherit is not None and (inherit_paren or inherit.get("paren", False))
        same = {"同条": explicit_art, "同項": explicit_para or (explicit_art and para_key is not None), "同号": item_key is not None}
        entry = {"end": cm.end(), "full": full, "ctx": (cls, val), "suppl": suppl, "xart": explicit_art, "main": main_flag,
                 "self": self_ref, "paren": paren_origin, "same": [k for k, v in same.items() if v]}
        last_by_gid[my_gid] = entry
        recent["any"] = entry
        for k, slot in (("同条", "art"), ("同項", "para"), ("同号", "item")):
            if same[k]:
                recent[slot] = entry
        if same["同条"]:
            xart_hist.append(entry)
        if g["rel"] and only_rel:
            continue
        if relative_only:
            if cls != "internal":
                continue
            if main_flag:
                st = resolve_in_tree(u.main_nodes, full)
                kind = "suppl_to_main"
            else:
                st = resolve_in_tree(u.art_nodes, full)
                kind = "suppl_local"
            result["refs"].append({"loc": loc, "raw": raw_s, "ctx": ctx_s, "kind": kind, "target": key_str(full),
                                   "status": st, "implicit": implicit})
            continue
        rec = {"loc": loc, "raw": raw_s, "ctx": ctx_s, "kind": cls, "target": key_str(full), "implicit": implicit, "suppl": suppl}
        direct = implicit is None and inherit is None and ctx_only is None and same_law is None
        alts = []
        if not direct or cls == "internal":
            if cls != "internal" and same_law is None:
                alts.append(["internal", key_str(full)])
            if not self_ref:
                for lawv in seen_ext[-3:]:
                    if lawv != (val if cls == "external" else None) and (same_law is None or same_kind(same_law, lawv, ctx)):
                        alts.append([lawv, key_str(full)])
            if item_key is not None and not g["para"] and not g["art"] and (paren_origin or not (explicit_art or ext_chain)):
                src = recent["para"]
                if src is not None and src["full"] is not None and src is not entry:
                    sc = src["ctx"]
                    alts.append(["internal" if sc[0] == "internal" else sc[1], key_str((src["full"][0], src["full"][1], item_key))])
                alts.append(["internal", key_str((u.a.lo, u.pnum, item_key))])
        rec["alts"] = alts
        if cls == "external" and val not in seen_ext:
            seen_ext.append(val)
        if cls == "internal":
            if suppl:
                rec["kind"] = "suppl_internal"
                if result.get("suppl_extract"):
                    rec["status"] = "suppl_extract_skip"
                else:
                    rec["status"] = resolve_in_tree(suppl_arts, full) if suppl_arts else "no_original_suppl"
            else:
                rec["status"] = resolve_in_tree(u.art_nodes, full)
        elif cls == "external":
            rec["law"] = val
            rec["status"] = "pending_external"
        elif cls == "unknown_external":
            rec.update({"law": None, "law_hint": val, "status": "law_unresolved", "alts": []})
        else:
            continue
        result["refs"].append(rec)


SAME_LAW_KIND = {"同法": "法", "同令": "令", "同政令": "令", "同省令": "令", "同府令": "令", "同規則": "令"}


def same_kind(tok, law, ctx):
    """False when 同法/同令 cannot name this law: 同令 never names an Act, 同法 never names an order."""
    title = ctx["title_of"].get(law) or ""
    kind = "法" if title.endswith(("法", "法律")) else "令" if title.endswith(("令", "規則")) else None
    return kind is None or SAME_LAW_KIND.get(tok, kind) == kind


def same_law_antecedent(xart_hist, latest, tok, ctx):
    for e in reversed(xart_hist):
        if e["ctx"][0] != "external" or same_kind(tok, e["ctx"][1], ctx):
            return e
    return None if xart_hist else latest


def explicit_internal(text, s):
    seg = re.split(r"[、。「」（）〓]", text[max(0, s - 12):s])[-1]
    return seg.endswith(("この法律", "この政令", "この省令", "この府令", "この規則", "この命令"))


def iter_units(scope, arts, art_nodes, no_article=False):
    for idx, (a, art_el) in enumerate(arts):
        for pi, p in enumerate(art_el.findall("Paragraph")):
            pnum = parse_num_range(p.get("Num", "1"))[0][0]
            yield Unit(scope, a, idx, art_nodes, pi, pnum, None, None, "Paragraph", None, sentences_text(p), no_article)
            for ii, it in enumerate(p.findall("Item")):
                inum = parse_num_range(it.get("Num", "1"))[0]
                yield Unit(scope, a, idx, art_nodes, pi, pnum, ii, inum, "Item", None, sentences_text(it), no_article)
                for sub in it.iter():
                    if sub.tag.startswith("Subitem") and sub.tag[-1].isdigit():
                        yield Unit(scope, a, idx, art_nodes, pi, pnum, ii, inum, sub.tag, None, sentences_text(sub), no_article)


def structural_checks(result, arts):
    seen = set()
    prev = 0
    for a, el in arts:
        if a.lo in seen:
            result["structural"].append({"kind": "duplicate_article", "key": key_str((a.lo, None, None)), "title": a.title})
        seen.add(a.lo)
        if len(a.lo) == 1:
            if a.lo[0] > prev + 1:
                result["structural"].append({"kind": "article_gap", "key": key_str((a.lo, None, None)), "prev": prev, "title": a.title})
            prev = max(prev, a.hi[0])
        if a.title and ":" not in el.get("Num", ""):
            mt = re.match(r"第(" + K + r"条(?:[のノ]" + K + r")*)", a.title)
            if mt and branch_num(mt.group(1).replace("条", "")) != a.lo:
                result["structural"].append({"kind": "title_num_mismatch", "key": key_str((a.lo, None, None)), "title": a.title})
        pseen, pprev = set(), 0
        for p, pel in zip(a.children, el.findall("Paragraph")):
            if p.lo in pseen:
                result["structural"].append({"kind": "duplicate_paragraph", "key": key_str((a.lo, p.lo[0], None))})
            pseen.add(p.lo)
            if p.lo[0] > pprev + 1:
                result["structural"].append({"kind": "paragraph_gap", "key": key_str((a.lo, p.lo[0], None)), "prev": pprev})
            pprev = max(pprev, p.hi[0])
            pn_text = text_of(pel.find("ParagraphNum"))
            if pn_text and p.lo[0] > 1:
                z = pn_text.translate(str.maketrans("０１２３４５６７８９", "0123456789"))
                if z.isdigit() and int(z) != p.lo[0]:
                    result["structural"].append({"kind": "paranum_mismatch", "key": key_str((a.lo, p.lo[0], None)), "shown": pn_text})
            iseen, iprev = set(), 0
            for it, iel in zip(p.children, pel.findall("Item")):
                if it.lo in iseen:
                    result["structural"].append({"kind": "duplicate_item", "key": key_str((a.lo, p.lo[0], it.lo))})
                iseen.add(it.lo)
                if len(it.lo) == 1:
                    if it.lo[0] > iprev + 1:
                        result["structural"].append({"kind": "item_gap", "key": key_str((a.lo, p.lo[0], it.lo)), "prev": iprev})
                    iprev = max(iprev, it.hi[0])
                ititle = text_of(iel.find("ItemTitle"))
                if ititle and ":" not in iel.get("Num", "") and re.fullmatch(K + r"(?:[のノ]" + K + r")*", ititle):
                    if branch_num(ititle) != it.lo:
                        result["structural"].append({"kind": "itemtitle_mismatch", "key": key_str((a.lo, p.lo[0], it.lo)), "shown": ititle})


def tree_json(art_nodes):
    return [{"lo": list(a.lo), "hi": list(a.hi), "del": a.deleted, "title": a.title,
             "p": [{"lo": p.lo[0], "hi": p.hi[0], "del": p.deleted,
                    "i": [{"lo": list(i.lo), "hi": list(i.hi), "del": i.deleted} for i in p.children]}
                   for p in a.children]} for a in art_nodes]


def process_law(args):
    path, idx = args
    titles, lawnums = idx
    law_id = Path(path).stem.split("_")[0]
    try:
        root = ET.parse(path).getroot()
    except ET.ParseError as e:
        return {"law_id": law_id, "file": path, "error": str(e)}
    title = text_of(root.find(".//LawTitle"))
    result = {"law_id": law_id, "title": title, "lawnum": text_of(root.find("LawNum")), "law_type": root.get("LawType"),
              "file": path, "tree": [], "suppl_tree": [], "appdx": [], "refs": [], "structural": [], "abbrev": {}, "text_flags": [], "citations": []}
    main = root.find(".//MainProvision")
    if main is None:
        return result
    body_text = text_of(root.find("LawBody"))
    abbrev = law_abbrevs(body_text, title, law_id, titles, lawnums)
    result["abbrev"] = abbrev
    ctx = {"abbrev": abbrev, "titles": titles, "lawnums": lawnums, "max_title": max(map(len, titles), default=0),
           "title_of": {v: k for k, v in titles.items()}}

    arts, main_no_article = provision_articles(main)
    art_nodes = [a for a, _ in arts]
    result["tree"] = tree_json(art_nodes)
    result["n_articles"] = 0 if main_no_article else len(art_nodes)
    result["no_article"] = main_no_article
    structural_checks(result, arts)
    for ap in root.iter("AppdxTable"):
        result["appdx"].append(ap.get("Num") or "0")

    suppl_nodes = None
    for sp in root.findall(".//SupplProvision"):
        if not sp.get("AmendLawNum"):
            result["suppl_extract"] = sp.get("Extract") == "true"
            suppl_nodes = [a for a, _ in provision_articles(sp)[0]]
            result["suppl_tree"] = tree_json(suppl_nodes)
            break

    for u in iter_units("main", arts, art_nodes, no_article=main_no_article):
        if u.raw:
            u.text = strip_quotes(u.raw)
            extract_unit(result, ctx, u, suppl_nodes, relative_only=False)
    for sp in root.findall(".//SupplProvision"):
        if sp.get("AmendLawNum") or sp.get("Extract") == "true":
            continue
        s_arts, s_no_article = provision_articles(sp)
        for u in iter_units("suppl:original", s_arts, [a for a, _ in s_arts], no_article=s_no_article):
            if u.raw:
                u.text = strip_quotes(u.raw)
                u.main_nodes = art_nodes
                u.bare_to_main = s_no_article and main_no_article
                extract_unit(result, ctx, u, None, relative_only=True)
    return result


def build_index(files):
    titles, lawnums, dup = {}, {}, set()
    for f in files:
        with open(f, "rb") as fh:
            head = fh.read(6000).decode("utf-8", "ignore")
        law_id = Path(f).stem.split("_")[0]
        m = re.search(r"<LawNum>([^<]+)</LawNum>", head)
        if m:
            ln = lawnum_from_text(m.group(1))
            if ln:
                lawnums[ln] = law_id
        t = re.search(r"<LawTitle[^>]*>(.*?)</LawTitle>", head, re.S)
        if t:
            title = re.sub(r"<Rt>.*?</Rt>", "", t.group(1))
            title = re.sub(r"<[^>]+>|\s", "", title)
            if title in titles and titles[title] != law_id:
                dup.add(title)
            titles[title] = law_id
    for d in dup:
        titles.pop(d, None)
    return titles, lawnums, sorted(dup)


def main():
    all_files = [str(XML_DIR / l.strip()) for l in (ROOT / "data" / "current.txt").read_text().splitlines() if l.strip()]
    files = all_files
    if len(sys.argv) > 1:
        files = [f for f in all_files if any(s in f for s in sys.argv[1:])]
    titles, lawnums, dup = build_index(all_files)
    (ROOT / "data" / "index.json").write_text(json.dumps({"titles": titles, "lawnums": lawnums, "dup_titles": dup}, ensure_ascii=False))
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    idx = (titles, lawnums)
    n = 0
    with Pool(14) as pool:
        for res in pool.imap_unordered(process_law, [(f, idx) for f in files], chunksize=4):
            (OUT_DIR / f"{res['law_id']}.json").write_text(json.dumps(res, ensure_ascii=False))
            n += 1
    print("done", n, "titles", len(titles), "lawnums", len(lawnums), "dup_titles", len(dup))


if __name__ == "__main__":
    main()
