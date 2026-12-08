"""独立の再計算: 抽出 (extract.py)・区分分け (units.py)・生成 (gen_lean.py) のコードを使わず、XML を直接読み直して照合する。

    python3 py/pilot/recompute.py appi

確かめること:
1. Lean に入れた文言 (units.json) が、XML から別に組み立てた文言と一字一句一致する
2. 証明した参照 (out/refs.jsonl) の参照先が、参照先法令の XML に削除されずにある
3. 参照先の無い誤り (faults.json の brokenRef) の参照先が、XML に本当に無い
4. 誤りの引用と規範の引用が、XML から組み立てた文言のその位置にある
5. すべての区分に規範がある
結果は data/pilot/<系統>/recompute_results.json。
"""
import json
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
DATA = ROOT / "data"


def xml_path(lid):
    for line in (DATA / "current.txt").read_text().split():
        if line.startswith(lid + "_"):
            return DATA / "xml" / line
    raise KeyError(lid)


def flat(el):
    """要素の文字 (ルビの読みを除き、空白を取り除く)"""
    if el is None:
        return ""
    out = []

    def go(n):
        if n.tag == "Rt":
            return
        out.append(n.text or "")
        for c in n:
            go(c)
            out.append(c.tail or "")
    go(el)
    return re.sub(r"\s+", "", "".join(out))


def own_sentence(el):
    """区分そのものの文 (子の号や細分の文を含めない)"""
    for c in el:
        if c.tag.endswith("Sentence") and c.tag != "Sentence":
            cols = c.findall("Column")
            if cols:
                return "　".join(flat(x) for x in cols)
            return "".join(flat(s) for s in c.iter("Sentence"))
    return ""


def num_tuple(s):
    return tuple(int(x) for x in s.split("_"))


def num_range(s):
    a, _, b = (s or "1").partition(":")
    return num_tuple(a), num_tuple(b or a)


def contains(el, key):
    lo, hi = num_range(el.get("Num"))
    return lo <= key <= hi


def is_deleted(el):
    return own_sentence(el) in ("削除", "削除。") and el.find("Item") is None and not any(
        c.tag.startswith("Subitem") for c in el)


def all_text_units(lid):
    """(範囲, 条, 項, 号, 細分の並び) → 文言"""
    root = ET.parse(xml_path(lid)).getroot()
    out = {}

    def prov(scope, p):
        arts = [a for a in p.iter("Article")]
        groups = [(a.get("Num"), a.findall("Paragraph")) for a in arts] if arts else [("-", [x for x in p.iter("Paragraph")])]
        for anum, paras in groups:
            a = "-" if anum == "-" else anum.replace(":", "-")
            for pe in paras:
                pn = pe.get("Num", "1").replace(":", "-")
                out[(scope, a, pn, "", "")] = own_sentence(pe)
                for it in pe.findall("Item"):
                    inum = it.get("Num", "1").replace(":", "-")
                    out[(scope, a, pn, inum, "")] = own_sentence(it)

                    def subs(el, path):
                        for c in el:
                            if re.fullmatch(r"Subitem\d+", c.tag):
                                pth = path + [c.get("Num", "1").replace(":", "-")]
                                out[(scope, a, pn, inum, "/".join(pth))] = own_sentence(c)
                                subs(c, pth)
                    subs(it, [])
    main = root.find(".//MainProvision")
    if main is not None:
        prov("main", main)
    for sp in root.iter("SupplProvision"):
        prov("suppl" if not sp.get("AmendLawNum") else "suppl:" + sp.get("AmendLawNum"), sp)
    for n, t in enumerate(root.iter("AppdxTable")):
        rows = ["｜".join(flat(c) for c in r.findall("TableColumn")) for r in t.iter("TableRow")]
        out[(f"appdx:{n}", "", "", "", "")] = "／".join(rows)
    return root, out


