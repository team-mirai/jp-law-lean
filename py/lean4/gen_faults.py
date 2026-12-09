"""期間 4 段 B: 確定した不整合 (data/full/final.json) に、Lean で確かめられる証拠を付ける。

入力
  - data/full/final.json: 確定 4,239 件
  - data/xml/: 法令 XML (基準日の版。`fetch_xml.py` で取得)。区分の文言は `py/pilot/units.py` で作る (全法令の読解と同じ)
  - lean/JpLaw/Data/D*.lean: 法令の木と、題名・法令番号 (定義の直前の文書コメント)
  - data/lean_index.json: 参照切れ (`fail_*`) と相手の無い相対参照 (`noante_*`) の定理
  - data/census/defs/*.json: 定義の検査の候補 (定義の位置と範囲の句)
  - py/pilot/abolished.json: 廃止された機関・法令の名
出力
  - lean/JpLaw/Full/Faults/F<nnn>.lean: 区分の文言と、確定 1 件ごとの証拠 `ev_<ID>` と定理 `f_<ID>`
  - lean/JpLaw/Full/Faults.lean: 全 F モジュールを import する
  - data/lean4/faults.json: 確定 1 件ごとの証拠の形・定理名・知り方と、形を弱めたときの理由

証拠の形は `lean/JpLaw/Full/Evidence.lean` を参照。どの形も、Python に写した判定で通ることを確かめてから出す。
通らないときは、より弱い形 (引用の一致だけ) に落とし、理由を索引に残す。
"""
import collections
import glob
import hashlib
import json
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "py"))
sys.path.insert(0, str(ROOT / "py" / "pilot"))
sys.path.insert(0, str(ROOT / "py" / "lean4"))
from units import law_units  # noqa: E402
from gen_lean import agrees, balanced, cl, s_lit, lst, key_term, abolished_term, kanji_val  # noqa: E402  パイロット
from gen_kernel import load_trees, resolve, parse_key, covers  # noqa: E402

LEAN = ROOT / "lean" / "JpLaw"
OUT = LEAN / "Full" / "Faults"
INDEX = ROOT / "data" / "lean4" / "faults.json"
CHARS_PER_MODULE = 400_000
ITEMS_PER_MODULE = 150

ST = {"missing_article": "missingArticle", "deleted_article": "deletedArticle", "missing_paragraph": "missingPara",
      "deleted_paragraph": "deletedPara", "missing_item": "missingItem", "deleted_item": "deletedItem"}
CATEGORY = {"reference": "reference", "wording": "wording", "logic": "logic", "outdated": "outdated",
            "numbering": "wording"}
