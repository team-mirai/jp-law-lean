import collections
import html
import json
import math
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = ROOT / "data"
sys.path.insert(0, str(ROOT / "py"))
from finalize import CENSUS, GONE, OVERRIDE

CLASS_LABEL = {
    "R-INT": "自法令内の参照先が無い",
    "R-EXT": "他法令の参照先が無い",
    "R-SUP": "原始附則からの参照",
    "R-REL": "前条・次項の相手が無い",
    "LNIF": "参照先の法令がデータに無い",
    "STRUCT": "条番号の重複・欠番",
    "TXT-DAI": "「第」「条」の脱字・衍字",
    "CITE": "法令名と法令番号の食い違い",
    "TXT-BR": "括弧の不整合",
    "TXT-REP": "語の重複",
}
TAXONOMY = [
    ("参照", "参照先の条項が無い・削除済み", ["R-INT", "R-EXT"]),
    ("参照", "前条・次項などの相手が無い", ["R-REL"]),
    ("字句", "「第」の脱字・「条」の衍字", ["TXT-DAI"]),
    ("字句", "法令名・法令番号の誤り", ["CITE"]),
    ("字句", "括弧の不整合", ["TXT-BR"]),
    ("字句", "語の重複", ["TXT-REP"]),
]
ADJ_LABEL = {
    "real_error": "誤り",
    "stale_in_spent_provision": "古い規定に残った参照",
    "not_error_convention": "起草慣行上正しい",
    "data_issue_egov": "e-Gov データの問題",
    "false_positive_parser": "解析の誤り",
    "unclear": "判断できない",
}
MUTATION_LABEL = {
    "dangling_internal": "存在しない条番号に書き換え",
    "deleted_target": "参照先の条を「削除」に",
    "no_antecedent": "第1項に「前項」を入れる",
    "repeat": "「を」を「をを」に",
    "missing_dai": "「第」を1つ落とす",
    "bracket": "閉じ括弧を1つ消す",
}


def load(name, default=None):
    p = D / name
    return json.loads(p.read_text()) if p.exists() else default


def wilson(k, n, z=1.96):
    if n == 0:
        return 0, 0
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, c - h), min(1.0, c + h)


def crossjudge_summary(verified):
    items = load("crossjudge/items.json")
    if not items:
        return None
    votes = {}
    models = set()
    for f in (D / "crossjudge").glob("*_b*.json"):
        r = json.loads(f.read_text())
        m = r["model"].split("/")[-1]
        models.add(m)
        for i, x in r["results"].items():
            votes.setdefault(i, {})[m] = x
    models = sorted(models)
    rows = []
    for it in items:
        v = votes.get(it["id"], {})
        real = sum(1 for m in models if v.get(m, {}).get("verdict") == "real_error")
        rows.append({**it, "real": real, "n": sum(1 for m in models if m in v),
                     "by": {m: v.get(m, {}).get("verdict") for m in models}})
    def agg(group):
        g = [r for r in rows if r["group"] == group and r["n"] == len(models)]
        return {"n": len(g), "majority_real": sum(r["real"] * 2 > len(models) for r in g),
                "all_real": sum(r["real"] == len(models) for r in g),
                "none_real": sum(r["real"] == 0 for r in g)}
    per_model = {}
    for m in models:
        c = [r for r in rows if r["group"] == "confirmed" and r["by"].get(m)]
        n = [r for r in rows if r["group"] == "rejected" and r["by"].get(m)]
        per_model[m] = {"confirmed_agree": sum(r["by"][m] == "real_error" for r in c), "confirmed_n": len(c),
                        "rejected_flag": sum(r["by"][m] == "real_error" for r in n), "rejected_n": len(n)}
    by_cls = {}
    for r in rows:
        if r["group"] != "confirmed" or r["n"] != len(models):
            continue
        b = by_cls.setdefault(r["cls"], {"n": 0, "kept": 0})
        b["n"] += 1
        b["kept"] += r["real"] * 2 > len(models)
    return {"models": models, "confirmed": agg("confirmed"), "rejected": agg("rejected"),
            "per_model": per_model, "by_cls": by_cls,
            "flipped": [r for r in rows if r["group"] == "rejected" and r["real"] * 2 > len(models)]}


def esc(s):
    return html.escape(str(s))


