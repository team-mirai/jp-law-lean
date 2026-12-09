"""独立の再計算: 抽出 (extract.py)・区分分け (units.py)・生成 (gen_lean.py) のコードを使わず、XML を直接読み直して照合する。

    python3 py/pilot/recompute.py appi

確かめること:
1. Lean に入れた文言 (units.json) が、XML から別に組み立てた文言と一字一句一致する
2. 証明した参照 (out/refs.jsonl) の参照先が、参照先法令の XML に削除されずにある
3. 参照先の無い誤り (faults.json の brokenRef) の参照先が、XML に本当に無い
4. 誤りの引用と規範の引用が、XML から組み立てた文言のその位置にある
5. すべての区分に規範がある
6. 略称・題名・「同法」を経由する参照 (LawRef): 参照先の法令の XML の法令番号・題名が、略称の定義の法令番号・
   法令を示す語と一致し、略称の適用範囲 [lo, hi) の区分がすべて XML の同じ章 (または本則) の条に属し、
   法令を示す語と参照の間 (「」の外) に、どの法令の題名 (data/index.json) も系統の略称も現れない
7. 拾った定義 (defs.json) の用語が、XML から組み立てた文言のその位置に定義の形で書かれている (「」とは・「」と・用語（)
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


def kanji_val(ds):
    """漢数字 → 整数 (生成器とは別に書いたもの)"""
    tot, cur = 0, 0
    for c in ds:
        if c in "〇一二三四五六七八九":
            cur = cur * 10 + "〇一二三四五六七八九".index(c)
        else:
            tot += (cur or 1) * {"十": 10, "百": 100, "千": 1000}[c]
            cur = 0
    return tot + cur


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
        q = ev.get("quote") or ev.get("raw") or ("「" + ev["x"] + "」" if ev["kind"] == "substMissing" else None)
        if q is not None:
            res["quotes"]["n"] += 1
            t = re_text[ev["u"]] or ""
            if not t.startswith(q, ev["off"]):
                res["quotes"]["not_found"].append(f["id"])
        if ev["kind"] == "reading2":
            res["quotes"]["n"] += 1
            if not (re_text[ev["u2"]] or "").startswith(ev["quote2"], ev["off2"]):
                res["quotes"]["not_found"].append(f["id"] + ":2")
        if ev["kind"] == "substMissing":
            # 読み替える文言が、XML から組み立てた参照先の区分のどれにも無い
            res.setdefault("subst", {"n": 0, "present": []})
            res["subst"]["n"] += 1
            if any(ev["x"] in (re_text[t] or "") for t in ev["targets"]):
                res["subst"]["present"].append(f["id"])
    for n in norms:
        res["quotes"]["n"] += 1
        t = re_text[n["u"]] or ""
        if not t.startswith(n["quote"], n["off"]):
            res["quotes"]["not_found"].append(f"norm@{n['u']}:{n['off']}")
    # 6. 略称・題名・「同法」を経由する参照
    idx = json.loads((d / "lean_index.json").read_text())
    lr = json.loads((d / "lawrefs.json").read_text()) if (d / "lawrefs.json").exists() else {"aliases": []}
    aliases = lr["aliases"]
    res["lawrefs"] = {"n": 0, "problems": []}
    all_titles = [t for t in json.loads((DATA / "index.json").read_text())["titles"] if len(t) >= 3]
    # 法令の略称: 括弧書が法令番号で始まるか、括弧の直前が法令の題名であるもの。法令ごとに集める
    alias_names = {}
    era = re.compile(r"(?:明治|大正|昭和|平成|令和)(?:元|[一二三四五六七八九十百千〇]+)年")
    for u, t in zip(units, re_text):
        for m in re.finditer(r"（([^（）]*?)以下[^「」。（）]{0,30}?「([^」]{1,40})」という", t or ""):
            if era.match(m.group(1)) or any(t[:m.start()].endswith(x) for x in all_titles):
                alias_names.setdefault(u["law"], set()).add(m.group(2))

    def chapter_arts(root):
        """条番号 → 属する章の通し番号 (章が無ければ 0)"""
        out = {}
        mp = root.find(".//MainProvision")
        chs = mp.findall("Chapter")
        if not chs:
            return {a.get("Num"): 0 for a in mp.iter("Article")}
        for k, ch in enumerate(chs):
            for a in ch.iter("Article"):
                out[a.get("Num")] = k
        return out

    def struct_arts(root):
        """条番号 → (章, 節, 款, 目) の通し番号の組 (無い階層は -1)"""
        out = {}
        mp = root.find(".//MainProvision")

        def walk(el, path):
            for k, c in enumerate(el):
                if c.tag in ("Chapter", "Section", "Subsection", "Division"):
                    walk(c, path + [(c.tag, k)])
                elif c.tag == "Article":
                    out[c.get("Num")] = tuple(path)
        walk(mp, [])
        return out

    def xml_head(lid):
        r = ET.parse(xml_path(lid)).getroot()
        return flat(r.find(".//LawNum")), flat(r.find(".//LawTitle")), r
    heads = {}

    def qdepth(s):
        dd = 0
        for c in s:
            dd = dd + 1 if c == "「" else (max(dd - 1, 0) if c == "」" else dd)
        return dd
    for r in idx.get("lawref_list", []):
        res["lawrefs"]["n"] += 1
        p = []
        if r["tgt"] not in heads:
            heads[r["tgt"]] = xml_head(r["tgt"])
        num, title, troot = heads[r["tgt"]]
        k = r["key"]
        key = "_".join(map(str, k[0])) + "/" + ("" if k[1] is None else str(k[1])) + "/" + ("" if k[2] is None else "_".join(map(str, k[2])))
        if target_state(troot, key) != "ok":
            p.append("参照先が XML に無い")
        t = re_text[r["u"]] or ""
        if not t.startswith(r["raw"], r["off"]) or not t.startswith(r["name"], r["poff"]) or qdepth(t[:r["poff"]]):
            p.append("文字列の位置")
        if r["via"] == "title" and r["name"] != title:
            p.append("題名が XML と違う")
        if r["via"] == "alias":
            a = aliases[r["alias"]]
            if a["num"] != num:
                p.append("略称の法令番号が XML と違う")
            if not (re_text[a["u"]] or "").startswith(a["text"], a["off"]):
                p.append("略称の定義の位置")
            src_root = roots[units[a["u"]]["law"]]
            chap = chapter_arts(src_root)
            want = chap.get(units[a["u"]]["art"].replace("_", "_"))
            # 範囲の種類を、略称の定義の文言から読み直す (lawrefs.py の読みに頼らない)
            sm = re.match(r".*?。以下(この(章|節|款|目|条|項))?", a["text"])
            kind = {"章": "chapter", "節": "section", "款": "section", "目": "section", "条": "article", "項": "para",
                    None: "law"}[sm.group(2) if sm else None]
            if kind != a["scope"]:
                p.append(f"略称の範囲の種類が文言と違う ({kind} と {a['scope']})")
            sarts = struct_arts(src_root)
            depth = {"節": 2, "款": 3, "目": 4}.get(sm.group(2) if sm else None)
            for j in range(a["lo"], a["hi"]):
                uj = units[j]
                if uj["law"] != units[a["u"]]["law"] or uj["scope"] != "main":
                    p.append(f"略称の範囲に本則以外の区分 {j}")
                    break
                if a["scope"] == "chapter" and chap.get(uj["art"]) != want:
                    p.append(f"略称の範囲に章の外の区分 {j}")
                    break
                if a["scope"] in ("article", "para") and uj["art"] != units[a["u"]]["art"]:
                    p.append(f"略称の範囲に条の外の区分 {j}")
                    break
                if a["scope"] == "para" and uj["para"] != units[a["u"]]["para"]:
                    p.append(f"略称の範囲に項の外の区分 {j}")
                    break
                if depth and sarts.get(uj["art"], ())[:depth] != sarts.get(units[a["u"]]["art"], ())[:depth]:
                    p.append(f"略称の範囲に{sm.group(2)}の外の区分 {j}")
                    break
            if a["u"] == r["u"] and a["off"] + len(a["text"]) > r["poff"]:
                p.append("同じ区分で略称の定義より前")
            if not (a["lo"] <= r["u"] < a["hi"]):
                p.append("参照が略称の範囲の外")
        end = r["off"] - (len(r["same_word"]) if r["link"] == "same" else 0)
        if r["link"] == "adjacent":
            if r["poff"] + len(r["name"]) != r["off"]:
                p.append("直後でない")
        else:
            seg_start = r["poff"] + len(r["name"])
            dd = qdepth(t[:seg_start])
            seg = t[seg_start:end]
            for i, c in enumerate(seg):
                if dd == 0:
                    hit = [x for x in sorted(alias_names.get(r["law"], ())) + ["この法律", "この政令", "この命令", "この規則"]
                           if seg.startswith(x, i)]
                    hit += [x for x in all_titles if seg.startswith(x, i)] if not hit else []
                    if hit:
                        p.append(f"間に別の法令名 {hit[0]}")
                        break
                dd = dd + 1 if c == "「" else (max(dd - 1, 0) if c == "」" else dd)
        # 参照の文字列の直後に番号の続き (漢数字、「の二」、「第…」) が無い
        nxt = t[r["off"] + len(r["raw"]):r["off"] + len(r["raw"]) + 2]
        if re.match(r"[一二三四五六七八九十百千〇]|[の第][一二三四五六七八九十百千〇]", nxt):
            p.append("文字列の直後に番号が続く")
        if r["link"] == "carried":
            # 法令を示す語から参照までの間で、括弧書の外へ出ない (「…を除く。）、第三十条」は別の文脈)、附則・別表を挟まない
            mid = re.sub(r"「[^「」]*」", "", t[r["poff"] + len(r["name"]):r["off"]])
            dd = 0
            for c in mid:
                dd += 1 if c == "（" else (-1 if c == "）" else 0)
                if dd < 0:
                    p.append("引き継ぎが括弧書の外へ出る")
                    break
            if "附則" in mid or "別表" in mid:
                p.append("引き継ぎが附則・別表を挟む")
            # 並びの先頭から参照までの間で文が切れない (「…を除く。第十六条…」の第十六条は別の文の参照)
            ch = r.get("chain") or []
            if ch and "。" in re.sub(r"「[^「」]*」", "", t[ch[0][0]:r["off"]]):
                p.append("引き継ぎが文の切れ目をまたぐ")
            # 書かれていない条は、法令を示す語より後で参照より前の、「」の外で最後に書かれた「第…条」と同じ
            if not re.match(r"第[一二三四五六七八九十百千〇]+条", r["raw"]):
                seg_start = r["poff"] + len(r["name"])
                last = None
                for m in re.finditer(r"第([一二三四五六七八九十百千〇]+)条((?:の[一二三四五六七八九十百千〇]+)*)", t[:r["off"]]):
                    if m.start() >= seg_start and qdepth(t[:m.start()]) == 0:
                        last = [kanji_val(m.group(1))] + [kanji_val(x) for x in re.findall(r"[一二三四五六七八九十百千〇]+", m.group(2))]
                if last != list(k[0]):
                    p.append(f"引き継いだ条が違う ({last} と {k[0]})")
        if p:
            res["lawrefs"]["problems"].append({"law": r["law"], "u": r["u"], "off": r["off"], "raw": r["raw"], "problems": p})
    # 7. 拾った定義の用語が、XML から組み立てた文言のその位置にある
    res["defs"] = {"n": 0, "not_found": []}
    dp = d / "defs.json"
    if dp.exists():
        for x in json.loads(dp.read_text())["defs"]:
            res["defs"]["n"] += 1
            t = re_text[x["u"]] or ""
            q = {"toha": "「" + x["term"] + "」とは", "ika": "「" + x["term"] + "」と", "inline": x["term"] + "（",
                 "limit": x["term"] + "（", "other": x["term"] + "（", "kakugo": x["term"] + "　"}[x["form"]]
            if not t.startswith(q, x["off"]):
                res["defs"]["not_found"].append(f"{x['u']}:{x['off']}:{x['term']}")
    covered = {n["u"] for n in norms}
    res["norm_cover"]["uncovered"] = [u["id"] for k, u in enumerate(units) if k not in covered]
    (d / "recompute_results.json").write_text(json.dumps(res, ensure_ascii=False, indent=1))
    print(f"文言 {len(units)} 区分、不一致 {len(res['units']['text_mismatch'])}")
    print(f"参照 {res['refs']['n']} 件 (本則あて)、XML で参照先が見つからない {len(res['refs']['target_not_found'])}")
    print(f"参照先の無い誤り {res['broken_refs']['n']} 件、XML では参照先がある {len(res['broken_refs']['actually_present'])}")
    print(f"引用 {res['quotes']['n']} 件、XML から組み立てた文言のその位置に無い {len(res['quotes']['not_found'])}")
    print(f"規範の無い区分 {len(res['norm_cover']['uncovered'])}")
    print(f"略称・題名経由の参照 {res['lawrefs']['n']} 件、食い違い {len(res['lawrefs']['problems'])}")
    print(f"定義 {res['defs']['n']} 件、XML から組み立てた文言のその位置に用語が無い {len(res['defs']['not_found'])}")
    for x in res["lawrefs"]["problems"]:
        print("  ", x)


if __name__ == "__main__":
    main()
