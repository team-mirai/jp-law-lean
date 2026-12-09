"""再現率の測定: 系統の条文の写しに、種類の分かった誤りを埋め込み、検査の各段がいくつ見つけるかを数える。

    python3 py/pilot/recall.py appi [--seed 20261208] [--skip-logic]

埋め込む誤り (どれも本則の、「」の外の文言に 1 か所ずつ。1 回目の読解の依頼 1 つに 1 件):
- inverted   (logic/inverted_wording):  以上↔以下、超える↔未満、含む↔除く、しなければならない↔してはならない
- ref_shift  (reference/wrong_target):  同じ法令の条への参照の条番号を、存在する隣の条に替える (機械の検査では見つからない)
- typo       (wording/typo):            誤字 (提供→提共 など)
- missing    (wording/missing_word):    漢字に挟まれた助詞「を」「に」を落とす
- numeric    (wording/numeric_mismatch): 日数・期間の数を替える (三十日→三百日、十日→百日、三日→十三日)
- outdated   (outdated/abolished_body): 現行の省庁名を廃止された名前に替える (総務省→総務庁 など)

数えるもの:
1. 1 回目の読解 (read.py と同じプロンプト・モデル) が、埋めた箇所に重なる引用で指摘したか
2. 論理の読解 (logic.py と同じプロンプト・2 モデル) が指摘したか
3. 機械チェック (廃止された名称) が拾ったか
4. 見つかったものを二次読解 (verify.py と同じ) にかけ、real_error と判定されたか (端から端までの再現率)
注意: モデルは現行の条文を覚えている可能性が高く、埋めた誤りは本物の誤りより見つけやすい。数字は上振れした上限の目安。
結果は data/pilot/<系統>/recall_results.json。応答は recall/ に保存し、再実行時は使い回す。
"""
import argparse
import copy
import json
import random
import re
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from openrouter import load_key  # noqa: E402
import family as F  # noqa: E402
import read as R  # noqa: E402
import logic as LG  # noqa: E402
from verify import verify_candidate  # noqa: E402
from checks import stale_names  # noqa: E402
from defs import quote_depth, kanji_num  # noqa: E402
import defs as D  # noqa: E402

KJ = "[一二三四五六七八九十百千]"
INVERT = [("以上", "以下"), ("以下", "以上"), ("超える", "未満"), ("含む", "除く"), ("除く", "含む"),
          ("しなければならない", "してはならない"), ("してはならない", "しなければならない")]
TYPO = [("提供", "提共"), ("措置", "措値"), ("公表", "公評"), ("請求", "請究"), ("確認", "確忍"), ("届出", "届手"),
        ("保有", "保右"), ("記録", "記碌"), ("報告", "報造"), ("利用", "利容")]
OUTDATED = [("総務省", "総務庁"), ("厚生労働省", "厚生省"), ("文部科学省", "文部省"), ("経済産業省", "通商産業省"),
            ("国土交通省", "建設省"), ("財務省", "大蔵省"), ("環境省", "環境庁"), ("防衛省", "防衛庁"),
            ("個人情報保護委員会", "特定個人情報保護委員会")]
TYPES = ["inverted", "ref_shift", "typo", "missing", "numeric", "outdated"]
EXPECT = {"inverted": ("logic", "inverted_wording"), "ref_shift": ("reference", "wrong_target"),
          "typo": ("wording", "typo"), "missing": ("wording", "missing_word"),
          "numeric": ("wording", "numeric_mismatch"), "outdated": ("outdated", "abolished_body")}