def target_state(root, key):
    """参照先の状態: ok / missing / deleted (本則だけを見る)"""
    a, p, i = key.split("/")
    main = root.find(".//MainProvision")
    art = next((x for x in main.iter("Article") if contains(x, num_tuple(a))), None)
    if art is None:
        return "missing"
    paras = art.findall("Paragraph")
    if all(is_deleted(x) for x in paras) and paras:
        return "deleted"
    if not p and not i:
        return "ok"
    if p:
        pe = next((x for x in paras if contains(x, (int(p),))), None)
        if pe is None:
            return "missing"
        if is_deleted(pe):
            return "deleted"
        cands = [pe]
    else:
        cands = paras
    if not i:
        return "ok"
    items = [it for pe in cands for it in pe.findall("Item") if contains(it, num_tuple(i))]
    if not items:
        return "missing"
    return "ok" if any(not is_deleted(it) for it in items) else "deleted"


def main():
    fam = sys.argv[1] if len(sys.argv) > 1 else "appi"
    d = DATA / "pilot" / fam
    units = json.loads((d / "units.json").read_text())
    faults = json.loads((d / "faults.json").read_text())
    norms = json.loads((d / "reading.json").read_text())["norms"]
    refs = [json.loads(x) for x in (d / "out" / "refs.jsonl").read_text().splitlines()]
    res = {"units": {"n": len(units), "text_mismatch": []}, "refs": {"n": 0, "target_not_found": []},
           "broken_refs": {"n": 0, "actually_present": []}, "quotes": {"n": 0, "not_found": []},
           "norm_cover": {"uncovered": []}}
    roots, texts = {}, {}
    for lid in sorted({u["law"] for u in units} | {r["target_law_id"] for r in refs}
                      | {f["evidence"].get("tgt") for f in faults if f["evidence"].get("tgt")}):
        roots[lid], texts[lid] = all_text_units(lid)

    def unit_key(u):
        _, scope, a, p, i, s = u["id"].split("#")[0].split("|")
        return (scope, a, p, i, s)
    re_text = []
    for u in units:
        t = texts[u["law"]].get(unit_key(u))
        re_text.append(t)
        if t != u["text"]:
            res["units"]["text_mismatch"].append(u["id"])
    for r in refs:
        if r["target_tree"] != "main":
            continue
        res["refs"]["n"] += 1
        if target_state(roots[r["target_law_id"]], r["target_key"]) != "ok":
            res["refs"]["target_not_found"].append(r["ref_id"])
    for f in faults:
        ev = f["evidence"]
        if ev["kind"] == "brokenRef" and ev["which"] == "main":
            res["broken_refs"]["n"] += 1
            k = ev["key"]
            key = "_".join(map(str, k[0])) + "/" + ("" if k[1] is None else str(k[1])) + "/" + ("" if k[2] is None else "_".join(map(str, k[2])))
            if target_state(roots[ev["tgt"]], key) == "ok":
                res["broken_refs"]["actually_present"].append(f["id"])
        q = ev.get("quote") or ev.get("raw")
        if q is not None:
            res["quotes"]["n"] += 1
            t = re_text[ev["u"]] or ""
            if not t.startswith(q, ev["off"]):
                res["quotes"]["not_found"].append(f["id"])
    for n in norms:
        res["quotes"]["n"] += 1
        t = re_text[n["u"]] or ""
        if not t.startswith(n["quote"], n["off"]):
            res["quotes"]["not_found"].append(f"norm@{n['u']}:{n['off']}")
    covered = {n["u"] for n in norms}
    res["norm_cover"]["uncovered"] = [u["id"] for k, u in enumerate(units) if k not in covered]
    (d / "recompute_results.json").write_text(json.dumps(res, ensure_ascii=False, indent=1))
    print(f"文言 {len(units)} 区分、不一致 {len(res['units']['text_mismatch'])}")
    print(f"参照 {res['refs']['n']} 件 (本則あて)、XML で参照先が見つからない {len(res['refs']['target_not_found'])}")
    print(f"参照先の無い誤り {res['broken_refs']['n']} 件、XML では参照先がある {len(res['broken_refs']['actually_present'])}")
    print(f"引用 {res['quotes']['n']} 件、XML から組み立てた文言のその位置に無い {len(res['quotes']['not_found'])}")
    print(f"規範の無い区分 {len(res['norm_cover']['uncovered'])}")


if __name__ == "__main__":
    main()
