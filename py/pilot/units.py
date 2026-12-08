"""系統の各法令を、文言の区分 (項・号・細分・別表) に分けて data/pilot/<系統>/units.json に書く。

区分の ID は「法令ID|範囲|条|項|号|細分」。範囲は main (本則)、suppl (原始附則)、
suppl:<改正法令番号> (改正附則)、appdx:<n> (別表)。
本則の区分には、Lean の木での位置 (条・項・号のリスト上の添字) も付ける。
"""
import json
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from extract import text_of, sentences_text, parse_num_range, provision_articles  # noqa: E402
import family as F  # noqa: E402

SUB_RE = re.compile(r"^Subitem(\d+)$")


def num(el, default="1"):
    lo, hi = parse_num_range(el.get("Num", default))
    s = "_".join(map(str, lo))
    return s if lo == hi else s + "-" + "_".join(map(str, hi))


def walk_subitems(el, path, emit):
    for c in el:
        m = SUB_RE.match(c.tag)
        if m:
            p = path + [num(c)]
            emit(p, sentences_text(c))
            walk_subitems(c, p, emit)


STRUCT = ("Part", "Chapter", "Section", "Subsection", "Division")


def struct_paths(prov):
    """条の要素から、属する編・章・節の見出しの並びへの対応"""
    out = {}

    def walk(el, path):
        for c in el:
            if c.tag in STRUCT:
                t = text_of(c.find(c.tag + "Title"))
                walk(c, path + [t])
            elif c.tag == "Article":
                out[id(c)] = path
    walk(prov, [])
    return out


def provision_units(lid, scope, prov, with_pos):
    arts, no_article = provision_articles(prov)
    paths = struct_paths(prov)
    out = []
    for ai, (node, art_el) in enumerate(arts):
        a = "-" if no_article else num(art_el, "0")
        caption = text_of(art_el.find("ArticleCaption"))
        struct = " > ".join(paths.get(id(art_el), []))
        for pi, p in enumerate(art_el.findall("Paragraph")):
            pn = num(p)

            def add(item, sub, text, ii=None):
                u = {"id": f"{lid}|{scope}|{a}|{pn}|{item or ''}|{'/'.join(sub)}", "law": lid, "scope": scope,
                     "art": a, "para": pn, "item": item, "sub": sub, "caption": caption, "struct": struct, "text": text}
                if with_pos:
                    u["pos"] = [ai, pi, ii]
                out.append(u)

            add(None, [], sentences_text(p))
            for ii, it in enumerate(p.findall("Item")):
                inum = num(it)
                add(inum, [], sentences_text(it), ii)
                walk_subitems(it, [], lambda path, t, inum=inum, ii=ii: add(inum, path, t, ii))
    return out


def appdx_units(lid, root):
    out = []
    for n, t in enumerate(root.iter("AppdxTable")):
        title = text_of(t.find("AppdxTableTitle"))
        rows = []
        for row in t.iter("TableRow"):
            rows.append("｜".join(text_of(c) for c in row.findall("TableColumn")))
        out.append({"id": f"{lid}|appdx:{n}||||", "law": lid, "scope": f"appdx:{n}", "art": None, "para": None,
                    "item": None, "sub": [], "caption": title, "struct": "", "text": "／".join(rows)})
    return out


def law_units(lid):
    root = ET.parse(F.current_paths()[lid]).getroot()
    out = []
    main = root.find(".//MainProvision")
    if main is not None:
        out += provision_units(lid, "main", main, True)
    for sp in root.iter("SupplProvision"):
        amend = sp.get("AmendLawNum")
        scope = "suppl" if not amend else "suppl:" + amend
        out += provision_units(lid, scope, sp, False)
    out += appdx_units(lid, root)
    seen = {}
    for u in out:
        if u["id"] in seen:
            seen[u["id"]] += 1
            u["id"] += f"#{seen[u['id']]}"
        else:
            seen[u["id"]] = 0
    return out


def main():
    fam = F.arg_family()
    units = []
    for lid in F.members(fam):
        us = law_units(lid)
        units += us
        print(lid, F.titles()[lid][:30], "区分", len(us), "字数", sum(len(u["text"]) for u in us))
    (F.out_dir(fam) / "units.json").write_text(json.dumps(units, ensure_ascii=False, indent=0))
    print("合計", len(units), "区分", sum(len(u["text"]) for u in units), "字")


if __name__ == "__main__":
    main()