def sites(kind, u, n, refs_by_u, tree_arts):
    """区分 n の中で、種類 kind の誤りを埋められる箇所の候補 (位置, 元の文字列, 替える文字列)"""
    t = u["text"]
    out = []

    def ok(i):
        return quote_depth(t[:i]) == 0

    if kind == "inverted":
        for a, b in INVERT:
            for m in re.finditer(a, t):
                # 「以下」は「以下「X」という」「以下同じ」の言い換えに使う方を避ける
                if a == "以下" and re.match(r"以下(?:「|この|同じ|単に)", t[m.start():]):
                    continue
                if ok(m.start()):
                    out.append((m.start(), a, b))
    elif kind == "ref_shift":
        for r in refs_by_u.get(n, []):
            m = re.fullmatch(r"第(" + KJ + r"+)条", r["raw"])
            if not m or r["tgt"] != u["law"] or not ok(r["off"]):
                continue
            k = kanji_num(m.group(1))
            for nk in (k + 1, k - 1):
                if str(nk) in tree_arts.get(u["law"], set()) and nk > 0:
                    out.append((r["off"], r["raw"], "第" + to_kanji(nk) + "条"))
                    break
    elif kind == "typo":
        for a, b in TYPO:
            for m in re.finditer(a, t):
                if ok(m.start()):
                    out.append((m.start(), a, b))
    elif kind == "missing":
        for m in re.finditer(r"(?<=[一-龥])([をに])(?=[一-龥])", t):
            if ok(m.start()):
                out.append((m.start(), m.group(1), ""))
    elif kind == "numeric":
        for m in re.finditer(r"(" + KJ + r"+)(日|月|年)(?:以内|を経過|前まで|間)", t):
            s = m.group(1)
            if not ok(m.start()):
                continue
            ns = s.replace("十", "百") if "十" in s else "十" + s
            out.append((m.start(1), s, ns))
    elif kind == "outdated":
        for a, b in OUTDATED:
            for m in re.finditer(a, t):
                # 法令番号の中 (「平成十三年財務省令第十号」) は当時の名前が正しいので避ける
                if ok(m.start()) and not t.startswith(b, m.start()) and not t.startswith("令第", m.end()):
                    out.append((m.start(), a, b))
    return out


def to_kanji(n):
    d = "〇一二三四五六七八九"
    out = ""
    for v, c in ((1000, "千"), (100, "百"), (10, "十")):
        q, n = divmod(n, v)
        if q:
            out += ("" if q == 1 else d[q]) + c
    return out + (d[n] if n else "")


def plan(units, refs_by_u, tree_arts, seed):
    """1 回目の読解の依頼ごとに 1 件、種類を順に回して埋める箇所を決める"""
    rng = random.Random(seed)
    cs = R.chunks(units)
    out = []
    for ci, ns in enumerate(cs):
        main_ns = [n for n in ns if units[n]["scope"] == "main" and units[n]["text"]]
        if not main_ns:
            continue
        order = TYPES[ci % len(TYPES):] + TYPES[:ci % len(TYPES)]
        for kind in order:
            cands = [(n, s) for n in main_ns for s in sites(kind, units[n], n, refs_by_u, tree_arts)]
            if cands:
                n, (off, a, b) = rng.choice(cands)
                out.append({"chunk": ci, "kind": kind, "u": n, "off": off, "orig": a, "new": b,
                            "category": EXPECT[kind][0], "type": EXPECT[kind][1]})
                break
    return out


def apply(units, inj):
    mu = copy.deepcopy(units)
    for x in inj:
        t = mu[x["u"]]["text"]
        assert t.startswith(x["orig"], x["off"]), x
        mu[x["u"]]["text"] = t[:x["off"]] + x["new"] + t[x["off"] + len(x["orig"]):]
        x["ctx"] = mu[x["u"]]["text"][max(0, x["off"] - 25):x["off"] + len(x["new"]) + 25]
    return mu


def hits(x, f):
    """指摘 f が、埋めた箇所 x に重なるか (区分が同じで、引用の範囲が埋めた文字列の範囲に重なる)"""
    if f["u"] != x["u"]:
        return False
    a0, a1 = x["off"] - (1 if not x["new"] else 0), x["off"] + max(len(x["new"]), 1)
    return f["off"] < a1 and a0 < f["off"] + len(f["quote"])