KD = {"〇": 0, "一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6, "七": 7, "八": 8, "九": 9}
KNUM = set("〇一二三四五六七八九十百千")


# ---- Lean の判定の写し ----

def occurs_at(s, off, q):
    return bool(q) and off >= 0 and s[off:off + len(q)] == q


def kanji(n):
    d = "〇一二三四五六七八九"
    if n < 10:
        return d[n] if n > 0 else ""
    return ("" if n // 10 == 1 else d[n // 10]) + "十" + (d[n % 10] if n % 10 else "")


def rel_word(need, unit):
    c = {"art": "条", "para": "項", "item": "号"}[unit]
    if need is None:
        return "次" + c
    return "前" + c if need == 1 else "前" + kanji(need) + c


def span(lo, hi):
    if len(lo) == len(hi) and lo[:-1] == hi[:-1]:
        return max(hi[-1] - lo[-1], 0) + 1
    return 1


def find_idx(xs, k):
    return next((n for n, x in enumerate(xs) if covers(x["lo"], x["hi"], k)), None)


def para_idx(a, pn):
    return next((n for n, p in enumerate(a["p"]) if p["lo"] <= pn <= p["hi"]), None)


def rel_gap_holds(t, art, pn, ik, unit, need):
    ai = find_idx(t, art)
    if ai is None:
        return False
    if unit == "art":
        return ai + 1 == len(t) if need is None else sum(span(x["lo"], x["hi"]) for x in t[:ai]) < need
    a = t[ai]
    pi = para_idx(a, pn)
    if pi is None:
        return False
    if unit == "para":
        return pi + 1 == len(a["p"]) if need is None else sum(x["hi"] - x["lo"] + 1 for x in a["p"][:pi]) < need
    items = a["p"][pi]["i"]
    ii = find_idx(items, ik)
    if ii is None:
        return False
    return ii + 1 == len(items) if need is None else sum(span(x["lo"], x["hi"]) for x in items[:ii]) < need


def num_str(ns):
    return "_".join(str(n) for n in ns)


def fields(uid):
    return uid.split("|")


# ---- 入力 ----

def titles_nums():
    """Data モジュールの文書コメントから、法令 ID → (題名, 法令番号)"""
    out = {}
    for f in sorted((LEAN / "Data").glob("D*.lean")):
        prev = None
        for line in f.read_text().splitlines():
            m = re.match(r"^def T_([0-9A-Z]{15})_0 : Tree", line)
            if m and prev:
                d = re.match(r"^/-- (.*) \((.*)\) -/$", prev)
                if d:
                    out[m.group(1)] = (d.group(1), d.group(2))
            if line.startswith("/--"):
                prev = line
    return out


def def_candidates(ids):
    out = {}
    for f in sorted(glob.glob(str(ROOT / "data" / "census" / "defs" / "*.json"))):
        for c in json.load(open(f))["candidates"]:
            if c["id"] in ids:
                out[c["id"]] = c
    return out


class Units:
    def __init__(self):
        self.cache = {}

    def law(self, lid):
        if lid not in self.cache:
            us = law_units(lid)
            self.cache[lid] = (us, {u["id"]: u for u in us})
        return self.cache[lid]


def locate(text, raw, ctx):
    """`raw` の位置。文脈 `ctx` が原文にあれば、その中の位置を使う"""
    if ctx:
        c = text.find(ctx)
        if c >= 0 and raw in ctx:
            return c + ctx.index(raw), text.count(raw) > 1
        # 文脈の先頭・末尾が切れている場合に備えて、raw を含む文脈の中心部分で探す
        for w in (40, 20, 10):
            i = ctx.find(raw)
            if i < 0:
                break
            piece = ctx[max(0, i - w): i + len(raw) + w]
            c = text.find(piece)
            if c >= 0 and text.count(piece) == 1:
                return c + piece.index(raw), text.count(raw) > 1
    off = text.find(raw)
    return off, text.count(raw) > 1


# ---- 証拠を作る ----

class Gen:
    def __init__(self):
        self.trees = load_trees()
        self.titles = titles_nums()
        self.U = Units()
        li = json.loads((ROOT / "data" / "lean_index.json").read_text())
        self.neg = collections.defaultdict(list)
        for n in li["negative"]:
            self.neg[(n["src"], n["tgt"], n["target"])].append(n)
        self.noante = collections.defaultdict(list)
        for n in li["noante"]:
            self.noante[(n["src"], n["rel"])].append(n)
        self.abolished = json.loads((ROOT / "py" / "pilot" / "abolished.json").read_text())

    def tree(self, name):
        return self.trees[name][1]

    def reading(self, x, off, quote, why=None, multi=False):
        cat = CATEGORY[x["family"]]
        return {"kind": "reading", "off": off, "quote": quote, "category": cat,
                "term": f".fault (.reading .{cat} {{u}} {off} {cl(quote)})", "weakened": why, "multi": multi}

    def build(self, x, text):
        """証拠 (Lean の項は区分の番号を {u} にした文字列) と、Python での確認の結果"""
        src = x["source"]
        cls = x.get("cls")
        if src == "reading":
            return self.from_reading(x, text)
        raw, ctx = x.get("raw") or "", x.get("ctx") or ""
        if cls in ("R-INT", "R-EXT"):
            return self.broken_ref(x, text, raw, ctx)
        if cls == "R-REL":
            return self.relative(x, text, raw, ctx)
        if cls == "TXT-BR":
            if text and not balanced(text):
                return {"kind": "bracket", "term": ".fault (.bracket {u})"}
            raise ValueError("bracket: balanced")
        if cls == "TXT-DAI":
            off, multi = locate(text, raw, ctx)
            ok = (occurs_at(text, off, raw) and raw[0] in KNUM and raw.lstrip("".join(KNUM))[:1] == "条"
                  and (off == 0 or (text[off - 1] != "第" and text[off - 1] not in KNUM)))
            if ok:
                return {"kind": "noDai", "off": off, "term": f".noDai {{u}} {off} {cl(raw)}", "multi": multi}
            return self.reading(x, off, raw, "noDai の判定に通らない", multi)
        if cls == "TXT-REP":
            off, multi = locate(text, raw, ctx)
            w = raw[: len(raw) // 2]
            if len(raw) % 2 == 0 and w and raw == w + w and occurs_at(text, off, raw):
                return {"kind": "repeated", "off": off, "term": f".repeated {{u}} {off} {cl(w)}", "multi": multi}
            return self.reading(x, off, raw, "repeated の判定に通らない", multi)
        if cls == "CITE":
            return self.cite(x, text, raw, ctx)
        if src == "definition":
            return self.scope_leak(x, text, raw, ctx)
        raise ValueError(f"unknown class {cls}")

    def broken_ref(self, x, text, raw, ctx):
        tgt, key = x["target"]
        cands = self.neg.get((x["law"], tgt, key), [])
        off, multi = locate(text, raw, ctx)
        if len({(c["which"], c["status"]) for c in cands}) != 1:
            return self.reading(x, off, raw, f"対応する fail_ 定理が {len(cands)} 件", multi)
        c = cands[0]
        tname = ("T_" if c["which"] == "main" else "S_") + tgt
        k = parse_key(key)
        st = resolve(self.tree(tname), k)
        if st != ST[c["status"]]:
            raise ValueError(f"resolve {st} != {c['status']}")
        if not occurs_at(text, off, raw):
            raise ValueError("raw not in text")
        thm = c["thm"]
        if not agrees(raw, k):
            ev = self.reading(x, off, raw, "参照の文字列から読める番号が抽出した番号と合わない "
                              "(「同条」などを含む)。参照先が無いことは fail_ 定理で示す", multi)
            ev["link"] = thm
            ev["tree"] = tname
            return ev
        return {"kind": "brokenRef", "off": off, "tree": tname, "link": thm, "multi": multi,
                "term": f".fault (.brokenRef {{u}} {off} {cl(raw)} {tname} {key_term(k)} .{st})"}

    def relative(self, x, text, raw, ctx):
        off, multi = locate(text, raw, ctx)
        f = fields(x["unit_id"])
        lid = x["law"]
        m = re.match(r"^(前|次)(?:([一二三四五六七八九十]+))?(条|項|号)", raw)
        if f[1] != "main" or not m:
            return self.reading(x, off, raw, "本則の外 (附則) の区分で、木の上で示せない", multi)
        t = self.tree("T_" + lid)
        art = [int(n) for n in f[2].split("_")]
        pn = int(f[3])
        ik = [int(n) for n in f[4].split("_")] if f[4] else None
        unit = {"条": "art", "項": "para", "号": "item"}[m.group(3)]
        claim = x.get("claim", "")
        if "削除済み" in claim and unit == "art":
            nxt = m.group(1) == "次"
            ai = find_idx(t, art)
            nb = (ai + 1 if nxt else ai - 1) if ai is not None else None
            if (ai is not None and not t[ai]["del"] and occurs_at(text, off, raw) and nb is not None
                    and 0 <= nb < len(t) and t[nb]["del"]):
                return {"kind": "relDeleted", "off": off, "multi": multi,
                        "term": f".relDeleted {{u}} {off} {cl(raw)} T_{lid} {ai} {lst(art)} {'true' if nxt else 'false'}"}
            return self.reading(x, off, raw, "relDeleted の判定に通らない", multi)
        need = None if m.group(1) == "次" else (kanji_val(m.group(2)) if m.group(2) else 1)
        word = rel_word(need, unit)
        if unit == "item" and ik is None:
            return self.reading(x, off, raw, "号の相対参照だが区分に号の番号が無い", multi)
        if (occurs_at(text, off, word) and rel_gap_holds(t, art, pn, ik, unit, need)):
            links = [n["thm"] for n in self.noante.get((lid, raw), [])
                     if n["loc"]["art"] == f[2] and n["loc"]["para"] == pn]
            return {"kind": "relGap", "off": off, "multi": multi, "link": links[0] if links else None,
                    "term": f".relGap {{u}} {off} T_{lid} {lst(art)} {pn} {lst(ik or [])} .{unit} "
                            f"{'none' if need is None else '(some ' + str(need) + ')'}"}
        return self.reading(x, off, raw, "relGap の判定に通らない", multi)

    def cite(self, x, text, raw, ctx):
        tgt = x["target"][0]
        title, num = self.titles.get(tgt, (None, None))
        off, multi = locate(text, raw + "（" + (num or ""), ctx)
        if title is None:
            return self.reading(x, text.find(raw), raw, "参照先の法令の題名が Data に無い", False)
        whole = raw + "（" + num
        if occurs_at(text, off, whole) and not text[:off + len(raw)].endswith(title):
            return {"kind": "cite", "off": off, "multi": multi, "cited": tgt,
                    "term": f".cite {{u}} {off} {cl(raw)} {cl(num)} {cl(title)}"}
        o2, m2 = locate(text, raw, ctx)
        return self.reading(x, o2, raw, "cite の判定に通らない (番号の書き方が題名の表と違うなど)", m2)

    def scope_leak(self, x, text, raw, ctx):
        c = self.defs[x["id"]]
        off, multi = locate(text, raw, ctx)
        us, by_id = self.U.law(x["law"])
        phrases = {"以下この条": "art", "以下この項": "para", "以下本項": None, "以下この号": "item"}
        for d in c["defs"]:
            lv = phrases.get(d["scope_text"])
            if lv is None:
                continue
            ph = d["scope_text"] + "において「" + c["term"] + "」という"
            for du in us:
                doff = d["off"]  # 「用語」の「の位置
                if du["art"] != d["art"] or du["text"][doff:doff + len(c["term"]) + 2] != "「" + c["term"] + "」":
                    continue
                start = doff - len(d["scope_text"]) - len("において")
                n = {"art": 3, "para": 4, "item": 5}[lv]
                if (start >= 0 and du["text"][start:start + len(ph)] == ph and occurs_at(text, off, c["term"])
                        and fields(x["unit_id"])[:n] != fields(du["id"])[:n]
                        and fields(x["unit_id"])[0] == fields(du["id"])[0]):
                    return {"kind": "scopeLeak", "off": off, "multi": multi, "def_unit": du["id"],
                            "term": f".scopeLeak {{u}} {off} {cl(c['term'])} {{du}} {doff} .{lv}"}
        return self.reading(x, off, raw,
                            "定義の範囲の句が「以下この条・項・号において」でない (範囲の外であることは Lean で示さない)", multi)

    def subst(self, x, text, off, q):
        """読替え元の文言が無い: 「第N条（第M項（第K号））中「x」とあるのは」の x が、自法令のその条項の区分のどれにも無い。
        「法第N条」「同条」のように他の法令や前に出た条を指すもの、号の細分を指すものは扱わない"""
        f = fields(x["unit_id"])
        m = re.search(r"(第([一二三四五六七八九十百千]+)条((?:の[一二三四五六七八九十百千]+)*))"
                      r"(第([一二三四五六七八九十百千]+)項)?(第([一二三四五六七八九十百千]+)号((?:の[一二三四五六七八九十百千]+)*))?"
                      r"中「([^「」]+)」とあるのは", q)
        if not m:
            return None
        start = off + m.start()
        prev = text[start - 1] if start > 0 else "。"
        # 直前が漢字・片仮名なら、「法第…」「同法第…」などの他の法令か略称の参照なので扱わない
        if re.match(r"[一-鿿々ァ-ヶー]", prev):
            return None
        # 「第七条及び第八条第一項中」のように並べた参照の一部なら扱わない (並べた先頭が他の法令を指しうる。
        # また読替えの対象が並べた全部になり、最後の条項だけでは足りない)
        pre = text[:start]
        if re.search(r"(及び|並びに|又は|若しくは|から)$", pre) or re.search(r"[条項号](?:の[一二三四五六七八九十百千]+)*、$", pre):
            return None
        art = "_".join(str(kanji_val(n)) for n in [m.group(2)] + re.findall(r"の([一二三四五六七八九十百千]+)", m.group(3) or ""))
        para = str(kanji_val(m.group(5))) if m.group(5) else None
        item = ("_".join(str(kanji_val(n)) for n in [m.group(7)] + re.findall(r"の([一二三四五六七八九十百千]+)", m.group(8) or ""))
                if m.group(7) else None)
        xw = m.group(9)
        xoff = off + m.start(9) - 1  # 「の位置
        if text[:xoff].count("「") != text[:xoff].count("」"):
            return None
        us, _ = self.U.law(x["law"])
        tg = [u for u in us if u["scope"] == "main" and u["art"] == art and (para is None or u["para"] == para)
              and (item is None or u["item"] == item)]
        if not tg or any(not u["text"] for u in tg) or any(xw in u["text"] for u in tg) or f[1] != "main":
            return None
        if not occurs_at(text, xoff, "「" + xw + "」とあるのは"):
            return None
        return {"kind": "substMissing", "off": xoff, "target_units": [u["id"] for u in tg],
                "term": f".fault (.substMissing {{u}} {xoff} {cl(xw)} {{targets}})"}

    def from_reading(self, x, text):
        q = x["quote"]
        off = text.find(q)
        multi = text.count(q) > 1
        if "とあるのは" in q and not multi:
            ev = self.subst(x, text, off, q)
            if ev:
                return ev
        if x.get("kind", "").startswith("defunct"):
            for i, a in enumerate(self.abolished):
                p = q.find(a["name"])
                while p >= 0:
                    o = off + p
                    if not any(j <= o and text.startswith(e, o - j) for e, j in a["excl"]):
                        return {"kind": "staleName", "off": o, "multi": multi, "abolished": i,
                                "term": f".fault (.staleName {{u}} {o} abolished_{i})"}
                    p = q.find(a["name"], p + 1)
        return self.reading(x, off, q, None, multi)


def main():
    final = json.loads((ROOT / "data" / "full" / "final.json").read_text())
    g = Gen()
    g.defs = def_candidates({x["id"] for x in final if x["source"] == "definition"})
    items = []
    for x in final:
        us, by_id = g.U.law(x["law"])
        u = by_id[x["unit_id"]]
        ev = g.build(x, u["text"])
        ev["unit_id"] = x["unit_id"]
        items.append((x, ev))

    # モジュールへの分割: 法令の順に、文言の字数と件数の上限で区切る
    by_law = collections.defaultdict(list)
    for x, ev in items:
        by_law[x["law"]].append((x, ev))
    modules, cur, chars, n = [], [], 0, 0
    for lid in sorted(by_law):
        need = ({ev["unit_id"] for _, ev in by_law[lid]} | {ev["def_unit"] for _, ev in by_law[lid] if ev.get("def_unit")}
                | {t for _, ev in by_law[lid] for t in ev.get("target_units", [])})
        c = sum(len(g.U.law(lid)[1][i]["text"]) for i in need)
        if cur and (chars + c > CHARS_PER_MODULE or n + len(by_law[lid]) > ITEMS_PER_MODULE):
            modules.append(cur)
            cur, chars, n = [], 0, 0
        cur.append(lid)
        chars += c
        n += len(by_law[lid])
    if cur:
        modules.append(cur)

    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir(parents=True)
    index = {"items": [], "modules": []}
    abolished_used = sorted({ev["abolished"] for _, ev in items if ev["kind"] == "staleName"})
    for mi, lids in enumerate(modules):
        mod = f"F{mi:03d}"
        units, uix = [], {}

        def unit_no(uid, lid):
            if uid not in uix:
                uix[uid] = len(units)
                units.append(g.U.law(lid)[1][uid])
            return uix[uid]

        body, deps, nchars = [], set(), 0
        seen = collections.Counter()
        for lid in lids:
            for x, ev in sorted(by_law[lid], key=lambda p: p[0]["id"]):
                u = unit_no(ev["unit_id"], lid)
                du = unit_no(ev["def_unit"], lid) if ev.get("def_unit") else None
                tgs = [unit_no(t, lid) for t in ev.get("target_units", [])]
                term = ev["term"].replace("{u}", str(u)).replace("{du}", str(du)).replace("{targets}", lst(tgs))
                for tn in re.findall(r"\b([TS]_[0-9A-Z]{15})\b", term):
                    deps.add(g.trees[tn][0])
                name = re.sub(r"\W", "_", x["id"])
                # final.json には同じ ID の記録が 2 組ある (同じ区分・同じ引用で、直し方の文だけが違う)。2 つ目は _2 を付ける
                seen[name] += 1
                if seen[name] > 1:
                    name += f"_{seen[name]}"
                label = f"{x['title']} {x.get('unit_label') or x['unit_id']}"
                what = {"reading": "読解の確定: 引用が原文のこの位置にある"}.get(ev["kind"], f"{ev['kind']}")
                body.append(f"/-- {x['id']} ({x.get('cls') or x['source']}・{x['basis']}) {label}: {what} -/")
                body.append(f"def ev_{name} : Evidence := {term}")
                body.append(f"theorem f_{name} : ev_{name}.check units = true := by decide +kernel\n")
                index["items"].append({
                    "id": x["id"], "law": x["law"], "basis": x["basis"], "source": x["source"], "cls": x.get("cls"),
                    "evidence": ev["kind"], "theorem": f"JpLaw.Full.{mod}.f_{name}", "module": mod,
                    "unit_id": ev["unit_id"], "off": ev.get("off"), "link": ev.get("link"),
                    "weakened": ev.get("weakened"), "multi_occurrence": ev.get("multi", False)})
        tdefs = []
        for n_, uu in enumerate(units):
            tdefs.append(f"/-- {uu['id']} -/\ndef x_{n_} : List Char := {cl(uu['text'])}")
            nchars += len(uu["text"])
        tlist = ",\n  ".join(f"⟨{s_lit(uu['id'])}, x_{n_}⟩" for n_, uu in enumerate(units))
        lines = (["import JpLaw.Full.Evidence"] + [f"import JpLaw.Data.{d}" for d in sorted(deps)] +
                 ["/-! 生成物 (`py/lean4/gen_faults.py`)。手で直さないこと。確定した不整合の証拠と、使う区分の文言 -/",
                  "set_option maxRecDepth 400000", "set_option maxHeartbeats 0",
                  f"namespace JpLaw.Full.{mod}", "open JpLaw JpLaw.Pilot JpLaw.Full", ""] +
                 [f"def abolished_{i} : Abolished := {abolished_term(g.abolished[i])}" for i in abolished_used] + [""] +
                 tdefs + ["", f"def units : List TextUnit := [\n  {tlist}]", ""] + body + [f"end JpLaw.Full.{mod}", ""])
        text = "\n".join(lines)
        (OUT / f"{mod}.lean").write_text(text)
        index["modules"].append({"module": mod, "laws": len(lids), "units": len(units), "chars": nchars,
                                 "items": sum(len(by_law[l]) for l in lids),
                                 "sha1": hashlib.sha1(text.encode()).hexdigest()})
    (LEAN / "Full" / "Faults.lean").write_text("\n".join(f"import JpLaw.Full.Faults.F{i:03d}" for i in range(len(modules))) + "\n")
    c = collections.Counter((i["basis"], i["evidence"]) for i in index["items"])
    index["counts"] = {f"{b}/{e}": n for (b, e), n in sorted(c.items())}
    index["weakened"] = dict(collections.Counter(i["weakened"] for i in index["items"] if i["weakened"]))
    INDEX.write_text(json.dumps(index, ensure_ascii=False, indent=0))
    print("modules", len(modules), "items", len(index["items"]))
    for k, v in sorted(c.items()):
        print(f"  {k}: {v}")
    for k, v in index["weakened"].items():
        print(f"  weakened {v}: {k}")


if __name__ == "__main__":
    main()
