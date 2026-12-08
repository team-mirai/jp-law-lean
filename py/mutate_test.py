import json
import random
import re
import sys
import collections
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import extract as E
from lint import lint

ROOT = Path(__file__).resolve().parent.parent
OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "data" / "mutants"
TRIALS = int(sys.argv[2]) if len(sys.argv) > 2 else 40
random.seed(42)

DIG = "〇一二三四五六七八九"


def to_kanji(n):
    if n == 0:
        return "〇"
    out = ""
    for val, ch in ((1000, "千"), (100, "百"), (10, "十")):
        q, n = divmod(n, val)
        if q:
            out += ("" if q == 1 else DIG[q]) + ch
    if n:
        out += DIG[n]
    return out


def plain_sentences(art):
    for s in art.iter("Sentence"):
        if len(s) == 0 and s.text:
            yield s


def main_articles(root):
    m = root.find(".//MainProvision")
    return list(m.iter("Article")) if m is not None else []


def art_key(art):
    return E.key_str((E.parse_num_range(art.get("Num", "0"))[0], None, None)).split("/")[0]


def unit_of(art, s):
    for p in art.findall("Paragraph"):
        pn = E.parse_num_range(p.get("Num", "1"))[0][0]
        for it in p.findall("Item"):
            if any(x is s for x in it.iter("Sentence")):
                return pn, "_".join(map(str, E.parse_num_range(it.get("Num", "1"))[0]))
        if any(x is s for x in p.iter("Sentence")):
            return pn, None
    return None


def issue_sig(i):
    r = i["ref"]
    loc = r.get("loc", {})
    where = (r["para"], r["item"]) if i["type"] == "bracket" else r.get("raw", r.get("hit", ""))
    return (i["type"], str(loc.get("art", r.get("art", ""))), where)


