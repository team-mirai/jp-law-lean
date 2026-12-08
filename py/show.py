import sys
import re
import json
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from extract import text_of, parse_num_range

ROOT = Path(__file__).resolve().parent.parent


def law_file(law_id):
    for l in (ROOT / "data" / "current.txt").read_text().splitlines():
        if l.startswith(law_id + "_"):
            return ROOT / "data" / "xml" / l.strip()
    return None


def fmt_article(art):
    out = [text_of(art.find("ArticleCaption")) + " " + text_of(art.find("ArticleTitle"))]
    for p in art.findall("Paragraph"):
        pn = p.get("Num")
        sent = "".join(text_of(s) for s in p.find("ParagraphSentence").iter("Sentence")) if p.find("ParagraphSentence") is not None else ""
        out.append(f"  [項{pn}] {sent}")
        for it in p.findall("Item"):
            isent = it.find("ItemSentence")
            cols = isent.findall("Column") if isent is not None else []
            t = "　".join(text_of(c) for c in cols) if cols else ("".join(text_of(s) for s in isent.iter("Sentence")) if isent is not None else "")
            out.append(f"    [号{it.get('Num')}] {text_of(it.find('ItemTitle'))} {t}")
            for sub in it.iter():
                if sub.tag.startswith("Subitem") and sub.tag[-1].isdigit():
                    ss = sub.find(sub.tag + "Sentence")
                    out.append(f"      [{sub.tag} {sub.get('Num')}] {text_of(sub.find(sub.tag + 'Title'))} {text_of(ss) if ss is not None else ''}")
        if p.find(".//TableStruct") is not None:
            out.append("    [表あり（省略）]")
    return "\n".join(out)


def main():
    args = sys.argv[1:]
    if not args or (args[0] in ("--find", "--list") and len(args) < 2):
        print("usage: show.py LAW_ID [ARTICLE e.g. 52_10] [--suppl] | --list LAW_ID | --find TITLE_SUBSTRING")
        return
    if args[0] == "--find":
        idx = json.load(open(ROOT / "data" / "index.json"))
        for t, lid in idx["titles"].items():
            if args[1] in t:
                print(lid, t)
        return
    if args[0] == "--list":
        f = law_file(args[1])
        if f is None:
            print("law not in current dataset:", args[1])
            return
        root = ET.parse(f).getroot()
        print(text_of(root.find(".//LawTitle")), text_of(root.find("LawNum")), f.name)
        for art in root.find(".//MainProvision").iter("Article"):
            first = art.find(".//Sentence")
            print(art.get("Num"), text_of(art.find("ArticleTitle")), text_of(art.find("ArticleCaption")), "|", len(art.findall("Paragraph")), "項", "|", (text_of(first) if first is not None else "")[:40])
        return
    law_id = args[0]
    f = law_file(law_id)
    if f is None:
        print("law not in current dataset:", law_id)
        return
    root = ET.parse(f).getroot()
    print("#", text_of(root.find(".//LawTitle")), text_of(root.find("LawNum")), "| file:", f.name, "| 版:", f.name.split("_")[1])
    if len(args) == 1:
        return
    want = args[1]
    suppl = "--suppl" in args
    scope = [sp for sp in root.findall(".//SupplProvision") if not sp.get("AmendLawNum")][:1] if suppl else [root.find(".//MainProvision")]
    found = False
    if want in ("-", "0"):
        for sc in scope:
            if sc is not None and sc.find("Article") is None:
                print(fmt_article(sc))
                found = True
    for sc in scope if not found and want != "-" else []:
        for art in sc.iter("Article"):
            lo, hi = parse_num_range(art.get("Num"))
            w = tuple(int(x) for x in want.split("_"))
            if lo <= w <= hi:
                print(fmt_article(art))
                found = True
    if not found:
        nums = [a.get("Num") for sc in scope for a in sc.iter("Article")]
        if want in ("-", "0"):
            print(f"(条を置かない項はこの版に存在しない。条: {nums[:30]})")
            return
        w = tuple(int(x) for x in want.split("_"))
        near = [n for n in nums if n.split(":")[0].split("_")[0] == str(w[0])]
        print(f"(条 {want} はこの版に存在しない。同じ条番号の枝番: {near[:30]})")


if __name__ == "__main__":
    main()
