"""確定した不整合を一件ずつ見せるページ viz/findings.html を作る (期間 4 まで)。

data/full/final.json の確定 4,239 件 (期間 2 の機械検査・定義の検査と、期間 3 の全法令の読解) に、
二次読解と反証の理由、抜き取り検査の結果、反映の遅れの判定、期間 4 で付けた Lean の証拠を添えて並べる。
条文の抜粋は、期間 4 で Lean の値にした区分の文言 (lean/JpLaw/Full/Faults/) から取る。

一件ずつのデータは gzip して base64 でページに埋め込み、ブラウザで展開して描く (DecompressionStream)。
標準ライブラリだけで動き、出力は 1 ファイルで完結する。
"""

import base64
import collections
import gzip
import html
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = ROOT / "data"
FAULTS_LEAN = ROOT / "lean" / "JpLaw" / "Full" / "Faults"
OUT = Path(__file__).resolve().parent / "findings.html"
HEAD = 30  # 全件のデータを待たずに先に描く件数 (一覧の 1 ページ分)
REPO = "https://github.com/team-mirai/jp-law-lean/blob/main/"

# 種類 (family) と型 (kind)。docs/TAXONOMY.md の順
FAMILIES = [
    ("reference", "参照", "参照は正しい先を指しているか", [
        ("missing", "参照先が無い・削除済み"),
        ("repealed_or_moved", "改正で移った・廃止された先を引いたまま"),
        ("mismatch", "先はあるが中身が合わない"),
    ]),
    ("wording", "字句", "言葉は意図どおりか (意味は読み取れる書き誤り)", [
        ("wrong_word", "誤字・語の取り違え"),
        ("missing_word", "脱字・脱語"),
        ("extra_word", "衍字・語の重複"),
        ("punctuation", "括弧・句読点"),
        ("figure", "数値・計算の不一致"),
    ]),
    ("logic", "論理", "意図どおりに読んで、法令は働くか", [
        ("conflict", "両立しない規定"),
        ("uncovered_case", "どの場合にも入らない場合"),
        ("never_applies", "適用されることのない規定"),
        ("inverted", "向きが逆の文言"),
        ("ambiguous_term", "定義の範囲外・二重の意味"),
        ("circular_definition", "循環する定義"),
    ]),
    ("outdated", "失効", "法令は時代に追い越されていないか", [
        ("defunct_body", "廃止された機関の名"),
        ("defunct_law", "廃止された法令の名"),
        ("defunct_system", "無くなった制度"),
        ("deadline_passed", "期限が過ぎた規定"),
    ]),
    ("numbering", "番号", "法令自身の番号付けは健全か", [
        ("duplicate", "番号の重複"),
        ("skipped", "番号の飛び"),
    ]),
]
FAM = {f: (label, q) for f, label, q, _ in FAMILIES}
KIND = {(f, k): label for f, _, _, ks in FAMILIES for k, label in ks}

GROUPS = [
    ("strong", "重い誤り", "意味が変わる、または適用を誤らせる"),
    ("weak", "軽い誤り", "意味は読み取れる書き誤り"),
    ("stale", "役目を終えた規定", "適用の終わった附則・特例などに残った不整合。現行の誤りとは分けて数える"),
]
BASES = [
    ("proved", "Lean で証明", "参照先が無いことを Lean のカーネルが証明した"),
    ("mechanical", "機械の検査", "括弧・「第」の脱字・法令名と番号の食い違い・定義の範囲を機械で検査した"),
    ("reading", "読解", "全法令の本文を LLM が読み、別のモデルの二次読解と反証を経て残った"),
]
EVIDENCE = {
    "brokenRef": "参照の文字列が原文のその位置にあり、指す条・項・号が条文の木に無い (削除済み) ことを確かめる",
    "relDeleted": "「前条」「次条」の指す隣の条が削除されていることを確かめる",
    "relGap": "「前項」「次項」「前◯号」などの指す相手が無いことを確かめる",
    "cite": "法令名の部分が、その法令番号の法令の題名と一致しないことを確かめる",
    "bracket": "区分の文言の括弧 (「」と（）) が対応していないことを確かめる",
    "noDai": "条番号の前に「第」が無いことを確かめる",
    "scopeLeak": "範囲を限って定義された語が、範囲の外で使われていることを確かめる",
    "repeated": "同じ語が続けて二度書かれていることを確かめる",
    "substMissing": "読替え元の文言が、対象の条項のどこにも無いことを確かめる",
    "staleName": "廃止された機関・法令の名が残っていることを確かめる",
    "reading": "指摘の場所と引用が、現行の原文と一字一句一致することだけを確かめる (誤りであることの証明ではない)",
}
# 意味内容の誤り: 機械の検査では拾えず、読んで初めて分かるもの
SEMANTIC = [("logic", k) for k, _ in FAMILIES[2][3]] + [("wording", "figure")]


def load(p):
    return json.loads(Path(p).read_text())


def esc(s):
    return html.escape(str(s), quote=True)


def fmt(n):
    return f"{n:,}"


def art_ja(s):
    """枝番号の表記。'36_8_2' -> '第36条の8の2'。"""
    head, *rest = str(s).split("_")
    return f"第{head}条" + "".join(f"の{r}" for r in rest)


def fix_label(s):
    """読解の区分名 '第22の3条第2項' を '第22条の3第2項' に直す。"""
    return re.sub(r"第(\d+)((?:の\d+)+)条", r"第\1条\2", s)


def loc_from_unit(uid):
    """'law|scope|art|para|item|' から位置の表記を作る (機械の検査の確定用)。"""
    _, scope, art, para, item, *_ = uid.split("|") + [""] * 6
    parts = []
    if scope.startswith("suppl"):
        parts.append("附則")
    elif scope.startswith("appdx"):
        parts.append("別表")
    if art and art != "-":
        parts.append(art_ja(art))
    elif art == "-" and not parts:
        parts.append("本則")
    if para:
        parts.append(f"第{para}項")
    if item:
        head, *rest = item.split("_")
        parts.append(f"第{head}号" + "".join(f"の{r}" for r in rest))
    return "".join(parts)


def load_units():
    """Faults の Lean モジュールから区分の文言を取り出す。/-- 区分ID -/ def x_N : List Char := [...]"""
    pat = re.compile(r"/-- (.+?) -/\ndef x_\d+ : List Char := \[(.*?)\]\n", re.S)
    chars = re.compile(r"'((?:\\.|[^'\\])+)'")
    units = {}
    for fn in sorted(FAULTS_LEAN.glob("F*.lean")):
        for m in pat.finditer(fn.read_text()):
            out = []
            for c in chars.findall(m.group(2)):
                out.append(c.encode("latin-1", "backslashreplace").decode("unicode_escape") if c.startswith("\\") else c)
            units[m.group(1)] = "".join(out)
    return units


CLAIM_REF = re.compile(r"「(?P<raw>.+?)」は (?P<law>.+?) の(?P<tgt>第\S+?) を指すと解析したが、現行版では(?P<unit>条|項|号)が(?P<st>存在しない|削除済み)（Lean 定理 (?P<thm>\S+) で証明済み）")
CLAIM_CITE = re.compile(r"法令番号 (?P<num>\S+) が一致しない（その番号の現行題名は「(?P<title>.+?)」）")
CLAIM_BR = re.compile(r"「」外の（）: \[(\d+), (\d+)\], 「」: \[(\d+), (\d+)\]")


def tgt_ja(s):
    """'第16条の4第1項第11号の3' 形式はそのまま。'第16_4条' のような形が来たら直す。"""
    return fix_label(s)


def machine_note(r):
    """機械の検査の主張を、読み手向けの一文と Lean の定理名に分ける。"""
    c = r.get("claim") or ""
    m = CLAIM_REF.search(c)
    if m:
        st = "が無い" if m["st"] == "存在しない" else "は削除済み"
        where = "同じ法令の" if r["title"] == m["law"] else f"{m['law']} の"
        return f"{where}{tgt_ja(m['tgt'])} を指しているが、現行の条文ではその{m['unit']}{st}。", m["thm"]
    m = CLAIM_CITE.search(c)
    if m:
        return f"引いている法令名が、{m['num']} の現行の題名「{m['title']}」と一致しない。", None
    m = CLAIM_BR.search(c)
    if m:
        a, b, x, y = m.groups()
        s = f"丸括弧が 開き {a} 個・閉じ {b} 個"
        if x != y:
            s += f"、かぎ括弧が 開き {x} 個・閉じ {y} 個"
        return s + "で、数が合わない。", None
    if c.startswith("scope_leak:"):
        w = c.split(":", 1)[1].strip()
        return f"「{w}」は範囲を限って定義された語で、その範囲の外で使われている。", None
    cls = r.get("cls")
    if cls == "TXT-DAI":
        return f"「{r['raw']}」の前後で「第」か「条」の書き方が崩れている。", None
    if cls == "TXT-REP":
        return f"「{r['raw']}」と同じ語が続いている。", None
    if cls == "R-REL":
        return f"「{r['raw']}」が指す相手が、削除済みか、もともと無い。", None
    return re.sub(r"（[\d_]*/[^）]*）", "", c), None


def window(text, q, off=None, before=70, after=90):
    """区分の文言から、引用の前後を切り出す。[前, 引用, 後, 前を切ったか, 後を切ったか]"""
    if not text or not q:
        return None
    i = off if off is not None and text[off:off + len(q)] == q else text.find(q)
    if i < 0:
        return None
    a = max(0, i - before)
    b = min(len(text), i + len(q) + after)
    return [text[a:i], q, text[i + len(q):b], int(a > 0), int(b < len(text))]