def mutate(kind, path, res):
    tree = ET.parse(path)
    root = tree.getroot()
    arts = main_articles(root)
    if not arts:
        return None
    if kind == "dangling_internal":
        refs = [r for r in res["refs"] if r["kind"] == "internal" and r["status"] == "ok" and r["implicit"] is None
                and re.fullmatch(r"第[一二三四五六七八九十百千]+条", r["raw"]) and r["loc"]["scope"] == "main"]
        random.shuffle(refs)
        maxart = max(E.parse_num_range(a.get("Num", "0"))[1][0] for a in arts)
        for r in refs:
            for a in arts:
                if art_key(a) != r["loc"]["art"]:
                    continue
                for s in plain_sentences(a):
                    if r["raw"] in s.text:
                        new = "第" + to_kanji(maxart + 37) + "条"
                        s.text = s.text.replace(r["raw"], new, 1)
                        return tree, {"art": r["loc"]["art"], "expect": {"missing_article"}, "raw": new}
        return None
    if kind == "deleted_target":
        refs = [r for r in res["refs"] if r["kind"] == "internal" and r["status"] == "ok" and r["target"].endswith("//")
                and r["loc"]["scope"] == "main"]
        random.shuffle(refs)
        for r in refs:
            tgt = r["target"].split("/")[0]
            if tgt == r["loc"]["art"]:
                continue
            for a in arts:
                if art_key(a) == tgt and ":" not in a.get("Num", ""):
                    for p in list(a.findall("Paragraph")):
                        a.remove(p)
                    p = ET.SubElement(a, "Paragraph", {"Num": "1"})
                    ET.SubElement(p, "ParagraphNum")
                    ps = ET.SubElement(p, "ParagraphSentence")
                    ET.SubElement(ps, "Sentence", {"Num": "1"}).text = "削除"
                    return tree, {"art": r["loc"]["art"], "expect": {"deleted_article"}, "raw": r["raw"]}
        return None
    if kind == "no_antecedent":
        random.shuffle(arts)
        for a in arts:
            ps = a.findall("Paragraph")
            if not ps:
                continue
            ss = list(plain_sentences(ps[0]))
            if ss and "前項" not in ss[0].text and not E.is_deleted_text(ss[0].text):
                ss[0].text = "前項の規定にかかわらず、" + ss[0].text
                return tree, {"art": art_key(a), "expect": {"relative_no_antecedent"}, "raw": "前項"}
        return None
    if kind == "repeat":
        random.shuffle(arts)
        for a in arts:
            for s in plain_sentences(a):
                m = re.search(r"[^を]を[^を]", s.text)
                if m:
                    i = m.start() + 1
                    s.text = s.text[:i] + "を" + s.text[i:]
                    return tree, {"art": art_key(a), "expect": {"repeat"}, "raw": "をを"}
        return None
    if kind == "missing_dai":
        random.shuffle(arts)
        for a in arts:
            for s in plain_sentences(a):
                m = re.search(r"(?<=[^第〇一二三四五六七八九十百千])第([一二三四五六七八九十百千]+条)(?=第[一二三四五六七八九十百千]+[項号])", s.text)
                if m:
                    s.text = s.text[:m.start()] + m.group(1) + s.text[m.end():]
                    return tree, {"art": art_key(a), "expect": {"missing_dai"}, "raw": m.group(1)}
        return None
    if kind == "bracket":
        random.shuffle(arts)
        for a in arts:
            for s in plain_sentences(a):
                if "）" in s.text and "「" not in s.text:
                    i = s.text.index("）")
                    s.text = s.text[:i] + s.text[i + 1:]
                    return tree, {"art": art_key(a), "expect": {"bracket"}, "raw": unit_of(a, s)}
        return None


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    files = [ROOT / "data" / "xml" / l.strip() for l in (ROOT / "data" / "current.txt").read_text().splitlines() if l.strip()]
    big = []
    for f in random.sample(files, 1500):
        if f.stat().st_size > 30000:
            big.append(f)
    kinds = ["dangling_internal", "deleted_target", "no_antecedent", "repeat", "missing_dai", "bracket"]
    stats = collections.defaultdict(lambda: {"trials": 0, "detected": 0, "extra_new_issues": 0})
    examples = collections.defaultdict(list)
    pool = big[:]
    random.shuffle(pool)
    it = iter(pool * 3)
    for kind in kinds:
        n = 0
        while n < TRIALS:
            f = next(it, None)
            if f is None:
                raise SystemExit(f"{kind}: 変異を入れられる法令が足りない（{n}/{TRIALS} 回）")
            res0, iss0 = lint(f)
            m = mutate(kind, f, res0)
            if not m:
                continue
            tree, info = m
            mp = OUT / f"{f.name.split('_')[0]}_{kind.replace('_', '')}{n}.xml"
            tree.write(mp, encoding="utf-8", xml_declaration=True)
            res1, iss1 = lint(mp)
            before = collections.Counter(issue_sig(i) for i in iss0)
            after = collections.Counter(issue_sig(i) for i in iss1)
            new = after - before
            at_raw = (lambda w: w == info["raw"]) if kind == "bracket" else (lambda w: info["raw"] in w)
            targeted = lambda sig: sig[0] in info["expect"] and sig[1] == info["art"] and at_raw(sig[2])
            hit = any(targeted(sig) for sig in new.elements())
            st = stats[kind]
            st["trials"] += 1
            st["detected"] += int(hit)
            st["extra_new_issues"] += sum(1 for sig in new.elements() if not targeted(sig))
            if len(examples[kind]) < 3:
                examples[kind].append({"law": res0["title"], "art": info["art"], "raw": info["raw"], "detected": hit, "new": [list(s) for s in new.elements()][:5]})
            mp.unlink()
            n += 1
    out = {"per_kind": {k: dict(v, recall=round(v["detected"] / v["trials"], 3)) for k, v in stats.items()}, "examples": examples}
    (ROOT / "data" / "mutation_results.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps(out["per_kind"], ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
