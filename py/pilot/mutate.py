"""カーネルの変異テスト: 証明の下にあるデータを壊し、カーネルが証明を拒否するかを確かめる。

    python3 py/pilot/mutate.py appi [--per-op 12]

参照・誤り・規範の証明から 1 件ずつ取り出し、その証明が使う木と文言だけを持つ小さな Lean ファイルを作る。
壊していないもの (対照) が通り、壊したもの (変異) がすべて拒否されることを確かめる。
変異は壊したあとも Python 側の判定が偽になるものだけを使う (たとえば、番号を変えても隣の区分が同じ番号を含むなら使わない)。
結果は data/pilot/<系統>/mutation_results.json。
"""
import argparse
import copy
import json
import random
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import family as F  # noqa: E402
import gen_lean as G  # noqa: E402
from checks import paren_ok  # noqa: E402

LEAN_DIR = F.ROOT / "lean"


def holds_at(tree, pos, key):
    ai, pi, ii = pos
    art, pn, ik = key
    if ai >= len(tree):
        return False
    a = tree[ai]
    if not G.covers(a["lo"], a["hi"], art) or a["del"]:
        return False
    if pi is None:
        return pn is None and ik is None and ii is None
    if pi >= len(a["p"]):
        return False
    p = a["p"][pi]
    if (pn is None and ik is None) or p["del"] or (pn is not None and not p["lo"] <= pn <= p["hi"]):
        return False
    if ik is None and ii is None:
        return True
    if ik is None or ii is None or ii >= len(p["i"]):
        return False
    it = p["i"][ii]
    return G.covers(it["lo"], it["hi"], ik) and not it["del"]


def ref_ok(r, text, tree):
    return (bool(r["raw"]) and text.startswith(r["raw"], r["off"]) and G.agrees(r["raw"], r["key"])
            and holds_at(tree, r["pos"], r["key"]))


def lean_file(tree, text, stmt_defs, theorem):
    return "\n".join([
        "import JpLaw.Pilot.Kernel", "set_option maxRecDepth 100000", "set_option maxHeartbeats 0",
        "open JpLaw JpLaw.Pilot",
        "def T : Tree := [" + ",\n  ".join(G.art_term(a) for a in tree) + "]",
        f"def X : List Char := {G.cl(text)}",
        "def us : List TextUnit := [⟨\"u\", X⟩]",
        *stmt_defs, theorem, ""])


def ref_case(r, tree, text):
    d = f"def R : Ref := ⟨0, {r['off']}, {G.cl(r['raw'])}, T, {G.pos_term(r['pos'])}, {G.key_term(r['key'])}⟩"
    return lean_file(tree, text, [d], "theorem t : R.check us = true := by decide +kernel")


def ref_mutants(r, tree, text, rng):
    """(演算子名, tree, text, r) の候補を返す。壊したあと Python の判定が偽になるものだけ"""
    ai, pi, ii = r["pos"]
    out = []
    t = copy.deepcopy(tree)
    t[ai]["lo"] = [t[ai]["lo"][0] + 1000] + t[ai]["lo"][1:]
    t[ai]["hi"] = [t[ai]["hi"][0] + 1000] + t[ai]["hi"][1:]
    out.append(("tree:article_number", t, text, r))
    t = copy.deepcopy(tree)
    t[ai]["del"] = True
    out.append(("tree:article_deleted", t, text, r))
    if pi is not None:
        t = copy.deepcopy(tree)
        t[ai]["p"][pi]["del"] = True
        out.append(("tree:paragraph_deleted", t, text, r))
        if r["key"][1] is not None:
            t = copy.deepcopy(tree)
            t[ai]["p"][pi]["lo"] += 50
            t[ai]["p"][pi]["hi"] += 50
            out.append(("tree:paragraph_number", t, text, r))
        t = copy.deepcopy(tree)
        del t[ai]["p"][pi]
        out.append(("tree:paragraph_removed", t, text, r))
    if ii is not None:
        t = copy.deepcopy(tree)
        t[ai]["p"][pi]["i"][ii]["del"] = True
        out.append(("tree:item_deleted", t, text, r))
        t = copy.deepcopy(tree)
        it = t[ai]["p"][pi]["i"][ii]
        it["lo"] = [it["lo"][0] + 50] + it["lo"][1:]
        it["hi"] = [it["hi"][0] + 50] + it["hi"][1:]
        out.append(("tree:item_number", t, text, r))
    i = r["off"] + rng.randrange(len(r["raw"]))
    if text[i] != "〓":
        out.append(("text:char_changed", tree, text[:i] + "〓" + text[i + 1:], r))
    out.append(("text:truncated", tree, text[:r["off"] + len(r["raw"]) - 1], r))
    rr = dict(r, off=r["off"] + 1)
    out.append(("ref:offset_shifted", tree, text, rr))
    rr = dict(r, pos=(ai + 1, pi, ii))
    out.append(("ref:position_shifted", tree, text, rr))
    k = r["key"]
    rr = dict(r, key=([k[0][0] + 1] + k[0][1:], k[1], k[2]))
    out.append(("ref:key_article_changed", tree, text, rr))
    if k[1] is not None:
        rr = dict(r, key=(k[0], k[1] + 1, k[2]))
        out.append(("ref:key_paragraph_changed", tree, text, rr))
    return [m for m in out if not ref_ok(m[3], m[2], m[1])]