def main(artifact_dir=None):
    """artifact_dir を渡すと、claude.ai のアーティファクト用に index.html と data.json をそこへ書く。
    データは埋め込まずに data.json を fetch し、文書へのリンクは GitHub に向ける。"""
    final = load(D / "full" / "final.json")
    summ = load(D / "full" / "summary.json")
    audit = load(D / "full" / "audit.json")
    lean = load(D / "lean4" / "faults.json")
    idx = load(D / "lean4" / "index.json")
    units = load_units()

    ev_by = collections.defaultdict(list)
    for x in lean["items"]:
        ev_by[(x["id"], x["unit_id"])].append(x)
    aud = {a["id"]: a for a in audit["items"]}

    laws, law_ix = [], {}
    items = []
    seen = collections.Counter()
    for r in final:
        seen[r["id"]] += 1
        anchor = r["id"] if seen[r["id"]] == 1 else f"{r['id']}_{seen[r['id']]}"
        ev = ev_by[(r["id"], r["unit_id"])].pop(0)
        if r["law"] not in law_ix:
            law_ix[r["law"]] = len(laws)
            laws.append([r["law"], r["title"]])
        g = "stale" if r["stale"] else ("strong" if r["severity"] == "strong" else "weak")
        text = units.get(r["unit_id"], "")
        it = {
            "i": anchor, "l": law_ix[r["law"]], "f": r["family"], "k": r["kind"], "g": g,
            "b": r["basis"], "s": r["source"], "r": r["reason"], "x": r["r_reason"],
            "ev": ev["evidence"], "th": ev["theorem"].rsplit(".", 1)[-1],
        }
        if r["source"] == "reading":
            it["u"] = fix_label(r["unit_label"])
            it["e"] = r["explanation"]
            it["fx"] = r["fix"]
            it["c"] = window(text, r["quote"], ev.get("off")) or [r["quote"], "", "", 0, 0]
            if it["c"][1] == "":
                it["c"] = ["", r["quote"], "", 1, 1]
        else:
            it["u"] = loc_from_unit(r["unit_id"])
            note, thm = machine_note(r)
            it["e"] = note
            if thm or ev.get("link"):
                it["ft"] = thm or ev["link"]
            it["cls"] = r["cls"]
            if r["cls"] == "TXT-BR":
                c = text if text and len(text) <= 420 else r["ctx"]
                it["c"] = [c, "", "", 0, 0]
                it["br"] = 1
            else:
                it["c"] = window(text, r["raw"], ev.get("off")) or window(r["ctx"], r["raw"]) or [r["ctx"], "", "", 1, 1]
            it["jb"] = r.get("judged_by")
        if ev.get("weakened"):
            it["wk"] = ev["weakened"]
        if r.get("lag"):
            it["lag"] = (r.get("lag_detail") or {}).get("asof") or 1
        a = aud.get(r["id"])
        if a and seen[r["id"]] == 1:
            it["a"] = [a["audit"], a["reason"]]
        items.append(it)

    gorder = {g: i for i, (g, _, _) in enumerate(GROUPS)}
    forder = {f: i for i, (f, *_) in enumerate(FAMILIES)}
    for n_, it in enumerate(items):
        it["_n"] = n_
    items.sort(key=lambda it: (gorder[it["g"]], forder[it["f"]], laws[it["l"]][1], it["_n"]))
    for it in items:
        del it["_n"]
    payload = {"laws": laws, "items": items}
    head_items = items[:HEAD]
    head = {"laws": {str(it["l"]): laws[it["l"]] for it in head_items}, "items": head_items}
    head_tag = ('<script type="application/json" id="head-data">'
                + json.dumps(head, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/") + "</script>")
    raw = json.dumps(payload, ensure_ascii=False, separators=(",", ":")).encode()
    if artifact_dir:
        data_tag = ""
        link = REPO
        meta = ('<meta name="claude:search" content="日本の現行法令から見つかった条文の不整合を、条文の抜粋・理由・直し方とともに一件ずつ見るページ。'
                '種類・重さ・知り方・法令で絞り込み、文字列で検索できる。参照切れや誤字のほか、規定の矛盾や数値の不一致といった意味内容の誤りも載せる。">')
    else:
        blob = base64.b64encode(gzip.compress(raw, 9)).decode()
        data_tag = f'<script type="application/octet-stream" id="blob">{blob}</script>'
        link = "../"
        meta = ""

    # ---- 集計 (ページの静的な部分) ----
    n = len(final)
    cur = [r for r in final if not r["stale"]]
    grp = collections.Counter(it["g"] for it in items)
    fam_g = collections.Counter((it["f"], it["g"]) for it in items)
    fam_n = collections.Counter(it["f"] for it in items)
    kind_n = collections.Counter((it["f"], it["k"]) for it in items)
    kind_cur = collections.Counter((it["f"], it["k"]) for it in items if it["g"] != "stale")
    kind_strong = collections.Counter((it["f"], it["k"]) for it in items if it["g"] == "strong")
    basis_n = collections.Counter(it["b"] for it in items)
    ev_n = lean["counts"]
    fact = sum(v for k, v in ev_n.items() if not k.endswith("/reading"))
    sem = [it for it in items if (it["f"], it["k"]) in SEMANTIC]
    sem_cur = [it for it in sem if it["g"] != "stale"]
    sem_strong = [it for it in sem if it["g"] == "strong"]
    mism_read = [it for it in items if it["f"] == "reference" and it["k"] == "mismatch" and it["s"] == "reading"]
    mism_read_cur = [it for it in mism_read if it["g"] != "stale"]
    lag_n = sum(1 for r in final if r.get("lag"))
    ids = collections.Counter(r["id"] for r in final)
    dups = [k for k, v in ids.items() if v > 1]
    prec = audit["weighted_precision"]
    prec_u = audit["weighted_precision_unsure_as_wrong"]
    n_aud = len(audit["items"])
    aud_c = collections.Counter(a["audit"] for a in audit["items"])
    n_pos_refs = idx["refs_in_theorems"]
    n_thm = len(idx["theorems"])

    title_of = {i: t for i, (_, t) in enumerate(laws)}

    # 種類のグラフ
    fmax = max(fam_n.values())
    fam_rows = []
    for f, label, q, ks in FAMILIES:
        tot = fam_n[f]
        segs = []
        for gk, gl, _ in GROUPS:
            v = fam_g[(f, gk)]
            if v:
                segs.append(f'<span class="seg-{gk}" style="width:{100 * v / fmax:.3f}%" data-tip="{esc(label)}・{esc(gl)}：{fmt(v)} 件"></span>')
        chips = "".join(
            f'<button type="button" class="kchip" data-f="{f}" data-k="{k}"><span>{esc(kl)}</span><b>{fmt(kind_n[(f, k)])}</b></button>'
            for k, kl in ks if kind_n[(f, k)])
        fam_rows.append(f"""
<div class="frow">
  <button type="button" class="fhead" data-f="{f}"><span class="fl">{esc(label)}<small>{esc(f)}</small></span><span class="fq">{esc(q)}</span></button>
  <div class="fbar"><div class="fbar-in">{''.join(segs)}</div><span class="fv">{fmt(tot)}</span></div>
  <div class="kchips">{chips}</div>
</div>""")

    # 意味内容の誤り: 型ごとのカードと例
    def pick(f, k, m=3):
        xs = [it for it in items if it["f"] == f and it["k"] == k and it["g"] != "stale"]
        xs.sort(key=lambda it: (it["g"] != "strong", (it.get("a") or ["?"])[0] != "correct",
                                len(title_of[it["l"]]) > 40, len(it["e"])))
        return xs[:m]

    sem_cards = []
    for f, k in SEMANTIC:
        tot = kind_n[(f, k)]
        if not tot:
            continue
        ex = "".join(
            f'<li><a href="#{esc(it["i"])}"><span class="ex-law">{esc(title_of[it["l"]])}<em>{esc(it["u"])}</em></span>'
            f'<span class="ex-why">{esc(it["e"])}</span></a></li>' for it in pick(f, k))
        sem_cards.append(f"""
<div class="scard">
  <div class="sc-top"><span class="sc-label">{esc(KIND[(f, k)])}</span><span class="sc-n">{fmt(tot)}<small>件</small></span></div>
  <div class="sc-sub">現行 {fmt(kind_cur[(f, k)])} 件・うち重い誤り {fmt(kind_strong[(f, k)])} 件</div>
  <ul class="ex">{ex}</ul>
  <button type="button" class="more-k" data-f="{f}" data-k="{k}">この型をすべて見る <span aria-hidden="true">›</span></button>
</div>""")

    # 読解で見つけた「先はあるが中身が合わない」参照の例
    mm = sorted([it for it in mism_read_cur if it["g"] == "strong"],
                key=lambda it: ((it.get("a") or ["?"])[0] != "correct", len(title_of[it["l"]]) > 40, len(it["e"])))[:4]
    mm_list = "".join(
        f'<li><a href="#{esc(it["i"])}"><span class="ex-law">{esc(title_of[it["l"]])}<em>{esc(it["u"])}</em></span>'
        f'<span class="ex-why">{esc(it["e"])}</span></a></li>' for it in mm)

    # 知り方の帯
    btot = sum(basis_n.values())
    basis_bar = "".join(
        f'<span class="b-{b}" style="width:{100 * basis_n[b] / btot:.3f}%" data-tip="{esc(bl)}：{fmt(basis_n[b])} 件"><b>{fmt(basis_n[b])}</b></span>'
        for b, bl, _ in BASES)
    basis_leg = "".join(
        f'<li><i class="b-{b}"></i><div><b>{esc(bl)}</b> {fmt(basis_n[b])} 件</div><span>{esc(bd)}</span></li>' for b, bl, bd in BASES)
    ev_rows = []
    ev_names = {"brokenRef": "brokenRef", "relDeleted": "relDeleted", "relGap": "relGap", "cite": "cite", "bracket": "bracket",
                "noDai": "noDai", "scopeLeak": "scopeLeak", "repeated": "repeated", "substMissing": "substMissing",
                "staleName": "staleName", "reading": "引用の一致"}
    for b, bl, _ in BASES:
        rows = sorted([(k.split("/")[1], v) for k, v in ev_n.items() if k.startswith(b + "/")], key=lambda kv: (kv[0] == "reading", -kv[1]))
        for e, v in rows:
            ev_rows.append(f'<tr><td>{esc(bl)}</td><td><code>{esc(ev_names.get(e, e))}</code></td><td class="num">{fmt(v)}</td><td>{esc(EVIDENCE.get(e, ""))}</td></tr>')

    # 確定の多い法令
    top = collections.Counter(it["l"] for it in items).most_common(15)
    tmax = top[0][1]
    top_rows = "".join(
        f'<li><button type="button" class="law-btn" data-l="{li}" data-tip="{esc(title_of[li])}：{v} 件"><span class="tl">{esc(title_of[li])}</span>'
        f'<span class="tb"><span style="width:{100 * v / tmax:.2f}%"></span></span><span class="tv">{v}</span></button></li>'
        for li, v in top)

    # 抜き取り検査で崩れたもの・保留
    def aud_li(a):
        anchor = a["id"]
        return (f'<li><a href="#{esc(anchor)}"><span class="au au-{a["audit"]}">{"誤判定" if a["audit"] == "incorrect" else "保留"}</span>'
                f'<span class="ex-law">{esc(a["title"])}</span><span class="ex-why">{esc(a["reason"])}</span></a></li>')
    bad_aud = [a for a in audit["items"] if a["audit"] != "correct"]
    bad_aud.sort(key=lambda a: a["audit"] != "incorrect")
    aud_list = "".join(aud_li(a) for a in bad_aud)

    # 期間 1 との比較
    p1 = load(D / "final.json")
    p1_err = sum(1 for r in p1 if r.get("final") and r.get("in_pool", True))
    p1_stale = sum(1 for r in p1 if r.get("stale") and r.get("in_pool", True))

    fam_opts = "".join(
        f'<optgroup label="{esc(label)}"><option value="{f}">{esc(label)}（すべて）</option>'
        + "".join(f'<option value="{f}/{k}">{esc(label)}：{esc(kl)}</option>' for k, kl in ks if kind_n[(f, k)])
        + "</optgroup>" for f, label, _, ks in FAMILIES)

    vals = {
        "N": fmt(n), "N_LAWS_HIT": fmt(summ["laws_with_findings"]), "N_CUR": fmt(len(cur)), "N_STALE": fmt(grp["stale"]),
        "N_STRONG": fmt(grp["strong"]), "N_WEAK": fmt(grp["weak"]), "N_NOLAG": fmt(summ["final_current_no_lag"]),
        "N_LAG": fmt(lag_n), "PREC": f"{100 * prec:.1f}", "PREC_U": f"{100 * prec_u:.1f}", "N_AUD": fmt(n_aud),
        "N_AUD_BAD": aud_c["incorrect"], "N_AUD_UNS": aud_c["unsure"],
        "N_SEM": fmt(len(sem)), "N_SEM_CUR": fmt(len(sem_cur)), "N_SEM_STRONG": fmt(len(sem_strong)),
        "N_MISM": fmt(len(mism_read)), "N_MISM_CUR": fmt(len(mism_read_cur)),
        "N_OUTD": fmt(fam_n["outdated"]),
        "N_FACT": fmt(fact), "N_THM": fmt(n_thm), "N_QUOTE": fmt(n - fact), "N_REFS": fmt(n_pos_refs),
        "N_PROVED": fmt(basis_n["proved"]), "N_MECH": fmt(basis_n["mechanical"]), "N_READ": fmt(basis_n["reading"]),
        "N_IDS": fmt(len(ids)), "DUPS": "・".join(dups),
        "P1_ERR": p1_err, "P1_STALE": p1_stale,
        "FAM_ROWS": "".join(fam_rows), "SEM_CARDS": "".join(sem_cards), "MM_LIST": mm_list,
        "BASIS_BAR": basis_bar, "BASIS_LEG": basis_leg, "EV_ROWS": "".join(ev_rows), "TOP_ROWS": top_rows, "AUD_LIST": aud_list,
        "FAM_OPTS": fam_opts, "DATA_TAG": data_tag, "HEAD_TAG": head_tag, "NEEDS_FETCH": "true" if artifact_dir else "false", "LINK": link, "META": meta,
        "FAMJS": json.dumps({f: [label, {k: kl for k, kl in ks}] for f, label, _, ks in FAMILIES}, ensure_ascii=False),
        "EVJS": json.dumps(EVIDENCE, ensure_ascii=False),
    }
    page = TEMPLATE
    for k, v in vals.items():
        page = page.replace("{{" + k + "}}", str(v))
    left = re.findall(r"\{\{[A-Z_0-9]+\}\}", page)
    assert not left, left
    if artifact_dir:
        out = Path(artifact_dir)
        out.mkdir(parents=True, exist_ok=True)
        (out / "index.html").write_text(page)
        rows = ",\n".join(json.dumps(it, ensure_ascii=False, separators=(",", ":")) for it in items)
        (out / "data.json").write_text('{"laws":' + json.dumps(laws, ensure_ascii=False, separators=(",", ":")) + ',\n"items":[\n' + rows + "\n]}\n")
        print(f"wrote {out}/index.html ({len(page.encode()) // 1024} KB) and data.json ({(out / 'data.json').stat().st_size // 1024} KB)")
        return
    OUT.write_text(page)
    print(f"wrote {OUT.relative_to(ROOT)} ({n} items, data {len(raw) // 1024} KB -> {len(blob) // 1024} KB, page {len(page.encode()) // 1024} KB)")


TEMPLATE = r"""<!doctype html>
<html lang="ja"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>現行法令に残る条文の不整合 4,239 件 (期間 4 まで)</title>
{{META}}
<style>
:root{
  color-scheme:light;
  --accent:#30bca7;--accent-light:#64d8c6;--accent-super-light:#bcecd3;--accent-dark:#0f8472;
  --primary:#089781;--secondary:#e2f6f3;--bg-sub:#f8f8f8;--gray:#d9d9d9;
  --ink:#000;--ink2:#555;--ink3:#888;--line:#e6e6e6;
  --strong:#d9534f;--strong-ink:#b33a36;--strong-bg:#ffeded;
  --weak:#1f9e8a;--stale:#d0d0d0;
  --o1:#0b5e51;--o2:#1f9e8a;--o3:#5fbfae;
  --marker:#fedb4f;
  --font-main:"Hiragino Kaku Gothic ProN W6","Hiragino Sans","Noto Sans JP",sans-serif;
  --font-light:"Hiragino Kaku Gothic ProN","Hiragino Sans","Noto Sans JP",sans-serif;
  --font-en:"Roboto Flex","Noto Sans","Helvetica Neue",Arial,sans-serif;
  --r-sm:16px;--r-md:24px;--r-lg:32px;--pill:50px;
}
*{box-sizing:border-box}
html{scroll-behavior:smooth;scroll-padding-top:84px}
body{margin:0;color:var(--ink);font:16px/1.75 var(--font-light);
  background:linear-gradient(to right bottom,var(--accent-light),var(--accent-super-light)) fixed;min-height:100vh}
a{color:inherit}
b,strong,h1,h2,h3,.w6{font-family:var(--font-main);font-weight:600}
code{font-family:ui-monospace,"SF Mono",Menlo,monospace;font-size:.88em}

.topbar{position:sticky;top:0;z-index:20;padding:12px 16px}
.topbar-in{max-width:1080px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;gap:12px;
  background:rgba(255,255,255,.92);backdrop-filter:blur(8px);border-radius:var(--pill);padding:8px 8px 8px 22px;box-shadow:0 2px 12px rgba(15,132,114,.10)}
.brand{font-family:var(--font-main);font-weight:600;font-size:15px;text-decoration:none;display:flex;align-items:center;gap:8px}
.brand i{width:10px;height:10px;border-radius:50%;background:var(--accent);display:inline-block}
.brand small{font-family:var(--font-en);color:var(--ink3);font-weight:500;font-size:12px}
.nav{display:flex;gap:4px;flex-wrap:wrap}
.nav a{font-family:var(--font-main);font-weight:600;font-size:13px;text-decoration:none;padding:7px 12px;border-radius:var(--pill)}
.nav a:hover{background:var(--secondary)}
.nav a.go{background:linear-gradient(to right bottom,var(--accent-light),var(--accent-super-light))}

.sheet{max-width:1080px;margin:8px auto 40px;background:#fff;border-radius:var(--r-lg);overflow:hidden;box-shadow:0 8px 40px rgba(15,132,114,.12)}
.pad{padding:56px clamp(20px,5vw,64px)}
.sub-bg{background:var(--secondary)}
.gray-bg{background:var(--bg-sub)}
.eyebrow{display:inline-block;font-family:var(--font-main);font-weight:600;font-size:13px;color:var(--primary);
  background:var(--secondary);border-radius:var(--pill);padding:4px 14px;margin-bottom:18px}
h1{font-size:clamp(28px,4.4vw,40px);line-height:1.5;margin:0 0 20px;letter-spacing:.01em}
.nw{display:inline-block}
.hl{background:linear-gradient(transparent 62%,var(--accent-super-light) 62%);padding:0 2px}
.lede{font-size:17px;line-height:2;margin:0;max-width:46em}

.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:14px;margin-top:36px}
.stat{border-radius:var(--r-md);padding:20px 22px;background:var(--bg-sub)}
.stat.main{background:linear-gradient(to right bottom,var(--accent-light),var(--accent-super-light))}
.stat .lab{font-family:var(--font-main);font-weight:600;font-size:14px}
.stat .n{font-family:var(--font-en);font-weight:700;font-size:44px;line-height:1.15;letter-spacing:-.01em;font-variant-numeric:tabular-nums}
.stat .n small{font-family:var(--font-main);font-size:16px;margin-left:4px}
.stat .s{font-size:13px;color:var(--ink2);line-height:1.65;margin-top:4px}
.stat.main .s{color:#174e45}
.chip{display:inline-block;border-radius:var(--pill);padding:0 9px;font-size:12px;font-family:var(--font-main);font-weight:600;margin:2px 4px 0 0}
.c-strong{background:var(--strong-bg);color:var(--strong-ink)}
.c-weak{background:#fff;color:var(--accent-dark)}
.c-stale{background:#efefef;color:#555}

.sec-en{font-family:var(--font-en);font-weight:700;font-size:28px;line-height:1.2;letter-spacing:.01em}
.sec-jp{font-family:var(--font-main);font-weight:600;font-size:14px;color:var(--primary);margin:4px 0 22px}
h2{font-size:clamp(22px,3vw,28px);line-height:1.6;margin:0 0 14px}
h3{font-size:17px;line-height:1.6;margin:28px 0 10px}
.note{color:var(--ink2);font-size:15px;margin:0 0 24px;max-width:48em}

/* timeline */
.tl-list{list-style:none;padding:0;margin:0;display:grid;grid-template-columns:repeat(4,1fr);gap:14px}
.tl-list li{background:#fff;border-radius:var(--r-md);padding:20px;position:relative;display:flex;flex-direction:column;gap:4px}
.tl-list li:not(:last-child)::after{content:"";position:absolute;right:-12px;top:34px;width:10px;height:10px;border-top:2.5px solid var(--accent);border-right:2.5px solid var(--accent);transform:rotate(45deg);z-index:1}
.tl-p{font-family:var(--font-main);font-weight:600;font-size:12px;color:#fff;background:var(--accent-dark);border-radius:var(--pill);padding:1px 10px;align-self:flex-start}
.tl-list li.now .tl-p{background:var(--strong)}
.tl-list h3{font-size:15.5px;margin:6px 0 0}
.tl-n{font-family:var(--font-en);font-weight:700;font-size:26px;color:var(--accent-dark);line-height:1.2;font-variant-numeric:tabular-nums}
.tl-n small{font-family:var(--font-main);font-size:13px;margin-left:2px}
.tl-list p{margin:0;font-size:13px;line-height:1.75;color:var(--ink2)}

/* family chart */
.legend{display:flex;gap:16px;flex-wrap:wrap;font-size:13px;color:var(--ink2);margin:-6px 0 18px}
.legend i{display:inline-block;width:12px;height:12px;border-radius:3px;margin-right:6px;vertical-align:-1px}
.frows{display:grid;gap:18px}
.frow{display:grid;grid-template-columns:200px 1fr;gap:6px 18px;align-items:center}
.fhead{all:unset;cursor:pointer;display:flex;flex-direction:column;gap:2px;grid-row:span 2;align-self:start;padding:4px 0}
.fhead:focus-visible{outline:3px solid var(--accent);outline-offset:2px;border-radius:8px}
.fl{font-family:var(--font-main);font-weight:600;font-size:17px}
.fl small{font-family:var(--font-en);font-size:12px;color:var(--ink3);margin-left:8px;font-weight:500}
.fq{font-size:12.5px;color:var(--ink2);line-height:1.6}
.fhead:hover .fl{text-decoration:underline}
.fbar{display:flex;align-items:center;gap:10px}
.fbar-in{flex:1;display:flex;gap:2px;height:18px}
.fbar-in span{display:block;height:100%;border-radius:0}
.fbar-in span:first-child{border-radius:4px 0 0 4px}
.fbar-in span:last-child{border-radius:0 4px 4px 0}
.fbar-in span:only-child{border-radius:4px}
.seg-strong{background:var(--strong)}.seg-weak{background:var(--weak)}.seg-stale{background:var(--stale)}
.fv{font-family:var(--font-en);font-weight:700;font-size:18px;min-width:3.2em;text-align:right;font-variant-numeric:tabular-nums}
.kchips{display:flex;flex-wrap:wrap;gap:6px}
.kchip{all:unset;cursor:pointer;font-size:12.5px;border:1.5px solid var(--line);border-radius:var(--pill);padding:2px 10px;display:inline-flex;gap:6px;background:#fff}
.kchip b{font-family:var(--font-en);color:var(--accent-dark)}
.kchip:hover{border-color:var(--accent)}
.kchip:focus-visible{outline:3px solid var(--accent);outline-offset:2px}

/* semantic */
.sem-head{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:12px;margin-bottom:24px}
.sem-head div{background:#fff;border-radius:var(--r-sm);padding:14px 18px}
.sem-head b{display:block;font-family:var(--font-en);font-size:30px;line-height:1.2;color:var(--accent-dark)}
.sem-head span{font-size:13px;color:var(--ink2)}
.sgrid{display:grid;grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:14px}
.scard{background:#fff;border-radius:var(--r-md);padding:18px 20px;display:flex;flex-direction:column;gap:6px;border:1.5px solid var(--line)}
.sc-top{display:flex;justify-content:space-between;align-items:baseline;gap:8px}
.sc-label{font-family:var(--font-main);font-weight:600;font-size:16px}
.sc-n{font-family:var(--font-en);font-weight:700;font-size:28px;line-height:1;color:var(--accent-dark)}
.sc-n small{font-family:var(--font-main);font-size:13px;color:var(--ink);margin-left:2px}
.sc-sub{font-size:12px;color:var(--ink3)}
.ex{list-style:none;margin:6px 0 0;padding:0;display:grid;gap:8px}
.ex a{display:flex;flex-direction:column;text-decoration:none;border-left:3px solid var(--accent-light);padding:2px 0 2px 10px}
.ex a:hover .ex-law{text-decoration:underline}
.ex-law{font-family:var(--font-main);font-weight:600;font-size:13px;line-height:1.55}
.ex-law em{font-style:normal;color:var(--primary);margin-left:6px;font-size:12px}
.ex-why{font-size:12.5px;color:var(--ink2);line-height:1.65;display:-webkit-box;-webkit-line-clamp:3;-webkit-box-orient:vertical;overflow:hidden}
.more-k{all:unset;cursor:pointer;margin-top:auto;padding-top:8px;font-family:var(--font-main);font-weight:600;font-size:13px;color:var(--primary)}
.more-k:hover{text-decoration:underline}
.more-k:focus-visible{outline:3px solid var(--accent);outline-offset:2px}
.mm{list-style:none;margin:0;padding:0;display:grid;grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:12px}
.mm a{background:#fff;border-radius:var(--r-sm);padding:12px 14px 12px 12px}

/* basis */
.bleg{list-style:none;margin:14px 0 0;padding:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:8px 18px;font-size:13px}
.bleg li{display:grid;grid-template-columns:14px 1fr;gap:2px 8px;align-items:baseline}
.bleg i{width:12px;height:12px;border-radius:3px;display:inline-block;align-self:center}
.bleg span{grid-column:2;color:var(--ink2);font-size:12px;line-height:1.6}
.bbar{display:flex;gap:2px;height:44px;margin:8px 0 8px}
.bbar span{display:flex;flex-direction:column;justify-content:center;padding:0 10px;color:#fff;overflow:hidden;white-space:nowrap;min-width:0}
.bbar span:first-child{border-radius:6px 0 0 6px}.bbar span:last-child{border-radius:0 6px 6px 0}
.bbar b{font-family:var(--font-en);font-size:17px;line-height:1.1}
.b-proved{background:var(--o1)}.b-mechanical{background:var(--o2)}.b-reading{background:var(--o3);color:#06342c!important}
.bnote{font-size:12.5px;color:var(--ink2);display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap}
.lean-stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:12px;margin:24px 0}
.lean-stats div{border-radius:var(--r-sm);padding:14px 18px;background:var(--bg-sub)}
.lean-stats b{display:block;font-family:var(--font-en);font-size:26px;line-height:1.2}
.lean-stats span{font-size:12.5px;color:var(--ink2);line-height:1.6;display:block}
table.ev{width:100%;border-collapse:collapse;font-size:13px}
table.ev th,table.ev td{text-align:left;padding:7px 10px;border-bottom:1px solid var(--line);vertical-align:top}
table.ev th{font-family:var(--font-main);font-weight:600;color:var(--ink2);font-size:12px}
table.ev td.num{text-align:right;font-family:var(--font-en);font-variant-numeric:tabular-nums}
table.ev code{background:var(--secondary);color:var(--accent-dark);border-radius:5px;padding:1px 6px}
details.tbl{margin-top:6px}
details.tbl summary{cursor:pointer;font-family:var(--font-main);font-weight:600;font-size:13.5px;color:var(--primary)}

/* top laws */
.top{list-style:none;margin:0;padding:0;display:grid;gap:4px}
.law-btn{all:unset;cursor:pointer;display:grid;grid-template-columns:minmax(0,22em) 1fr 3em;gap:12px;align-items:center;width:100%;box-sizing:border-box;padding:4px 6px;border-radius:8px}
.law-btn:hover{background:var(--bg-sub)}
.law-btn:focus-visible{outline:3px solid var(--accent)}
.tl{font-size:13px;line-height:1.5;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.tb{height:12px;display:block}
.tb span{display:block;height:100%;background:var(--weak);border-radius:0 4px 4px 0}
.tv{font-family:var(--font-en);font-weight:700;font-size:14px;text-align:right;font-variant-numeric:tabular-nums}

/* filters */
.filters{position:sticky;top:72px;z-index:10;background:rgba(255,255,255,.97);backdrop-filter:blur(8px);margin:0 -8px 20px;padding:12px 8px;border-bottom:1px solid var(--line);display:flex;flex-wrap:wrap;gap:10px;align-items:center}
.seg{display:flex;flex-wrap:wrap;gap:6px}
.seg button{all:unset;cursor:pointer;border-radius:var(--pill);padding:6px 14px;font-family:var(--font-main);font-weight:600;font-size:13.5px;border:1.5px solid var(--gray);background:#fff;white-space:nowrap}
.seg button:focus-visible{outline:3px solid var(--accent);outline-offset:2px}
.seg button[aria-pressed="true"]{background:var(--ink);border-color:var(--ink);color:#fff}
.seg button .c{font-family:var(--font-en);margin-left:6px;opacity:.7;font-variant-numeric:tabular-nums}
select{font:inherit;font-size:13.5px;border:1.5px solid var(--gray);border-radius:var(--pill);padding:6px 12px;background:#fff;max-width:100%}
.ck{font-size:13px;display:inline-flex;gap:6px;align-items:center;cursor:pointer}
.search{flex:1 1 220px;min-width:180px;position:relative}
.search input{width:100%;font:inherit;font-size:14px;border:1.5px solid var(--gray);border-radius:var(--pill);padding:7px 16px 7px 38px;background:#fff;outline:none}
.search input:focus{border-color:var(--accent)}
.search::before{content:"";position:absolute;left:15px;top:50%;width:11px;height:11px;border:2px solid var(--ink3);border-radius:50%;transform:translateY(-62%)}
.search::after{content:"";position:absolute;left:26px;top:58%;width:6px;height:2px;background:var(--ink3);transform:rotate(45deg)}
.count{font-size:13px;color:var(--ink2);width:100%;display:flex;flex-wrap:wrap;gap:4px 10px;align-items:center}
.count b{font-family:var(--font-en);font-size:16px;color:var(--ink)}
.count .on{background:var(--secondary);border-radius:var(--pill);padding:0 4px 0 10px;display:inline-flex;gap:4px;align-items:center}
.count .on button{all:unset;cursor:pointer;width:18px;height:18px;border-radius:50%;display:inline-grid;place-items:center;font-size:12px}
.count .on button:hover{background:#fff}
.count .reset{all:unset;cursor:pointer;color:var(--primary);text-decoration:underline}

/* cards */
.items{display:grid;gap:16px}
.item{border:1.5px solid var(--line);border-radius:var(--r-md);padding:22px 24px;background:#fff;scroll-margin-top:170px}
.item.g-strong{border-color:#f3c0bf}
.item.focus{box-shadow:0 0 0 4px var(--accent-super-light);border-color:var(--accent)}
.meta{display:flex;flex-wrap:wrap;align-items:center;gap:6px;margin-bottom:8px}
.sev{border-radius:var(--pill);padding:2px 12px;font-family:var(--font-main);font-weight:600;font-size:12.5px}
.s-strong{background:var(--strong-bg);color:var(--strong-ink)}
.s-weak{background:var(--secondary);color:var(--accent-dark)}
.s-stale{background:#efefef;color:#555}
.tag{font-size:12px;border-radius:var(--pill);padding:1px 10px;border:1px solid var(--line);color:var(--ink2)}
.tag.fam{color:var(--ink)}
.tag.bs-proved{border-color:var(--o1);color:var(--o1)}
.tag.bs-mechanical{border-color:var(--o2);color:#137565}
.tag.lag{border-color:#e0b100;color:#8a6a00;background:#fff8dc}
.tag.au-correct{border-color:var(--accent);color:var(--accent-dark)}
.tag.au-incorrect{border-color:var(--strong);color:#fff;background:var(--strong)}
.tag.au-unsure{border-color:#e0b100;color:#8a6a00}
.pid{margin-left:auto;font-family:var(--font-en);font-size:12px;color:var(--ink3);text-decoration:none}
.pid:hover{text-decoration:underline}
.law{font-size:18px;line-height:1.6;margin:0 0 12px}
.loc{display:inline-block;margin-left:10px;font-size:14px;color:var(--primary);white-space:nowrap}
.quote{margin:0 0 14px;padding:14px 18px;background:var(--bg-sub);border-radius:var(--r-sm);font-size:15px;line-height:2;word-break:break-all;position:relative}
.quote::before{content:"条文";position:absolute;top:-9px;left:14px;font-family:var(--font-main);font-weight:600;font-size:11px;background:var(--ink);color:#fff;border-radius:var(--pill);padding:0 8px;line-height:18px}
.quote mark{background:linear-gradient(transparent 45%,var(--marker) 45%);color:inherit;font-family:var(--font-main);font-weight:600;padding:0 1px}
.quote .br{color:var(--primary);font-family:var(--font-main);font-weight:600}
.quote mark.bad{background:var(--strong);color:#fff;border-radius:4px;padding:0 3px}
.quote .cut{color:var(--ink3)}
.blk{margin:0 0 12px}
.blk-h{font-family:var(--font-main);font-weight:600;font-size:13px;color:var(--primary);margin-bottom:2px}
.blk p{margin:0;font-size:15px;line-height:1.9}
.blk.lead p{font-family:var(--font-main);font-weight:600}
.blk.fix p{font-size:14px;color:var(--ink2)}
details.more{margin:0 0 12px;font-size:14px}
details.more summary{cursor:pointer;font-family:var(--font-main);font-weight:600;font-size:13px;color:var(--ink2)}
details.more p{margin:6px 0 0;line-height:1.85;color:var(--ink2)}
.facts{margin:0 0 14px;display:grid;gap:6px;font-size:13px;line-height:1.75}
.facts>div{display:grid;grid-template-columns:7.5em 1fr;gap:10px}
.facts dt{color:var(--ink3);font-family:var(--font-main);font-weight:600}
.facts dd{margin:0;color:var(--ink2)}
.facts code{background:var(--secondary);color:var(--accent-dark);border-radius:6px;padding:1px 6px;font-size:11.5px;word-break:break-all}
.foot{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:12px;border-top:1px dashed var(--gray);padding-top:12px}
.judges{list-style:none;margin:0;padding:0;display:flex;flex-wrap:wrap;gap:6px}
.judges li{font-size:12px;border-radius:var(--pill);background:var(--bg-sub);padding:2px 10px;display:flex;gap:6px}
.judges span{color:var(--ink3)}
.judges b{font-size:12px}
.egov{display:inline-flex;align-items:center;gap:8px;font-family:var(--font-main);font-weight:600;font-size:13px;text-decoration:none;border:1.5px solid var(--ink);border-radius:var(--pill);padding:5px 8px 5px 16px}
.egov .arr{width:20px;height:20px;border-radius:50%;background:var(--ink);color:#fff;display:inline-grid;place-items:center;font-size:13px;line-height:1}
.egov:hover{background:var(--secondary)}
.more-btn{all:unset;cursor:pointer;display:block;margin:22px auto 0;font-family:var(--font-main);font-weight:600;font-size:14px;border:1.5px solid var(--ink);border-radius:var(--pill);padding:10px 26px}
.more-btn:hover{background:var(--secondary)}
.more-btn[hidden]{display:none}
.status{margin:0 0 16px;padding:10px 16px;border-radius:var(--r-sm);background:var(--secondary);color:#174e45;font-size:13.5px}
.status.err{background:var(--strong-bg);color:var(--strong-ink)}
.status:empty{display:none}
.empty{display:none;text-align:center;color:var(--ink2);padding:40px 0}
.loading{text-align:center;color:var(--ink2);padding:30px 0}

/* issues */
.issues{list-style:none;margin:0;padding:0;display:grid;gap:12px}
.issues>li{background:#fff;border-radius:var(--r-md);padding:18px 20px;font-size:14px;line-height:1.85;color:var(--ink2)}
.issues>li>b{display:block;color:var(--ink);font-size:15px;margin-bottom:4px}
.aud{list-style:none;margin:10px 0 0;padding:0;display:grid;gap:8px}
.aud a{display:grid;grid-template-columns:auto 1fr;gap:2px 10px;text-decoration:none;align-items:baseline}
.aud .ex-why{grid-column:2}
.au{font-family:var(--font-main);font-weight:600;font-size:11.5px;border-radius:var(--pill);padding:0 8px}
.au-incorrect{background:var(--strong);color:#fff}
.au-unsure{background:#fff3c4;color:#8a6a00}
.caveats{list-style:none;margin:0;padding:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:14px}
.caveats li{background:#fff;border-radius:var(--r-md);padding:18px 20px;font-size:14px;line-height:1.85;color:var(--ink2)}
.caveats b{display:block;color:var(--ink);font-size:15px;margin-bottom:4px}
footer{text-align:center;font-size:13px;color:#174e45;padding:8px 16px 48px}
footer a{color:inherit}

#tip{position:fixed;z-index:50;pointer-events:none;background:#111;color:#fff;font-size:12.5px;line-height:1.5;padding:6px 10px;border-radius:8px;max-width:320px;opacity:0;transition:opacity .08s}

@media (max-width:860px){
  .tl-list{grid-template-columns:1fr 1fr}
  .tl-list li:nth-child(2)::after{display:none}
  .frow{grid-template-columns:1fr}
  .fhead{grid-row:auto}
  .law-btn{grid-template-columns:minmax(0,1fr) 30% 2.6em}
  .nav a:not(.go){display:none}
}
@media (max-width:560px){
  .brand{white-space:nowrap}
  .brand small{display:none}
  .nav a.go{white-space:nowrap}
  .pad{padding:40px 18px}
  .tl-list{grid-template-columns:1fr}
  .tl-list li::after{display:none}
  .item{padding:18px 16px}
  .facts>div{grid-template-columns:1fr;gap:0}
  .loc{display:block;margin:2px 0 0}
  .filters{position:static;margin:0 0 16px;padding:0 0 12px}
}
@media (prefers-reduced-motion:reduce){html{scroll-behavior:auto}}
</style></head>
<body>
<header class="topbar"><div class="topbar-in">
  <a class="brand" href="#top"><i></i>jp-law-lean<small>findings · 期間 4</small></a>
  <nav class="nav"><a href="#types">種類</a><a href="#semantic">意味の誤り</a><a href="#lean">Lean</a><a href="#issues">既知の問題</a><a class="go" href="#list">一件ずつ見る ›</a></nav>
</div></header>

<main class="sheet" id="top">
<section class="pad">
  <span class="eyebrow">e-Gov 法令データ・2026年12月8日時点・期間 4 まで</span>
  <h1><span class="nw">日本の現行法令</span> <span class="nw">8,999 件の全部を読んで</span><br><span class="nw">見つかった</span><span class="nw hl">条文の不整合 {{N}} 件</span></h1>
  <p class="lede">条文の中の「第◯条」「前項」が実在する条を指しているかを Lean 4 で証明し、括弧や法令名を機械で検査したうえで、全法令の本文 約 1.15 億字を LLM が読みました。読解・二次読解・反証の 3 つのモデルを通って残ったものだけを確定とし、確定 {{N}} 件のすべてに Lean で確かめる証拠を付けています。参照の切れや誤字だけでなく、<b>規定どうしの矛盾、どの場合にも入らない場合、向きが逆の文言、数値の食い違い</b>といった意味内容の誤りも含みます。</p>
  <div class="stats">
    <div class="stat main"><div class="lab">確定した不整合</div><div class="n">{{N}}<small>件</small></div>
      <div class="s">{{N_LAWS_HIT}} 法令。<span class="chip c-strong">重い誤り {{N_STRONG}}</span><span class="chip c-weak">軽い誤り {{N_WEAK}}</span><span class="chip c-stale">役目を終えた規定 {{N_STALE}}</span></div></div>
    <div class="stat"><div class="lab">現行の条文の誤り</div><div class="n">{{N_CUR}}<small>件</small></div><div class="s">e-Gov への反映の遅れの疑いを除いた控えめな数は {{N_NOLAG}} 件</div></div>
    <div class="stat"><div class="lab">意味内容の誤り</div><div class="n">{{N_SEM}}<small>件</small></div><div class="s">論理の誤りと数値の不一致。うち重い誤り {{N_SEM_STRONG}} 件。読解でしか見つからない</div></div>
    <div class="stat"><div class="lab">抜き取り検査の精度</div><div class="n">{{PREC}}<small>%</small></div><div class="s">確定から {{N_AUD}} 件を無作為に選んで原文で確認。保留を誤りに数えると {{PREC_U}}%</div></div>
  </div>
</section>

<section class="pad sub-bg">
  <div class="sec-en">Timeline</div><div class="sec-jp">期間 1 から 4 まで</div>
  <ol class="tl-list">
    <li><span class="tl-p">期間 1</span><h3>標本で判定</h3><div class="tl-n">{{P1_ERR}}<small>件</small></div><p>参照を Lean で検査し、機械の候補から引いた標本を複数モデルで判定。ほかに古い規定 {{P1_STALE}} 件。意味の誤りは対象外。</p></li>
    <li><span class="tl-p">期間 2</span><h3>機械の候補を全数判定</h3><div class="tl-n">977<small>件</small></div><p>参照切れ・括弧・法令名など 5,704 候補と、定義 235,202 件の範囲外の使用を、二次読解と反証にかけた。</p></li>
    <li><span class="tl-p">期間 3</span><h3>全法令を読解</h3><div class="tl-n">{{N}}<small>件</small></div><p>8,999 法令の本文を読解 → 二次読解 → 反証。機械の層と重複を除き、反映の遅れを判定。抜き取り検査で精度 {{PREC}}%。</p></li>
    <li class="now"><span class="tl-p">期間 4</span><h3>Lean を米国版と同じ強さに</h3><div class="tl-n">{{N_REFS}}<small>参照</small></div><p>実在の証明をすべてカーネル検査 (<code>decide +kernel</code>) にし、<code>native_decide</code> を外した。確定 {{N}} 件すべてに証拠を付けた。</p></li>
  </ol>
</section>

<section class="pad" id="types">
  <div class="sec-en">Types</div><div class="sec-jp">不整合の種類 (米国版に揃えた 5 つの種類)</div>
  <h2>どんな不整合があったか</h2>
  <p class="note">確定 {{N}} 件を、読み手がその不整合について問うこと (種類) と、直し方が変わる単位 (型) で分けました。種類の名前や型を押すと、下の一覧をそれで絞り込めます。</p>
  <div class="legend"><span><i style="background:var(--strong)"></i>重い誤り：意味が変わる・適用を誤らせる</span><span><i style="background:var(--weak)"></i>軽い誤り：意味は読み取れる書き誤り</span><span><i style="background:var(--stale)"></i>役目を終えた規定に残ったもの</span></div>
  <div class="frows">{{FAM_ROWS}}</div>
</section>

<section class="pad gray-bg" id="semantic">
  <div class="sec-en">Semantics</div><div class="sec-jp">意味内容の誤り</div>
  <h2>読んで初めて分かる誤り</h2>
  <p class="note">参照先が実在するか、括弧が合うかは機械で確かめられます。けれども「規定どうしが両立しない」「どの場合分けにも入らない人が出る」「不等号の向きが逆」「表の数値が前後と合わない」といった誤りは、条文の意味を読まないと見つかりません。期間 3 の全法令の読解で、初めてこれらを数えました。</p>
  <div class="sem-head">
    <div><b>{{N_SEM}}</b><span>論理の誤りと数値の不一致 (現行 {{N_SEM_CUR}} 件・重い誤り {{N_SEM_STRONG}} 件)</span></div>
    <div><b>{{N_MISM}}</b><span>参照先は実在するが、中身が合わない参照 (読解で発見・現行 {{N_MISM_CUR}} 件)</span></div>
    <div><b>{{N_OUTD}}</b><span>廃止された機関・法令・制度の名が残るもの</span></div>
  </div>
  <div class="sgrid">{{SEM_CARDS}}</div>
  <h3>参照先はあるのに、中身が合わない (重い誤りの例)</h3>
  <p class="note" style="margin-bottom:14px">Lean の実在の証明は通ってしまう誤りです。号の組み替えや項の繰り下げに追従しておらず、別の規定を指してしまっています。</p>
  <ul class="ex mm">{{MM_LIST}}</ul>
</section>

<section class="pad" id="lean">
  <div class="sec-en">Proof</div><div class="sec-jp">どう知ったか・Lean で何を確かめたか</div>
  <h2>知り方と、Lean の証拠の強さ</h2>
  <p class="note">米国版と同じく、不整合をどう知ったか (知り方) を分けて示します。Lean のカーネルが参照先の不存在を証明したもの、機械の検査で見つけたもの、読解で見つけたものの順に、根拠が強くなります。</p>
  <div class="bbar" role="img" aria-label="知り方の内訳：Lean で証明 {{N_PROVED}} 件、機械の検査 {{N_MECH}} 件、読解 {{N_READ}} 件">{{BASIS_BAR}}</div>
  <div class="bnote"><span>← 根拠が機械的で強い</span><span>LLM の判定による →</span></div>
  <ul class="bleg">{{BASIS_LEG}}</ul>
  <div class="lean-stats">
    <div><b>{{N_REFS}}</b><span>参照の「参照先が実在する」証明を、{{N_THM}} 個のカーネル検査の定理に (<code>decide +kernel</code>)</span></div>
    <div><b>0</b><span>全 45,051 定理の公理のうち、<code>native_decide</code> に由来するもの</span></div>
    <div><b>{{N_FACT}}</b><span>誤りの元になった機械的な事実 (参照先が無い・括弧が合わない など) を原文と木に対して確かめる確定</span></div>
    <div><b>{{N_QUOTE}}</b><span>引用が現行の原文と一字一句一致することだけを確かめる確定 (誤りであることの証明ではない)</span></div>
  </div>
  <details class="tbl"><summary>Lean の証拠の形ごとの内訳を見る</summary>
    <table class="ev"><thead><tr><th>知り方</th><th>証拠の形</th><th>件数</th><th>Lean で確かめること</th></tr></thead><tbody>{{EV_ROWS}}</tbody></table>
  </details>
</section>

<section class="pad gray-bg" id="laws">
  <div class="sec-en">Laws</div><div class="sec-jp">確定の多い法令</div>
  <h2>どの法令に多いか</h2>
  <p class="note">確定の多い 15 法令です。施行規則などの府省令が多くを占めます。押すと、下の一覧をその法令で絞り込めます。</p>
  <ol class="top">{{TOP_ROWS}}</ol>
</section>

<section class="pad" id="list">
  <div class="sec-en">Findings</div><div class="sec-jp">すべての不整合</div>
  <h2>{{N}} 件を条文とともに</h2>
  <p class="note">黄色の線が、指摘の箇所です。括弧の不整合では、相手の無い括弧を赤く塗っています。「どこがおかしいか」は 1 回目の読解 (機械の検査では検査の主張) を、その下は二次読解が条文を読んで書いた理由です。反証の試みと、Lean で確かめたことは開いて読めます。</p>
  <div class="filters" role="region" aria-label="絞り込み">
    <div class="seg" id="seg-g">
      <button type="button" data-g="" aria-pressed="true">すべて<span class="c">{{N}}</span></button>
      <button type="button" data-g="strong" aria-pressed="false">重い誤り<span class="c">{{N_STRONG}}</span></button>
      <button type="button" data-g="weak" aria-pressed="false">軽い誤り<span class="c">{{N_WEAK}}</span></button>
      <button type="button" data-g="stale" aria-pressed="false">役目を終えた規定<span class="c">{{N_STALE}}</span></button>
    </div>
    <select id="sel-f" aria-label="種類と型"><option value="">種類・型：すべて</option><option value="@sem">意味内容の誤り (論理・数値)</option>{{FAM_OPTS}}</select>
    <select id="sel-b" aria-label="知り方"><option value="">知り方：すべて</option><option value="proved">Lean で証明</option><option value="mechanical">機械の検査</option><option value="reading">読解</option></select>
    <label class="ck"><input type="checkbox" id="ck-lag">反映の遅れの疑いを除く</label>
    <label class="ck"><input type="checkbox" id="ck-aud">抜き取り検査したものだけ</label>
    <label class="search"><input id="q" type="search" placeholder="法令名・条文・理由で探す" aria-label="法令名・条文・理由で探す"></label>
    <div class="count" aria-live="polite"><span><b id="shown">{{N}}</b> 件</span><span id="chips"></span></div>
  </div>
  <p class="status" id="status" role="status">先頭の 30 件を表示しています。残りのデータを読み込んでいます…</p>
  <noscript><p class="status">一覧の表示には JavaScript が要ります。</p></noscript>
  <div class="items" id="items"></div>
  <button type="button" class="more-btn" id="more" hidden>さらに表示</button>
  <p class="empty" id="empty">当てはまる不整合はありません。</p>
</section>

<section class="pad sub-bg" id="issues">
  <div class="sec-en">Known issues</div><div class="sec-jp">データの既知の問題と、読むときの注意</div>
  <h2>この結果の弱いところ</h2>
  <ul class="issues">
    <li><b>抜き取り検査で、誤判定 {{N_AUD_BAD}} 件・保留 {{N_AUD_UNS}} 件</b>{{N_AUD}} 件のうち {{N_AUD_BAD}} 件は、別の読み手が原文で確かめて誤りでないとしました。定型の書き方を誤りとしたもの、読替えの意図の読み違い、条を示さない「第二項第一号」が自らの条を指すことの見落としです。一覧ではそれぞれの件に印を付けています。
      <ul class="aud">{{AUD_LIST}}</ul></li>
    <li><b>同じ ID の記録が 2 組 ({{DUPS}})</b>同じ区分・同じ引用で、直し方の文だけが違う記録です。期間 3 の「重複を除く {{N}} 件」はこの 2 件を重ねて数えていて、ID で数えると {{N_IDS}} 件です (期間 4 で発見)。このページでは 2 つ目に <code>_2</code> を付けて両方を示しています。</li>
    <li><b>e-Gov への反映の遅れの疑い {{N_LAG}} 件</b>参照先の法律だけが改正され、府省令の追従の改正が e-Gov にまだ載っていないだけかもしれないものです。条文としての不整合は実在しますが、控えめな数 ({{N_NOLAG}} 件) からは除いています。一覧の「反映の遅れの疑いを除く」で外せます。</li>
    <li><b>Lean の証拠の強さは件によって違う</b>{{N_QUOTE}} 件の証拠は、指摘の場所と引用が原文と一致することだけで、誤りかどうかは LLM の判定によります。また実在の証明は期間 3 の参照の抽出のままで、抽出が参照先を読み違えていれば、読み違えた先の実在を証明していることになります。</li>
    <li><b>見落としは測っていない</b>精度は確定の側だけを測ったものです。読解が拾わなかった誤りの数は分かりません。精度の 95% 区間はおよそ 94〜99% です。</li>
    <li><b>役目を終えた規定かどうかの区別は揺れる</b>適用の終わった附則・特例に残った不整合を現行の誤りと分けていますが、この区別は反証役と検査役で揺れます。揺れは主に見落としの側に出ます。</li>
    <li><b>検査役は完全には独立していない</b>抜き取り検査の読み手は Claude のサブエージェントで、二次読解 (Claude Sonnet 5.5) と同じ系統です。</li>
    <li><b>雛形ごと直す必要があるかもしれない</b>同じ字句が府省令の雛形の写しとして複数の法令にある例があります。不整合は実在しますが、一件ずつではなく雛形ごとの見直しが要るかもしれません。</li>
  </ul>
  <h3>読むときの注意</h3>
  <ul class="caveats">
    <li><b>法的な見解ではありません</b>判定は LLM によるもので、法制執務の専門家は見ていません。</li>
    <li><b>e-Gov の本文に基づいています</b>官報とは照合していません。字句の誤りには、e-Gov への転記の誤りが含まれる可能性があります。</li>
    <li><b>改正法の附則は読んでいません</b>字数の 22% を占めますが、標本で確定が本則の 1/10 だったため、読解の対象から外しました。</li>
  </ul>
</section>
</main>
<footer>jp-law-lean ・ 結果の詳細は <a href="{{LINK}}docs/FULL.md">docs/FULL.md</a>・<a href="{{LINK}}docs/LEAN4.md">docs/LEAN4.md</a>・分類は <a href="{{LINK}}docs/TAXONOMY.md">docs/TAXONOMY.md</a> ・ <a href="https://github.com/team-mirai/jp-law-lean">GitHub</a> ・ AGPL-3.0</footer>
<div id="tip" role="tooltip"></div>

{{HEAD_TAG}}
<script>
(() => {
  const FAM = {{FAMJS}};
  const NEEDS_FETCH = {{NEEDS_FETCH}};
  const EV = {{EVJS}};
  const SEM = new Set(['logic/conflict','logic/uncovered_case','logic/never_applies','logic/inverted','logic/ambiguous_term','logic/circular_definition','wording/figure']);
  const GL = {strong:['重い誤り','意味が変わる、または適用を誤らせる'], weak:['軽い誤り','意味は読み取れる書き誤り'], stale:['役目を終えた規定','適用の終わった附則・特例などに残った不整合']};
  const BL = {proved:'Lean で証明', mechanical:'機械の検査', reading:'読解'};
  const AL = {correct:'抜き取り検査：正しい', incorrect:'抜き取り検査：誤判定', unsure:'抜き取り検査：保留'};
  const PAGE = 30;
  const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

  // tooltip
  const tip = document.getElementById('tip');
  document.addEventListener('mousemove', e => {
    const t = e.target.closest('[data-tip]');
    if (!t) { tip.style.opacity = 0; return; }
    tip.textContent = t.dataset.tip;
    const w = tip.offsetWidth, h = tip.offsetHeight;
    tip.style.left = Math.min(innerWidth - w - 8, e.clientX + 12) + 'px';
    tip.style.top = (e.clientY - h - 12 < 0 ? e.clientY + 16 : e.clientY - h - 12) + 'px';
    tip.style.opacity = 1;
  });

  const state = {g:'', f:'', b:'', lag:false, aud:false, q:'', law:null, only:null};
  let DATA = null, LAWS = null, list = [], shownN = 0, full = false;
  const $ = id => document.getElementById(id);
  const status = (msg, err) => { const el = $('status'); el.textContent = msg || ''; el.classList.toggle('err', !!err); };
  const prep = items => items.map((it, n) => {
    it.n = n;
    it.t = LAWS[it.l][1];
    it.hay = (it.t + it.u + it.c.slice(0,3).join('') + it.e + it.r + (it.fx || '') + it.i).replace(/\s+/g, '');
    return it;
  });

  async function readData() {
    const el = $('blob');
    if (!el && !NEEDS_FETCH) throw new Error('ページのデータが見つかりません。ファイルが途中で切れているかもしれません');
    if (el) {
      if (!('DecompressionStream' in window)) throw new Error('このブラウザは埋め込んだデータの展開 (DecompressionStream) に対応していません');
      try {
        const bin = Uint8Array.from(atob(el.textContent.trim()), c => c.charCodeAt(0));
        return await new Response(new Blob([bin]).stream().pipeThrough(new DecompressionStream('gzip'))).text();
      } catch (e) { throw new Error('ページに埋め込んだデータが壊れているか、途中で切れています'); }
    }
    const res = await fetch('data.json');
    if (!res.ok || !res.body) throw new Error('data.json を読めませんでした (' + res.status + ')');
    const reader = res.body.getReader(), chunks = [];
    let got = 0;
    for (;;) {
      const {done, value} = await reader.read();
      if (done) break;
      chunks.push(value); got += value.length;
      status(`先頭の 30 件を表示しています。残りのデータを読み込んでいます… ${(got / 1048576).toFixed(1)} MB`);
    }
    return new Blob(chunks).text();
  }

  async function load() {
    const p = JSON.parse(await readData());
    LAWS = p.laws;
    DATA = prep(p.items);
    full = true;
  }

  function ctxHTML(it) {
    const [pre, q, post, hc, tc] = it.c;
    let body;
    if (it.br) {
      const s = pre, pairs = {'）':'（','」':'「'}, st = {'（':[], '「':[]}, bad = new Set();
      [...s].forEach((ch, i) => { if (st[ch]) st[ch].push(i); else if (pairs[ch]) { const a = st[pairs[ch]]; a.length ? a.pop() : bad.add(i); } });
      Object.values(st).forEach(a => a.forEach(i => bad.add(i)));
      body = [...s].map((ch, i) => bad.has(i) ? `<mark class="bad" title="対応する括弧が無い">${esc(ch)}</mark>` : ('（）「」'.includes(ch) ? `<span class="br">${esc(ch)}</span>` : esc(ch))).join('');
    } else {
      body = esc(pre) + (q ? `<mark>${esc(q)}</mark>` : '') + esc(post);
    }
    return (hc ? '<span class="cut">…</span>' : '') + body + (tc ? '<span class="cut">…</span>' : '');
  }

  function card(it) {
    const fam = FAM[it.f] || [it.f, {}];
    const kind = fam[1][it.k] || it.k;
    const tags = [`<span class="sev s-${it.g}" title="${esc(GL[it.g][1])}">${esc(GL[it.g][0])}</span>`,
      `<span class="tag fam">${esc(fam[0])}：${esc(kind)}</span>`,
      `<span class="tag bs-${it.b}">${esc(BL[it.b])}</span>`];
    if (it.lag) tags.push(`<span class="tag lag" title="参照元の版 (${esc(it.lag)}) の後に参照先が改正された。e-Gov への反映の遅れかもしれない">反映の遅れの疑い</span>`);
    if (it.a) tags.push(`<span class="tag au-${it.a[0]}">${esc(AL[it.a[0]])}</span>`);
    const rd = it.s === 'reading';
    const judges = rd
      ? [['1 回目の読解','GPT-6.1 terra'],['二次読解','Claude Sonnet 5.5：誤り'],['反証','Gemini 3.1 Pro：崩れず']]
      : (it.jb && it.jb.startsWith('prior')
          ? [['機械の検査', it.s === 'definition' ? '定義の範囲' : it.cls],['期間 1 の判定', it.jb === 'prior:adjudicated' ? '裁定で誤り' : '読み手とパネルで誤り']]
          : [['機械の検査', it.s === 'definition' ? '定義の範囲' : it.cls],['二次読解','Claude Sonnet 5.5：誤り'],['反証','Gemini 3.1 Pro：崩れず']]);
    const leanTxt = esc(EV[it.ev] || '') + (it.wk ? `（${esc(it.wk)}）` : '');
    const facts = [`<div><dt>Lean の証拠</dt><dd>${leanTxt}<br><code>${esc(it.th)}</code>${it.ft ? ` ・ 不存在の定理 <code>${esc(it.ft)}</code>` : ''}</dd></div>`];
    if (it.a) facts.push(`<div><dt>抜き取り検査</dt><dd>${esc(it.a[1])}</dd></div>`);
    return `<article class="item g-${it.g}${state.only === it.i ? ' focus' : ''}" id="${esc(it.i)}">
  <div class="meta">${tags.join('')}<a class="pid" href="#${esc(it.i)}">${esc(it.i)}</a></div>
  <h3 class="law">${esc(it.t)}<span class="loc">${esc(it.u)}</span></h3>
  <blockquote class="quote">${ctxHTML(it)}</blockquote>
  <div class="blk lead"><div class="blk-h">どこがおかしいか</div><p>${esc(it.e)}</p></div>
  <div class="blk"><div class="blk-h">二次読解の理由</div><p>${esc(it.r)}</p></div>
  ${it.fx ? `<div class="blk fix"><div class="blk-h">直し方の案</div><p>${esc(it.fx)}</p></div>` : ''}
  <details class="more"><summary>反証の試み (崩れなかった理由)</summary><p>${esc(it.x)}</p></details>
  <dl class="facts">${facts.join('')}</dl>
  <div class="foot"><ul class="judges">${judges.map(([a,b]) => `<li><span>${esc(a)}</span><b>${esc(b)}</b></li>`).join('')}</ul>
    <a class="egov" href="https://laws.e-gov.go.jp/law/${esc(LAWS[it.l][0])}" target="_blank" rel="noopener">e-Gov で条文を読む<span class="arr" aria-hidden="true">›</span></a></div>
</article>`;
  }

  function filter() {
    if (state.only) return DATA.filter(it => it.i === state.only);
    const q = state.q.replace(/\s+/g, '');
    return DATA.filter(it =>
      (!state.g || it.g === state.g) &&
      (!state.f || (state.f === '@sem' ? SEM.has(it.f + '/' + it.k) : (state.f.includes('/') ? it.f + '/' + it.k === state.f : it.f === state.f))) &&
      (!state.b || it.b === state.b) &&
      (!state.lag || !it.lag) &&
      (!state.aud || it.a) &&
      (state.law === null || it.l === state.law) &&
      (!q || it.hay.includes(q)));
  }

  function chips() {
    const out = [];
    if (state.only) out.push(['1 件だけ表示 (' + state.only + ')。押すと一覧に戻る', () => { state.only = null; history.replaceState(null, '', location.pathname); }]);
    else if (state.law !== null) out.push(['法令：' + LAWS[state.law][1], () => state.law = null]);
    if (!state.only && state.f) out.push([$('sel-f').selectedOptions[0].textContent, () => { state.f = ''; $('sel-f').value = ''; }]);
    if (!state.only && state.b) out.push(['知り方：' + BL[state.b], () => { state.b = ''; $('sel-b').value = ''; }]);
    $('chips').innerHTML = out.map(([t], i) => `<span class="on">${esc(t)}<button type="button" data-x="${i}" aria-label="外す">×</button></span>`).join('')
      + (out.length || state.g || state.q || state.lag || state.aud ? ' <button type="button" class="reset" id="reset">絞り込みをすべて外す</button>' : '');
    $('chips').querySelectorAll('[data-x]').forEach(b => b.onclick = () => { out[+b.dataset.x][1](); apply(); });
    const r = $('reset'); if (r) r.onclick = () => { Object.assign(state, {g:'', f:'', b:'', lag:false, aud:false, q:'', law:null, only:null}); $('sel-f').value=''; $('sel-b').value=''; $('ck-lag').checked=false; $('ck-aud').checked=false; $('q').value=''; history.replaceState(null, '', location.pathname); apply(); };
  }

  function apply() {
    if (!DATA) return;
    list = filter();
    shownN = 0;
    $('items').innerHTML = '';
    more();
    $('shown').textContent = list.length.toLocaleString();
    $('empty').style.display = list.length ? 'none' : 'block';
    document.querySelectorAll('#seg-g button').forEach(b => b.setAttribute('aria-pressed', String(b.dataset.g === state.g)));
    chips();
  }
  function more() {
    const next = list.slice(shownN, shownN + PAGE);
    $('items').insertAdjacentHTML('beforeend', next.map(card).join(''));
    shownN += next.length;
    const left = list.length - shownN;
    $('more').hidden = left <= 0 || !full;
    $('more').textContent = `さらに ${Math.min(PAGE, left)} 件を表示（残り ${left.toLocaleString()} 件）`;
  }
  $('more').onclick = more;

  const toList = () => document.getElementById('list').scrollIntoView();
  document.querySelectorAll('#seg-g button').forEach(b => b.onclick = () => { state.g = b.dataset.g; state.only = null; apply(); });
  $('sel-f').onchange = e => { state.f = e.target.value; state.only = null; apply(); };
  $('sel-b').onchange = e => { state.b = e.target.value; state.only = null; apply(); };
  $('ck-lag').onchange = e => { state.lag = e.target.checked; state.only = null; apply(); };
  $('ck-aud').onchange = e => { state.aud = e.target.checked; state.only = null; apply(); };
  let qt; $('q').oninput = e => { clearTimeout(qt); qt = setTimeout(() => { state.q = e.target.value; state.only = null; apply(); }, 150); };
  const setF = v => { state.f = v; $('sel-f').value = v; state.only = null; state.g = ''; apply(); toList(); };
  document.querySelectorAll('.fhead').forEach(b => b.onclick = () => setF(b.dataset.f));
  document.querySelectorAll('.kchip,.more-k').forEach(b => b.onclick = () => setF(b.dataset.f + '/' + b.dataset.k));
  document.querySelectorAll('.law-btn').forEach(b => b.onclick = () => { state.law = +b.dataset.l; state.only = null; apply(); toList(); });

  function fromHash() {
    const id = decodeURIComponent(location.hash.slice(1));
    if (!DATA || !id || !DATA.some(it => it.i === id)) return false;
    state.only = id; apply();
    requestAnimationFrame(() => document.getElementById(id)?.scrollIntoView());
    return true;
  }
  window.addEventListener('hashchange', fromHash);

  // 先頭の 1 ページは全件のデータを待たずに描く
  try {
    const h = JSON.parse($('head-data').textContent);
    LAWS = h.laws; DATA = prep(h.items); apply();
  } catch (e) { status('先頭の不整合を描けませんでした：' + e.message, true); }
  const slow = setTimeout(() => { if (!full) status('残りのデータの読み込みに時間がかかっています。先頭の 30 件だけを表示しています…'); }, 15000);
  const start = () => load().then(() => { clearTimeout(slow); status(''); if (!fromHash()) apply(); })
    .catch(err => { clearTimeout(slow); status(`残りのデータを読み込めませんでした (${err.message})。先頭の 30 件だけを表示しています。絞り込みと検索も、この 30 件の中だけで働きます。`, true); });
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start); else start();
})();
</script>
{{DATA_TAG}}
</body></html>
"""

if __name__ == "__main__":
    main(sys.argv[2] if len(sys.argv) > 2 and sys.argv[1] == "--artifact" else None)