def bar_rows(rows, maxv, fmt=lambda v: f"{v:,}", width=360):
    out = []
    for label, v, tip in rows:
        w = max(2, round(width * v / maxv)) if maxv else 2
        out.append(f'<div class="row" data-tip="{esc(tip)}"><span class="lab">{esc(label)}</span>'
                   f'<svg class="bar" width="{width + 70}" height="20" role="img" aria-label="{esc(label)} {esc(fmt(v))}">'
                   f'<path d="M0 4 H{w - 4} a4 4 0 0 1 4 4 V12 a4 4 0 0 1 -4 4 H0 Z" class="s1"/>'
                   f'<text x="{w + 6}" y="15" class="val">{esc(fmt(v))}</text></svg></div>')
    return "\n".join(out)


def stacked_rows(rows, maxv, width=360):
    out = []
    for label, a, b, tip in rows:
        wa = round(width * a / maxv)
        wb = round(width * b / maxv)
        segs = []
        if wa:
            r = 0 if wb else 4
            segs.append(f'<path d="M0 4 H{wa - r} a{r} {r} 0 0 1 {r} {r} V{16 - r} a{r} {r} 0 0 1 -{r} {r} H0 Z" class="s1"/>')
        if wb:
            x0 = wa + (2 if wa else 0)
            segs.append(f'<path d="M{x0} 4 H{x0 + wb - 4} a4 4 0 0 1 4 4 V12 a4 4 0 0 1 -4 4 H{x0} Z" class="s2"/>')
        tot = a + b
        x = wa + wb + (2 if wa and wb else 0) + 6
        out.append(f'<div class="row" data-tip="{esc(tip)}"><span class="lab">{esc(label)}</span>'
                   f'<svg class="bar" width="{width + 70}" height="20" role="img" aria-label="{esc(label)} strong {a} slip {b}">'
                   + "".join(segs) + f'<text x="{x}" y="15" class="val">{tot}</text></svg></div>')
    return "\n".join(out)


def ci_rows(rows, width=360):
    out = [f'<div class="row axis"><span class="lab"></span><svg width="{width + 70}" height="18">'
           + "".join(f'<line x1="{round(width * t / 100)}" y1="0" x2="{round(width * t / 100)}" y2="18" class="grid"/>'
                     f'<text x="{round(width * t / 100) + 2}" y="12" class="tick">{t}%</text>' for t in (0, 25, 50, 75, 100))
           + "</svg></div>"]
    for label, k, n, tip, census in rows:
        lo, hi = (k / n, k / n) if census else wilson(k, n)
        p = k / n if n else 0
        x, xl, xh = (round(width * q) for q in (p, lo, hi))
        out.append(f'<div class="row" data-tip="{esc(tip)}"><span class="lab">{esc(label)}</span>'
                   f'<svg width="{width + 70}" height="20" role="img" aria-label="{esc(label)} {k}/{n}">'
                   + "".join(f'<line x1="{round(width * t / 100)}" y1="0" x2="{round(width * t / 100)}" y2="20" class="grid"/>' for t in (0, 25, 50, 75, 100))
                   + ("" if census else f'<line x1="{xl}" y1="10" x2="{xh}" y2="10" class="whisker"/>')
                   + f'<circle cx="{x}" cy="10" r="5" class="dot"/>'
                   f'<text x="{width + 6}" y="15" class="val">{k}/{n}</text></svg></div>')
    return "\n".join(out)


def timeline(events, start=2015, end=2027, width=760):
    def X(date):
        y, m = int(date[:4]), int(date[5:7])
        return 40 + round((width - 80) * ((y + (m - 1) / 12) - start) / (end - start))
    ticks = "".join(f'<line x1="{X(f"{y}-01")}" y1="60" x2="{X(f"{y}-01")}" y2="66" class="axisline"/>'
                    f'<text x="{X(f"{y}-01")}" y="80" class="tick" text-anchor="middle">{y}</text>' for y in range(start, end + 1, 2))
    marks = []
    grouped = {}
    for e in events:
        grouped.setdefault((e["date"], e["num"]), []).append(e)
    same_day = collections.Counter(d for d, _ in grouped)
    seen_day = collections.Counter()
    items = []
    for i, ((date, num), es) in enumerate(sorted(grouped.items())):
        j = seen_day[date]
        seen_day[date] += 1
        x = X(date) + round((j - (same_day[date] - 1) / 2) * 18)
        tip = " / ".join(f'{e["src"]} → {e["tgt"]}「{e["raw"]}」' for e in es)
        marks.append(f'<g data-tip="{esc(date + "：" + es[0]["law"] + "（" + num + "）。" + tip)}">'
                     f'<circle cx="{x}" cy="60" r="{5 + 2 * (len(es) - 1)}" class="dot"/>'
                     f'<text x="{x}" y="{44 - 2 * (len(es) - 1)}" class="ann" text-anchor="middle">{i + 1}</text></g>')
        items.append(f'<li><span class="tick">{date}</span> {esc(num)}（{len(es)} 件）：{esc("、".join(sorted({e["src"] for e in es})))}</li>')
    return (f'<svg viewBox="0 0 {width} 100" class="timeline" role="img" aria-label="後から壊れた参照の発生時点">'
            f'<line x1="40" y1="60" x2="{width - 40}" y2="60" class="axisline"/>{ticks}{"".join(marks)}</svg>'
            f'<ol class="tl-list">{"".join(items)}</ol>')


