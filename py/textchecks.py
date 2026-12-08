import json
import re
import sys
import collections
import xml.etree.ElementTree as ET
from multiprocessing import Pool
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from extract import text_of, sentences_text, parse_num_range, key_str, strip_quotes, provision_articles

ROOT = Path(__file__).resolve().parent.parent
XML_DIR = ROOT / "data" / "xml"

REPEAT_RE = re.compile(r"((?<![もかたこそあどがでの])のの|をを|にに|がが|でで|へへ|、、|。。|，，|ととと|ももも|及び及び|又は又は|並びに並びに|若しくは若しくは|するする|ないない|規定規定|場合場合|第第)")
REPEAT_OK = re.compile(r"(内でできる|でできる限り|負ののれん|ゆでがに|ででき|ががん|ががけ|がが床|ながが|ののしる|のの字|ないない尽|もものふ|ももの節)")
DEF_RE = re.compile(r"(この(?:法律|政令|省令|府令|規則|命令|章|節|款|条)(?:及び[^、。]{1,40}?)?)において(?:、)?「([^」]{1,40})」とは、(.{1,300}?)をいう。")
DEF_ITEM_RE = re.compile(r"^([^　]{1,40})　(.{1,300}?)をいう。")
CTX_WINDOW = 25


def units(main):
    arts, no_article = provision_articles(main)
    for node, art in arts:
        a = "-" if no_article else key_str((node.lo, None, None)).split("/")[0]
        for p in art.findall("Paragraph"):
            pn = parse_num_range(p.get("Num", "1"))[0][0]
            yield a, pn, None, sentences_text(p), p
            for it in p.findall("Item"):
                inum = "_".join(map(str, parse_num_range(it.get("Num", "1"))[0]))
                yield a, pn, inum, sentences_text(it), it
                for sub in it.iter():
                    if sub.tag.startswith("Subitem") and sub.tag[-1].isdigit():
                        yield a, pn, inum, sentences_text(sub), sub


def allowed_repeat(txt, m):
    return any(ok.start() < m.end() and ok.end() > m.start()
               for ok in REPEAT_OK.finditer(txt, max(0, m.start() - 25), m.end() + 25))


def check(path):
    law_id = Path(path).stem.split("_")[0]
    root = ET.parse(path).getroot()
    title = text_of(root.find(".//LawTitle"))
    main = root.find(".//MainProvision")
    out = {"law_id": law_id, "title": title, "brackets": [], "repeats": [], "defs": []}
    if main is None:
        return out
    defs = collections.defaultdict(list)
    def_lead = {}
    for a, pn, inum, txt, el in units(main):
        if not txt:
            continue
        outside = strip_quotes(txt)
        o, c = outside.count("（"), outside.count("）")
        qo, qc = txt.count("「"), txt.count("」")
        if o != c or qo != qc:
            out["brackets"].append({"art": a, "para": pn, "item": inum, "paren": [o, c], "quote": [qo, qc], "sent": txt[:600]})
        for m in REPEAT_RE.finditer(txt):
            if allowed_repeat(txt, m):
                continue
            win = txt[max(0, m.start() - CTX_WINDOW):m.end() + CTX_WINDOW]
            out["repeats"].append({"art": a, "para": pn, "item": inum, "hit": m.group(0), "ctx": win})
        for m in DEF_RE.finditer(txt):
            scope = m.group(1)
            if scope in ("この条", "この章", "この節", "この款"):
                scope = scope + "@" + a
            defs[(scope, m.group(2))].append({"art": a, "para": pn, "item": inum, "def": m.group(3)[:300]})
        if inum is None and re.search(r"において、次の各号に掲げる用語の意義は、", txt):
            sm = re.match(r".*?(この(?:法律|政令|省令|府令|規則|命令|章|節|款|条))において、次の各号に掲げる用語の意義", txt)
            def_lead[(a, pn)] = sm.group(1) if sm else None
        if inum is not None and def_lead.get((a, pn)):
            cols = el.find("ItemSentence")
            columns = cols.findall("Column") if cols is not None else []
            if len(columns) >= 2:
                term = text_of(columns[0])
                body = text_of(columns[1])
                scope = def_lead[(a, pn)]
                if scope in ("この条", "この章", "この節", "この款"):
                    scope = scope + "@" + a
                defs[(scope, term)].append({"art": a, "para": pn, "item": inum, "def": body[:300]})
    for (scope, term), ds in defs.items():
        bodies = {re.sub(r"[\s　]", "", d["def"]) for d in ds}
        if len(ds) > 1 and len(bodies) > 1:
            out["defs"].append({"scope": scope, "term": term, "defs": ds})
    return out


def main():
    files = [str(XML_DIR / l.strip()) for l in (ROOT / "data" / "current.txt").read_text().splitlines() if l.strip()]
    res = []
    with Pool(14) as pool:
        for r in pool.imap(check, files, chunksize=8):
            if r["brackets"] or r["repeats"] or r["defs"]:
                res.append(r)
    (ROOT / "data" / "textchecks.json").write_text(json.dumps(res, ensure_ascii=False))
    print("laws", len(res), "brackets", sum(len(r["brackets"]) for r in res), "repeats", sum(len(r["repeats"]) for r in res),
          "conflicting defs", sum(len(r["defs"]) for r in res))


if __name__ == "__main__":
    main()