def norm_case(n, text):
    d = f"def N : Norm := ⟨0, .{n['kind']}, {G.s_lit(n['subject'])}, {n['off']}, {G.cl(n['quote'])}⟩"
    return lean_file([], text, [d], "theorem t : N.check us = true := by decide +kernel")


def norm_mutants(n, text, rng):
    out = []
    i = n["off"] + rng.randrange(len(n["quote"]))
    if text[i] != "〓":
        out.append(("norm:text_char_changed", dict(n), text[:i] + "〓" + text[i + 1:]))
    q = n["quote"]
    j = rng.randrange(len(q))
    if q[j] != "〓":
        out.append(("norm:quote_char_changed", dict(n, quote=q[:j] + "〓" + q[j + 1:]), text))
    out.append(("norm:offset_shifted", dict(n, off=n["off"] + 1), text))
    out.append(("norm:quote_extended", dict(n, quote=q + "〓"), text))
    return [m for m in out if not m[2].startswith(m[1]["quote"], m[1]["off"])]


def cover_case(us_n, norm_units):
    lst = "[" + ",".join(map(str, norm_units)) + "]"
    return "\n".join(["import JpLaw.Pilot.Kernel", "open JpLaw JpLaw.Pilot",
                      f"theorem t : coversAll {lst} 0 {us_n} = true := by decide +kernel", ""])


def fault_case(f, units):
    ev = f["evidence"]
    text = units[ev["u"]]["text"] if "u" in ev else ""
    tree = G.tree_of(ev["tgt"], ev["which"]) if ev["kind"] == "brokenRef" else []
    term = G.fault_term(f, units).replace(G.tname(ev.get("tgt", ""), ev.get("which", "main")), "T")
    term = term.replace(f".brokenRef {ev.get('u')} ", ".brokenRef 0 ").replace(f".reading .{ev.get('category')} {ev.get('u')} ",
                                                                            f".reading .{ev.get('category')} 0 ")
    return tree, text, term


def fault_file(tree, text, term):
    return lean_file(tree, text, [f"def Fl : Fault := {term}"], "theorem t : Fl.check us = true := by decide +kernel")


def fault_mutants(f, units):
    ev = f["evidence"]
    tree, text, term = fault_case(f, units)
    out = []
    if ev["kind"] == "brokenRef":
        a, p, i = ev["key"]
        t = copy.deepcopy(tree)
        art = next((x for x in t if G.covers(x["lo"], x["hi"], a)), None)
        if art is not None and p is not None and ev["status"] == "missing_paragraph":
            # 無いはずの項を足すと、証拠 (resolve の結果) が成り立たなくなる
            art["p"].append({"lo": p, "hi": p, "del": False, "i": [{"lo": i, "hi": i, "del": False}] if i else []})
            out.append(("fault:missing_target_added", t, text, term))
        k = ev["off"] + 1
        out.append(("fault:text_char_changed", tree, text[:k] + "〓" + text[k + 1:], term))
        out.append(("fault:status_changed", tree, text, term.replace(f".{G.ST[ev['status']]}", ".ok")))
    elif ev["kind"] == "reading":
        k = ev["off"] + 1
        out.append(("fault:text_char_changed", tree, text[:k] + "〓" + text[k + 1:], term))
    return out


