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

ABBR_RE = re.compile(r"([^（）「」、。]{2,60}?)(?:（[^（）]*）)?(?:をいう)?。以下(この(?:章|節|款|条|項)(?:及び[^「]{1,20}?)?において)?(?:単に)?「([^」]{1,30})」という")
DEF_RE = re.compile(r"(この(?:法律|政令|省令|府令|規則|命令|編|章|節|款|目|条|項)(?:及び[^、。「]{1,40}?)?)において(?:、)?「([^」]{1,40})」とは、(.{1,300}?)をいう")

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


def unit_of_loc(index, lid, loc):
    scope = "main" if loc["scope"] == "main" else "suppl"
    key = (lid, scope, loc["art"], str(loc["para"]), loc.get("item") or "")
    return index.get(key)


def build_index(units):
    idx = {}
    for n, u in enumerate(units):
        if u["sub"]:
            continue
        k = (u["law"], u["scope"], u["art"], u["para"], u["item"] or "")
        idx.setdefault(k, n)
    return idx


def find_offset(text, raw, ctx):
    """参照の文字列の位置。ctx の中の位置を手がかりに、同じ文字列が複数あるときも正しい方を選ぶ"""
    if ctx and ctx in text:
        base = text.index(ctx)
        i = ctx.find(raw)
        if i >= 0:
            return base + i
    i = text.find(raw)
    return i if i >= 0 else None


def broken_refs(fam, units, idx):
    out = []
    for lid in F.members(fam):
        for ri, r in enumerate(F.extracted(lid)["refs"]):
            if r["kind"] not in REF_KINDS or r["status"] not in BAD:
                continue
            u = unit_of_loc(idx, lid, r["loc"])
            off = find_offset(units[u]["text"], r["raw"], r["ctx"]) if u is not None else None
            tgt = r.get("law") if r["kind"] == "external" else lid
            which = "suppl" if (r["kind"] == "suppl_internal" or (r["kind"] == "external" and r.get("suppl"))) else "main"
            out.append({"check": "broken_ref", "category": "reference", "law": lid, "ref_index": ri, "unit": u, "off": off,
                        "raw": r["raw"], "ctx": r["ctx"], "target_law": tgt, "tree": which, "key": r["target"],
                        "status": r["status"], "implicit": r.get("implicit")})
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


def definitions(units):
    """同じ法令の中で、適用範囲の重なる同じ用語の定義が、食い違う内容で複数ある"""
    defs = {}
    for n, u in enumerate(units):
        if u["scope"] != "main":
            continue
        for m in DEF_RE.finditer(u["text"]):
            defs.setdefault((u["law"], m.group(2)), []).append(
                {"unit": n, "off": m.start(2) - 1, "scope": m.group(1), "body": m.group(3), "struct": u.get("struct", ""),
                 "art": u["art"]})
        for m in ABBR_RE.finditer(u["text"]):
            sc = m.group(2) or "以下"
            defs.setdefault((u["law"], m.group(3)), []).append(
                {"unit": n, "off": m.start(3) - 1, "scope": sc, "body": m.group(1), "struct": u.get("struct", ""),
                 "art": u["art"]})
    out = []
    for (lid, term), ds in defs.items():
        for i in range(len(ds)):
            for j in range(i + 1, len(ds)):
                a, b = ds[i], ds[j]
                if a["body"] == b["body"]:
                    continue
                wide = any(x["scope"].startswith(("この法律", "この政令", "この省令", "この府令", "この規則", "この命令", "以下"))
                           for x in (a, b))
                same = a["struct"] == b["struct"] and a["scope"][:3] == b["scope"][:3]
                if wide or same or a["art"] == b["art"]:
                    out.append({"check": "definition", "category": "logic", "law": lid, "term": term, "unit": a["unit"],
                                "off": a["off"], "defs": [a, b]})
    return out


def main():
    fam = F.arg_family()
    d = F.out_dir(fam)
    units = json.loads((d / "units.json").read_text())
    idx = build_index(units)
    cands = (broken_refs(fam, units, idx) + brackets(units) + item_gaps(fam) + stale_names(units) + expired(units)
             + definitions(units))
    for n, c in enumerate(cands):
        c["id"] = f"M{n:04d}"
    (d / "mech.json").write_text(json.dumps(cands, ensure_ascii=False, indent=1))
    from collections import Counter
    print("機械チェックの候補", len(cands), dict(Counter(c["check"] for c in cands)))


if __name__ == "__main__":
    main()