def main():
    verified = [r for r in load("verified.json") if r["id"] not in GONE]
    final = load("final.json")
    fs = load("final_summary.json")
    est = fs["estimates"]
    cat = {r["id"]: r["category"] for r in final}
    origins = [o for o in load("origins.json", []) if cat.get(o["id"]) in ("real_error", "stale_in_spent_provision")]
    mut = load("mutation_results.json", {}).get("per_kind", {})
    li = load("lean_index.json")
    cache = load("viz_cache.json")
    cj = crossjudge_summary(verified)
    conf = [r for r in final if r["final"]]
    stale = [r for r in final if r["stale"]]
    judged = len(final)

    tax_rows = []
    for kind, label, clss in TAXONOMY:
        rs = [r for r in conf if r["cls"] in clss]
        a = sum(r["severity"] == "strong" for r in rs)
        b = sum(r["severity"] == "slip" for r in rs)
        tax_rows.append((f"{kind}｜{label}", a, b, f"{label}: strong {a} 件・slip {b} 件"))

    PREC_ORDER = ["TXT-REP", "TXT-DAI", "R-REL", "CITE", "R-INT", "TXT-BR", "R-EXT", "R-SUP", "STRUCT", "LNIF"]
    prec_rows = []
    for cls in PREC_ORDER:
        e = est[cls]
        n = sum(1 for r in final if r["cls"] == cls and r["in_pool"])
        k = e["final"]["k"]
        if cls not in CENSUS:
            span = f"推定 {e['final']['est']:,} 件（95% 区間 {e['final']['lo']:,}〜{e['final']['hi']:,}）"
        elif e["unjudged"]:
            span = f"{k} 件（ほかに {e['unjudged']} 件が未判定）"
        else:
            span = f"{k} 件（全件判定）"
        tip = f"{CLASS_LABEL[cls]}：判定 {n} 件中 {k} 件が誤り。古い規定に残った参照は別に {e['stale']['k']} 件。母集団 {e['population']:,} 件、{span}"
        prec_rows.append((CLASS_LABEL[cls], k, n, tip, cls in CENSUS))
    est_real = sum(e["final"]["est"] for e in est.values())
    est_stale = sum(e["stale"]["est"] for e in est.values())

    broke = [{"date": o["broken_by"]["date"], "law": o["broken_by"]["law"], "num": o["broken_by"]["num"],
              "src": o["src_title"], "tgt": o["tgt_title"], "raw": o["raw"]} for o in origins if o["origin"] == "broke_later"]
    n_before = sum(o["origin"] == "before_history" for o in origins)
    n_written = sum(o["origin"] == "wrong_when_written" for o in origins)
    n_err = sum(o["origin"] == "error" for o in origins)
    years = [o["history_from"][:4] for o in origins if o.get("history_from")]
    n_left = sum(not r["in_pool"] for r in final)
    n_manual = sum(r["basis"] == "manual" for r in final)

    r_ext_n = sum(1 for r in final if r["cls"] == "R-EXT" and r["in_pool"])
    r_ext_k = sum(r["final"] for r in final if r["cls"] == "R-EXT")
    r_ext_s = sum(r["stale"] for r in final if r["cls"] == "R-EXT")
    hot_rows = [(h["law"], h["n"], f"{h['law']}：解決できなかった参照 {h['n']} 件（機械検出の候補。誤りとは限らない）") for h in cache["hotspots"]]
    mut_rows = [(MUTATION_LABEL[k], 100 * v["recall"], f"{MUTATION_LABEL[k]}：{v['trials']} 回中 {v['detected']} 回検出") for k, v in mut.items()]

    examples = [
        ("strong", "特定周波数変更対策業務及び特定周波数終了対策業務に関する規則 第3条第2号",
         "「第十一号に掲げる範囲の無線局に該当するものを除く」とあるが、第3条の号は第八号まで。e-Gov の版では令和7年総務省令第94号で号が 13 から 8 に減り、引く側が残った。"),
        ("strong", "コンビナート等保安規則 第49条の9第4号",
         "「第六条第一項第十一号から第十三号まで」に適合することを求めるが、同規則の第6条第1項は3号まで。一般高圧ガス保安規則の文言を写したまま残ったとみられ、技術基準の参照先が無い。"),
        ("strong", "水質汚濁防止法施行規則 第9条第1号・第4号",
         "「法第二十三条第一項第一号、第四号又は第七号に規定する特定施設」。番号は法第23条第1項の表の行を指す。表の行が増えて特定施設の行は一・五・九に移ったが、引く側が古い行番号のまま。電気工作物と廃油処理施設が外れて読める。"),
        ("strong", "船舶消防設備規則 第64条第7項",
         "「第五十七条の二第二項若しくは第三項」を準用の対象にしているが、第57条の2は1項だけ。"),
        ("slip", "児童福祉法施行令 第44条の12第1項第3号",
         "「第四十四条の八第二項第二号、第三号又は第七号」。第2項に号は無く、指定拒否の事由は第3項にある。同じ構造の障害者総合支援法施行令は正しく「第三項」と書いている。"),
        ("slip", "マンションの管理の適正化の推進に関する法律施行規則 第70条第5項",
         "「登録を受けようとする者にに対し」：「に」が重複。修正前のチェックは許可リストでこれを消していた。"),
        ("slip", "児童福祉法施行規則 第36条の30の6の8第2項", "「法第第三十三条の二十三の三第二項」：「第」が重複。"),
        ("slip", "住民基本台帳法別表の事務を定める省令 第1条", "「特別Ｂ型肝炎ウイルス感染者給付金等の支給に関する特別措置法」：正しくは「特定」。"),
    ]
    stale_examples = [
        ("阪神・淡路大震災の国税特例法・施行令・施行規則", "租税特別措置法の連結納税の条（第68条の41 など）を引いたまま。連結納税は令和2年改正で廃止された。割増償却の適用期間（平成7〜12年の取得分）も終わっており、実際には働かない。"),
        ("企業再建整備法施行令 第27条第3項", "平成17年に削除された商法 第125条を準用したまま。戦後の企業整備のための一回限りの手続。"),
        ("独立行政法人造幣局法・国立印刷局法の整備政令", "改題され条を置かなくなった昭和25年政令の「第一条」を準用したまま。両法人が成立した平成15年より前の退職者に関わる納付の経過措置。"),
    ]

    lean_ok = ("def refs_340AC0000000034_000_data : List Ref := [\n  ⟨0, 0, [], T_140AC0000000045, ⟨223, none, none⟩, ⟨[198], none, none⟩⟩, …]\n"
               "theorem refs_340AC0000000034_000 : refs_340AC0000000034_000_data.all Ref.checkTarget = true := by decide +kernel")
    lean_fail = "theorem fail_413M60000008104_470cf41e :\n  resolve T_413M60000008104 ⟨[3], some 1, some [11]⟩ = .missingItem := by decide +kernel"

    cj_html = ""
    if cj:
        ms = cj["models"]
        c, n = cj["confirmed"], cj["rejected"]
        new = [r for r in final if r["set"] == "new" and r["panel_judged"]]
        nb = {"claude": sum(r["claude"] for r in new), "panel": sum(r["panel_real"] * 2 > r["panel_n"] for r in new),
              "both": sum(r["claude"] and r["panel_real"] * 2 > r["panel_n"] for r in new)}
        adj = collections.Counter(r["category"] for r in final if r["basis"] == "adjudicated")
        nb_split = collections.Counter(r["category"] for r in new if r["basis"] == "claude+panel")
        model_rows = [(m, round(100 * p["confirmed_agree"] / p["confirmed_n"]) if p["confirmed_n"] else 0,
                       f"{m}：先の確定 {p['confirmed_n']} 件中 {p['confirmed_agree']} 件で誤りと判定。棄却標本 {p['rejected_n']} 件中 {p['rejected_flag']} 件を誤りと判定")
                      for m, p in cj["per_model"].items()]
        adj_rows = [(ADJ_LABEL[k], v, f"{ADJ_LABEL[k]}：{v} 件") for k, v in adj.most_common()]
        cj_html = f"""
<section id="cross"><h2>他社モデルとの照合</h2>
<p class="lede">Claude の読み手だけでは、同じ系統のモデルが同じ癖で誤るおそれがある。候補に機械チェックの主張と条文を添え、{len(ms)} つのモデル（{esc('、'.join(ms))}。うち他社は 2 つ）に独立に判定させた。先の確定 {c['n']} 件と棄却標本 {n['n']} 件、修正で新たに出た候補 {len(new)} 件が対象。</p>
<div class="tiles">
<div class="tile"><div class="tl">先の確定のうち過半数が誤りと認めた</div><div class="tv">{c['majority_real']} / {c['n']}</div></div>
<div class="tile"><div class="tl">棄却標本のうち過半数が誤りとした</div><div class="tv">{n['majority_real']} / {n['n']}</div></div>
<div class="tile"><div class="tl">新しい候補で Claude とパネルがともに誤り（2 回目は古い規定を含む）</div><div class="tv">{nb['both']}</div><div class="ts">Claude {nb['claude']} 件（2 回目の修正で出た候補は古い規定とした分を含む） ／ パネル過半数 {nb['panel']} 件。最終の内訳は誤り {nb_split['real_error']}、古い規定 {nb_split['stale_in_spent_provision']}、解析の誤り {nb_split['false_positive_parser']}</div></div>
</div>
<h3>先の確定例のうち、各モデルが誤りと判定した割合</h3>
{bar_rows(model_rows, 100, fmt=lambda v: f"{v}%")}
<h3>判断が分かれた {sum(adj.values())} 件の裁定（Claude Opus と Claude Fable が同じ物差しで独立に判定）</h3>
<p class="lede">分かれた理由の大半は、役目を終えた一回限りの規定が古い条番号を引く場合に誤りと数えるかどうかだった。これを「古い規定に残った参照」として誤りと分けた。2 者の裁定が割れた {len(OVERRIDE)} 件は、同じ形の前例に揃えて決めた。</p>
{bar_rows(adj_rows, max(adj.values()))}
<details><summary>表で見る</summary><table><tr><th>裁定</th><th>件数</th></tr>{"".join(f'<tr><td>{esc(l)}</td><td>{v}</td></tr>' for l, v, _ in adj_rows)}</table></details>
</section>"""

    status = cache["status"]
    L = cache["lean"]
    funnel = [
        ("抽出した参照", f"{cache['refs_total']:,}"),
        ("Lean で照合した参照", f"{cache['tree_refs']:,}"),
        ("Lean で実在を証明したキー", f"{L['positive_keys']:,}"),
        ("不存在の定理", f"{len(li['negative']):,}"),
        ("判定した候補", f"{judged}"),
        ("母集団に残る候補", f"{judged - n_left}"),
        ("確定した誤り", f"{len(conf)}"),
    ]

    page = f"""<!doctype html>
<html lang="ja"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>日本の現行法令を Lean で検証する</title>
<style>
.viz-root{{color-scheme:light;--surface-1:#fff;--plane:#f9f9f9;--ink:#191919;--ink2:#666;--grid:#e7e7e7;--axis:#c2c2c2;--s1:#257de0;--s2:#f47230;--ring:#fff;--border:rgba(11,11,11,.10)}}
@media (prefers-color-scheme:dark){{.viz-root{{color-scheme:dark;--surface-1:#191919;--plane:#0b0b0b;--ink:#efefef;--ink2:#9c9c9c;--grid:#303030;--axis:#474747;--s1:#338ced;--s2:#e76624;--ring:#191919;--border:rgba(255,255,255,.10)}}}}
*{{box-sizing:border-box}}
body{{margin:0;background:var(--plane);color:var(--ink);font:15px/1.7 "Hiragino Sans","Hiragino Kaku Gothic ProN",system-ui,sans-serif}}
.viz-root{{background:var(--plane);color:var(--ink)}}
main{{max-width:980px;margin:0 auto;padding:40px 24px 80px}}
h1{{font-size:30px;line-height:1.35;margin:0 0 8px}}
h2{{font-size:21px;margin:56px 0 8px;padding-top:8px;border-top:1px solid var(--grid)}}
h3{{font-size:15px;margin:24px 0 8px;color:var(--ink2);font-weight:600}}
.lede{{color:var(--ink2);margin:0 0 16px}}
.hero{{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:12px;margin:28px 0}}
.tiles{{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;margin:16px 0}}
.tile{{background:var(--surface-1);border:1px solid var(--border);border-radius:10px;padding:14px 16px}}
.tl{{color:var(--ink2);font-size:13px}}
.tv{{font-size:28px;font-weight:600;line-height:1.3}}
.ts{{color:var(--ink2);font-size:12px}}
.card{{background:var(--surface-1);border:1px solid var(--border);border-radius:10px;padding:18px 20px;margin:12px 0}}
.row{{display:flex;align-items:center;gap:12px;min-height:26px}}
.lab{{flex:0 0 270px;font-size:13px;text-align:right;color:var(--ink)}}
.val,.tick,.ann{{fill:var(--ink2);font-size:12px;font-variant-numeric:tabular-nums}}
.ann{{fill:var(--ink);font-size:12px}}
.s1{{fill:var(--s1)}} .s2{{fill:var(--s2)}}
.grid{{stroke:var(--grid);stroke-width:1}}
.axisline{{stroke:var(--axis);stroke-width:1}}
.leader{{stroke:var(--axis);stroke-width:1}}
.whisker{{stroke:var(--s1);stroke-width:2;stroke-linecap:round}}
.dot{{fill:var(--s1);stroke:var(--ring);stroke-width:2}}
.legend{{display:flex;gap:18px;font-size:13px;color:var(--ink2);margin:4px 0 10px 282px}}
.key{{display:inline-block;width:10px;height:10px;border-radius:3px;margin-right:6px;vertical-align:-1px}}
.funnel{{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:0;margin:12px 0}}
.step{{padding:12px 14px;border-left:3px solid var(--s1);background:var(--surface-1);margin:0 6px 6px 0;border-radius:0 8px 8px 0}}
.step .tv{{font-size:22px}}
pre{{background:var(--surface-1);border:1px solid var(--border);border-radius:8px;padding:12px 14px;overflow:auto;font-size:12.5px;line-height:1.55}}
.ex{{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:12px}}
.ex .card{{margin:0}}
.badge{{display:inline-block;font-size:11px;padding:1px 8px;border-radius:999px;border:1px solid var(--border);color:var(--ink2);margin-bottom:6px}}
.ex h4{{margin:0 0 6px;font-size:14px}}
.ex p{{margin:0;font-size:13.5px}}
details{{margin:10px 0}} summary{{cursor:pointer;color:var(--ink2);font-size:13px}}
table{{border-collapse:collapse;font-size:13px;margin-top:8px;font-variant-numeric:tabular-nums}}
td,th{{border-bottom:1px solid var(--grid);padding:4px 10px;text-align:left}}
#tip{{position:fixed;pointer-events:none;background:var(--surface-1);color:var(--ink);border:1px solid var(--border);border-radius:8px;padding:8px 10px;font-size:12.5px;max-width:360px;box-shadow:0 4px 16px rgba(0,0,0,.12);display:none;z-index:9}}
[data-tip]{{cursor:default}} [data-tip]:hover .s1,[data-tip]:hover .dot{{opacity:.85}}
.timeline{{width:100%;height:auto}}
.tl-list{{margin:8px 0 0;padding-left:22px;font-size:13px}} .tl-list li{{margin:2px 0}}
.foot{{color:var(--ink2);font-size:12.5px;margin-top:48px}}
@media (max-width:700px){{.lab{{flex-basis:130px}}.legend{{margin-left:0}}}}
</style></head>
<body class="viz-root"><main>
<p class="lede">2026-12-08 時点・e-Gov 法令データ</p>
<h1>日本の現行法令を Lean で形式化し、参照と字句の誤りを洗い出す</h1>
<p class="lede">Lexifina が米国連邦法で行った手法を、日本の現行法令 8,999 件に当てた。条・項・号の木を Lean の値にし、参照の実在と不存在を定理として証明した。機械チェックの候補は Claude の読み手で判定し、誤りとしたものを 2 人目が読み直した。さらに Gemini・GPT・Claude Fable の 3 モデルのパネルで照合した。実装は 2 回直した。1 回目は 4 つのモデルのレビューで指摘された欠陥を、2 回目は 3 つの Claude サブエージェントの監査で見つかった抽出と集計の欠陥を直した。どちらの後にも全体を数え直している。</p>

<div class="hero">
<div class="tile"><div class="tl">法令</div><div class="tv">8,999</div><div class="ts">憲法・法律・政令・府省令・規則（勅令・太政官布告を含む）</div></div>
<div class="tile"><div class="tl">条（本則）</div><div class="tv">242,639</div><div class="ts">項 504,014 ／ 号 464,862</div></div>
<div class="tile"><div class="tl">実在を証明したキー</div><div class="tv">{L['positive_keys']:,}</div><div class="ts">参照元の法令ごとに同じ参照先をまとめたもの。{L['positive_thms']:,} 定理（native_decide）。別の読み方でだけ解決する {L['alt_keys']:,} キーは別の定理</div></div>
<div class="tile"><div class="tl">不存在の定理</div><div class="tv">{len(li['negative']):,}</div><div class="ts">decide +kernel。誤りの候補</div></div>
<div class="tile"><div class="tl">確定した誤り</div><div class="tv">{len(conf)}</div><div class="ts">strong {sum(r['severity'] == 'strong' for r in conf)} ／ slip {sum(r['severity'] == 'slip' for r in conf)}。全体の推定 約 {est_real:,}</div></div>
<div class="tile"><div class="tl">古い規定に残った参照</div><div class="tv">{len(stale)}</div><div class="ts">役目を終えた一回限りの規定が引く古い条番号。誤りとは分けて数えた</div></div>
</div>

<section><h2>参照 {cache['refs_total'] / 10000:.0f} 万件から誤り {len(conf)} 件まで</h2>
<p class="lede">Lean が証明するのは「抽出器が出した参照先が木にあるか」まで。木に無い参照の多くは抽出の誤りで、誤りかどうかは判定で決めた。判定した候補には、不存在の定理から取った参照の候補のほか、字句・法令名・相対参照のチェックの候補も含む。うち {n_left} 件は 2 回目の修正で母集団から外れたので、確定した誤りは母集団に残る {judged - n_left} 件で数えた。</p>
<div class="funnel">{"".join(f'<div class="step"><div class="tl">{esc(a)}</div><div class="tv">{esc(b)}</div></div>' for a, b in funnel)}</div>
<h3>Lean の定理の形</h3>
<pre>{esc(lean_ok)}

{esc(lean_fail)}</pre>
</section>

<section><h2>確定した誤りの内訳</h2>
<p class="lede">Claude の二重読解と他社モデルのパネルがともに誤りと判定したもの（割れたものは裁定で決めた）。Lexifina の分類でいう Reference と Text に当たる。Semantic（数値や要件の矛盾）は扱えていない。古い規定に残った参照 {len(stale)} 件は含めていない。</p>
<div class="legend"><span><span class="key" style="background:var(--s1)"></span>strong（規定が機能しない・要件効果が変わる）</span><span><span class="key" style="background:var(--s2)"></span>slip（字句の誤り、意味は明らか）</span></div>
{stacked_rows(tax_rows, max(a + b for _, a, b, _ in tax_rows))}
<details><summary>表で見る</summary><table><tr><th>分類</th><th>strong</th><th>slip</th></tr>
{"".join(f'<tr><td>{esc(l)}</td><td>{a}</td><td>{b}</td></tr>' for l, a, b, _ in tax_rows)}
</table></details>
</section>

<section><h2>検出手法ごとの精度</h2>
<p class="lede">クラスごとに、判定した候補のうち誤りと確定した割合。点が割合、線が 95% 区間。語の重複と「第」の脱字は精度が高いが、括弧や法令名・番号は低い。参照の不存在は大半が抽出の誤りか、古い規定に残った参照だった。全件を判定したクラスは点だけを描き、線（95% 区間）は標本を取ったクラスの、判定した候補に対する割合の区間。母集団への推定は合計で約 {est_real:,} 件（古い規定に残った参照は別に約 {est_stale:,} 件）。</p>
{ci_rows(prec_rows)}
<details><summary>表で見る（母集団と推定件数）</summary><table><tr><th>クラス</th><th>母集団</th><th>判定</th><th>確定</th><th>推定件数</th></tr>
{"".join(f'<tr><td>{esc(lab)}</td><td>{est[c]["population"]:,}</td><td>{n}</td><td>{k}</td><td>{est[c]["final"]["est"]:,}（{est[c]["final"]["lo"]:,}〜{est[c]["final"]["hi"]:,}）</td></tr>' for (lab, k, n, _, _), c in zip(prec_rows, PREC_ORDER))}
</table></details>
</section>
{cj_html}
<section><h2>いつ壊れたか</h2>
<p class="lede">自法令内・他法令の参照切れ（R-INT・R-EXT）で確定した誤りと古い規定に残った参照、計 {len(origins)} 件の改正履歴を、e-Gov API で二分探索した。{len(broke)} 件は、参照側の文言が先にあり、参照先の改正で後から壊れた。{n_written} 件は書かれた時点ですでに誤っていた。{n_before} 件は履歴の始まり（法令により {min(years)}〜{max(years)} 年）より前から壊れていた。{n_err} 件は API の取得に失敗し、追えなかった。</p>
<div class="card">{timeline(broke)}</div>
</section>

<section><h2>参照切れが集中する法令</h2>
<p class="lede">他法令からの参照が解決できなかった件数（参照先の法令別、上位 12）。機械検出の候補で、判定した他法令の参照切れ {r_ext_n} 件のうち誤りは {r_ext_k} 件、古い規定に残った参照は {r_ext_s} 件だった。大改正や会社編の削除を経た法令に集まる。</p>
{bar_rows(hot_rows, max(r[1] for r in hot_rows))}
<details><summary>表で見る</summary><table><tr><th>参照先の法令</th><th>件数</th></tr>{"".join(f'<tr><td>{esc(l)}</td><td>{v:,}</td></tr>' for l, v, _ in hot_rows)}</table></details>
</section>

<section><h2>リンターの検出率</h2>
<p class="lede">正しい法令に誤りを 1 つ入れ、リンターがその箇所で新しい指摘を出した割合（各 40 回）。人工的な誤りへの再現率で、実際の誤り全体の網羅率ではない。</p>
{bar_rows(mut_rows, 100, fmt=lambda v: f"{v:g}%")}
</section>

<section><h2>確定した誤りの例</h2>
<div class="ex">{"".join(f'<div class="card"><span class="badge">{esc(s)}</span><h4>{esc(t)}</h4><p>{esc(d)}</p></div>' for s, t, d in examples)}</div>
<h3>古い規定に残った参照の例（誤りとは分けて数えた）</h3>
<div class="ex">{"".join(f'<div class="card"><span class="badge">古い規定</span><h4>{esc(t)}</h4><p>{esc(d)}</p></div>' for t, d in stale_examples)}</div>
</section>

<p class="foot">判定はすべて e-Gov の本文に基づき、官報とは照合していない。字句の誤りは e-Gov の転記ミスである可能性を排除できない。判定はすべて LLM によるもので、裁定も Claude の 2 モデルが行った。略称の修正で出た {n_manual} 件を私が読んだ。この報告の「私」は作業を進めた Claude のエージェントを指す。改正法の附則と別表は検査していない。参照先の法令がデータに無い参照は条項の実在を照合しておらず、法令番号の妥当性を {est["LNIF"]["sampled"]} 件だけ標本判定した。判定した候補のうち {n_left} 件は、2 回目の修正で母集団から外れたので、件数と推定から除いた。手法と限界の詳細は REPORT.md。</p>
</main>
<div id="tip" role="tooltip"></div>
<script>
const tip=document.getElementById('tip');
document.querySelectorAll('[data-tip]').forEach(el=>{{
  el.addEventListener('mousemove',e=>{{tip.textContent=el.dataset.tip;tip.style.display='block';
    const x=Math.min(e.clientX+14,innerWidth-380);tip.style.left=x+'px';tip.style.top=(e.clientY+14)+'px';}});
  el.addEventListener('mouseleave',()=>tip.style.display='none');
}});
</script>
</body></html>"""
    (ROOT / "viz" / "index.html").write_text(page)
    print("wrote viz/index.html", len(page), "crossjudge" if cj else "no crossjudge yet")


if __name__ == "__main__":
    main()