def run_lean(src):
    with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False, dir=F.out_dir("tmp")) as fh:
        fh.write(src)
        path = fh.name
    try:
        p = subprocess.run(["lake", "env", "lean", path], cwd=LEAN_DIR, capture_output=True, text=True, timeout=900)
        return p.returncode == 0, (p.stdout + p.stderr)[-400:]
    finally:
        Path(path).unlink()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("family", nargs="?", default="appi")
    ap.add_argument("--per-op", type=int, default=15, help="演算子ごとに作る変異の数の上限")
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--seed", type=int, default=20261208)
    a = ap.parse_args()
    rng = random.Random(a.seed)
    d = F.out_dir(a.family)
    units = json.loads((d / "units.json").read_text())
    faults = json.loads((d / "faults.json").read_text())
    norms = json.loads((d / "reading.json").read_text())["norms"]
    refs, _, _ = G.ref_list(a.family, units)

    jobs = []  # (kind, operator, src, expect_pass)
    per_op = {}

    def add(op, src, expect):
        if not expect:
            if per_op.get(op, 0) >= a.per_op:
                return
            per_op[op] = per_op.get(op, 0) + 1
        jobs.append((op, src, expect))

    for r in rng.sample(refs, min(len(refs), 40)):
        tree, text = G.tree_of(r["tgt"], r["which"]), units[r["u"]]["text"]
        add("control:ref", ref_case(r, tree, text), True)
        for op, t, x, rr in ref_mutants(r, tree, text, rng):
            add(op, ref_case(rr, t, x), False)
    for n in rng.sample(norms, min(len(norms), 30)):
        text = units[n["u"]]["text"]
        add("control:norm", norm_case(n, text), True)
        for op, nn, x in norm_mutants(n, text, rng):
            add(op, norm_case(nn, x), False)
    us = sorted({n["u"] for n in norms})
    add("control:cover", cover_case(len(units), [n["u"] for n in sorted(norms, key=lambda n: n["u"])]), True)
    for k in rng.sample(range(len(units)), 6):
        add("cover:unit_dropped", cover_case(len(units), [n["u"] for n in sorted(norms, key=lambda n: n["u"]) if n["u"] != k]), False)
    add("cover:extra_unit", cover_case(len(units) + 1, [n["u"] for n in sorted(norms, key=lambda n: n["u"])]), False)
    for f in faults:
        tree, text, term = fault_case(f, units)
        add("control:fault", fault_file(tree, text, term), True)
        for op, t, x, tm in fault_mutants(f, units):
            add(op, fault_file(t, x, tm), False)
    # 括弧: 対応の取れた文に、証拠として括弧の誤りを主張しても通らない
    ok_units = [n for n, u in enumerate(units) if u["text"] and paren_ok(u["text"]) and "（" in u["text"]]
    for n in rng.sample(ok_units, min(6, len(ok_units))):
        add("fault:bracket_on_balanced", lean_file([], units[n]["text"], ["def Fl : Fault := .bracket 0"],
                                                   "theorem t : Fl.check us = true := by decide +kernel"), False)
    print("Lean ファイル", len(jobs), "(対照", sum(1 for j in jobs if j[2]), ")")

    with ThreadPoolExecutor(a.workers) as ex:
        res = list(ex.map(lambda j: run_lean(j[1]), jobs))
    table = {}
    bad = []
    for (op, _, expect), (ok, log) in zip(jobs, res):
        t = table.setdefault(op, {"n": 0, "as_expected": 0})
        t["n"] += 1
        if ok == expect:
            t["as_expected"] += 1
        else:
            bad.append({"op": op, "expected_pass": expect, "log": log})
    out = {"cases": len(jobs), "controls": sum(1 for j in jobs if j[2]),
           "mutants": sum(1 for j in jobs if not j[2]), "by_operator": table, "unexpected": bad}
    (d / "mutation_results.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    for op, t in sorted(table.items()):
        print(f"  {op:32s} {t['as_expected']}/{t['n']}")
    print("期待と違ったもの", len(bad))


if __name__ == "__main__":
    main()