def refs_by_unit_at(units, fam):
    """read.refs_by_unit と同じ表に、参照の文字列の位置と文字列を添えたもの: 区分 → [(法令, 参照先, 位置, 文字列)]"""
    from checks import build_index, unit_of_loc, find_offset
    idx = build_index(units)
    out = {}
    for lid in F.members(fam):
        for r in F.extracted(lid)["refs"]:
            if r["status"] not in ("ok", "ok_ambiguous") or r["kind"] not in ("internal", "external", "suppl_to_main"):
                continue
            n = unit_of_loc(idx, lid, r["loc"], units, r["ctx"])
            tl = r.get("law") if r["kind"] == "external" else lid
            if n is not None and tl:
                out.setdefault(n, []).append((tl, r["target"], find_offset(units[n]["text"], r["raw"], r["ctx"]), r["raw"]))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("family", nargs="?", default="appi")
    ap.add_argument("--seed", type=int, default=20261208)
    ap.add_argument("--read-model", default="openai/gpt-6.1-terra")
    ap.add_argument("--verify-model", default="anthropic/claude-sonnet-5.5")
    ap.add_argument("--skip-logic", action="store_true")
    ap.add_argument("--workers", type=int, default=8)
    a = ap.parse_args()
    d = F.out_dir(a.family)
    units = json.loads((d / "units.json").read_text())
    defs = json.loads((d / "defs.json").read_text())["defs"]
    import gen_lean as G
    refs, _, _ = G.ref_list(a.family, units)
    refs_by_u = {}
    for r in refs:
        if r["u"] is not None and r["off"] is not None:
            refs_by_u.setdefault(r["u"], []).append(r)
    tree_arts = {lid: {"_".join(map(str, x["lo"])) for x in F.extracted(lid)["tree"] if not x["del"]}
                 for lid in F.members(a.family)}
    inj = plan(units, refs_by_u, tree_arts, a.seed)
    mu = apply(units, inj)
    print("埋めた誤り", len(inj), {k: sum(1 for x in inj if x["kind"] == k) for k in TYPES})
    key = load_key()
    out_dir = d / "recall"
    rbu = refs_by_unit_at(units, a.family)
    # 埋めた後の文言に合わせ、参照先の本文を添える表も引き直す (ref_shift で元の条の本文が手がかりとして漏れないように)。
    # 替えるのは埋めた位置の参照と、そこから条を引き継ぐ後ろの参照 (「同条第一項」「第三項」) だけ。
    # 条を自分で書いた次の参照 (「第K条」) で引き継ぎは終わる。同じ区分の、同じ条を指す別の参照はそのまま
    for x in inj:
        if x["kind"] != "ref_shift":
            continue
        ok, nk = kanji_num(x["orig"][1:-1]), kanji_num(x["new"][1:-1])
        lid = units[x["u"]]["law"]
        new, follow = [], False
        for tl, tg, off, raw in sorted(rbu.get(x["u"], []), key=lambda e: (e[2] is None, e[2] or 0)):
            if off == x["off"]:
                follow = True
            elif follow and off is not None and off > x["off"] and re.match(r"第" + KJ + r"+条", raw):
                follow = False
            hit = off is not None and off >= x["off"] and follow and tl == lid and tg.split("/")[0] == str(ok)
            new.append((tl, f"{nk}" + tg[len(str(ok)):] if hit else tg, off, raw))
        rbu[x["u"]] = new
    rbu = {n: [(tl, tg) for tl, tg, _, _ in v] for n, v in rbu.items()}
    # 定義の一覧も、埋めた後の文言から拾い直す (元の文言の定義の本文が手がかりとして漏れないように)
    defs = D.extract(mu, F.members(a.family))[0]
    D.apply_borrowing(defs, mu, F.members(a.family))
    by_law = {}
    for u in mu:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    tocs = {lid: R.toc(units, lid) for lid in {u["law"] for u in units}}
    findings = {}

    # 1. 1 回目の読解 (埋めた依頼だけ)
    cs = R.chunks(units)  # 依頼の切れ目は元の条文で決める (埋めた後の字数の違いでずれないように)
    want = sorted({x["chunk"] for x in inj})
    cache = out_dir / "read" / a.read_model.replace("/", "_")
    cache.mkdir(parents=True, exist_ok=True)

    def run_read(ci):
        ns = cs[ci]
        try:
            return R.ask(key, a.read_model, mu, ns, cache, f"c{ci:03d}", tocs, R.ref_context(mu, ns, rbu, by_law))
        except Exception as e:  # noqa: BLE001
            return {"model": a.read_model, "units": ns, "error": str(e)}
    with ThreadPoolExecutor(a.workers) as ex:
        recs = list(ex.map(run_read, want))
    _, faults, _ = R.collect(mu, recs)
    findings["read"] = faults
    cost = {"read": sum((r.get("usage") or {}).get("cost") or 0 for r in recs)}

    # 2. 論理の読解 (2 モデル、埋めた区分を含む依頼だけ)
    if not a.skip_logic:
        R.CHUNK_CHARS = 8000
        lcs = R.chunks(units)
        R.CHUNK_CHARS = 5000
        inj_units = {x["u"] for x in inj}
        lwant = [i for i, ns in enumerate(lcs) if inj_units & set(ns)]
        findings["logic"] = []
        cost["logic"] = 0
        for model in LG.MODELS:
            lc = out_dir / "logic" / model.replace("/", "_")
            lc.mkdir(parents=True, exist_ok=True)

            def run_logic(i, model=model, lc=lc):
                ns = lcs[i]
                try:
                    return LG.ask(key, model, mu, ns, lc, f"c{i:03d}", tocs, R.ref_context(mu, ns, rbu, by_law),
                                  LG.glossary(defs, mu, ns))
                except Exception as e:  # noqa: BLE001
                    return {"model": model, "units": ns, "error": str(e)}
            with ThreadPoolExecutor(a.workers) as ex:
                lrecs = list(ex.map(run_logic, lwant))
            f, _ = LG.collect(mu, lrecs)
            findings["logic"] += f
            cost["logic"] += sum((r.get("usage") or {}).get("cost") or 0 for r in lrecs)

    # 3. 機械チェック (廃止された名称)
    findings["mech"] = [{"u": c["unit"], "off": c["off"], "quote": c["name"], "category": "outdated",
                         "type": "abolished_body", "explanation": f"廃止された名称「{c['name']}」", "related": "",
                         "model": "mech"} for c in stale_names(mu)]

    # 4. 見つかったものを二次読解にかける
    vcache = out_dir / "verify" / a.verify_model.replace("/", "_")
    vcache.mkdir(parents=True, exist_ok=True)
    jobs = []
    for i, x in enumerate(inj):
        x["found"] = {}
        for stage, fs in findings.items():
            hs = [f for f in fs if hits(x, f)]
            x["found"][stage] = [f.get("model") for f in hs]
            for k, f in enumerate(hs[:1]):
                rel = f.get("related") or (f"{R.label(mu[f['other_u']])}「{f['other_quote']}」" if f.get("other_u") is not None else "")
                c = {"id": f"I{i:03d}_{stage}", "check": "reading", "law": mu[f["u"]]["law"], "unit": f["u"], **f, "related": rel}
                if stage == "mech":
                    c.update(check="stale_name", name=f["quote"], ctx=mu[f["u"]]["text"][max(0, f["off"] - 30):f["off"] + 30])
                jobs.append((i, stage, c))

    def run_verify(job):
        i, stage, c = job
        return i, stage, verify_candidate(key, a.verify_model, c, mu, rbu, by_law, vcache)
    with ThreadPoolExecutor(a.workers) as ex:
        vres = list(ex.map(run_verify, jobs))
    cost["verify"] = sum((r.get("usage") or {}).get("cost") or 0 for _, _, r in vres)
    for i, stage, r in vres:
        v = (r.get("parsed") or {}).get("verdict", "error" if r.get("error") else "unsure")
        inj[i].setdefault("verdict", {})[stage] = v

    # 集計
    def rate(sel, pred):
        xs = [x for x in inj if sel(x)]
        return {"n": len(xs), "hit": sum(1 for x in xs if pred(x)), "rate": round(sum(1 for x in xs if pred(x)) / len(xs), 3) if xs else None}
    stages = list(findings)
    table = {}
    for kind in TYPES + ["all"]:
        sel = (lambda x, k=kind: k == "all" or x["kind"] == k)
        row = {}
        for st in stages:
            row[st] = rate(sel, lambda x, st=st: bool(x["found"].get(st)))
        if "logic" in findings:
            for model in LG.MODELS:
                row["logic:" + model] = rate(sel, lambda x, m=model: m in x["found"].get("logic", []))
        row["any"] = rate(sel, lambda x: any(x["found"].values()))
        row["confirmed"] = rate(sel, lambda x: "real_error" in (x.get("verdict") or {}).values())
        table[kind] = row
    other = {st: sum(1 for f in fs if not any(hits(x, f) for x in inj)) for st, fs in findings.items()}
    out = {"seed": a.seed, "injected": len(inj), "by_type": table, "other_findings_in_same_requests": other,
           "cost_usd": cost, "injections": inj,
           "caveat": "モデルは現行の条文を覚えている可能性が高く、埋めた誤りは本物の誤りより見つけやすい。上限の目安"}
    (d / "recall_results.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    for kind, row in table.items():
        print(f"{kind:10s} " + "  ".join(f"{k}={v['hit']}/{v['n']}" for k, v in row.items()))
    print("埋めていない箇所への指摘", other, "費用", {k: round(v, 2) for k, v in cost.items()})


if __name__ == "__main__":
    main()
