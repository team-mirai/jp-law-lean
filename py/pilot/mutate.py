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
import re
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
from lawrefs import link_ok, key_tuple, SAME_KIND, NAME_PRECEDE, quote_depth  # noqa: E402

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
    from lawrefs import raw_end
    if not raw_end(text, r["off"], len(r["raw"])):
        return False
    return _ref_ok(r, text, tree)


def _ref_ok(r, text, tree):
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
    e = r["off"] + len(r["raw"])
    # 文字列の直後に枝番号を足す (「第八条」が「第八条の二」の途中で切ったものになる)。右端の検査だけで落ちる
    out.append(("text:raw_continues", tree, text[:e] + "の二" + text[e:], r))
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


def alias_text(a):
    return a["num"] + "。以下" + a["mid"] + "「" + a["name"] + "」という"


def alias_ok(a, ts):
    t = ts[a["u"]] if a["u"] < len(ts) else ""
    return (a["off"] >= 1 and t[a["off"] - 1:a["off"]] == "（" and t.startswith(alias_text(a), a["off"])
            and a["num"].endswith("号") and not set(a["num"]) & set("（）「」。、") and bool(a["name"])
            and not set(a["name"]) & set("「」") and not set(a["mid"]) & set("（）「」。") and a["lo"] <= a["u"] < a["hi"]
            and quote_depth(t[:a["off"]]) == 0)


def lawref_ok(c):
    """LawRef.check を写したもの"""
    r, law, ts = c["r"], c["law"], c["texts"]
    t = ts[r["u"]]
    ok = (bool(r["raw"]) and t.startswith(r["raw"], r["off"]) and G.agrees(r["raw"], r["key"])
          and holds_at(c["tree"], r["pos"], r["key"]) and bool(r["name"])
          and link_ok(r, t, c["names"], law["num"], key_tuple(r["key"])))
    if not ok:
        return False
    a = r["alias"]
    if a is None:
        return r["name"] == law["title"]
    return (alias_ok(a, ts) and a["name"] == r["name"] and a["num"] == law["num"]
            and (a["u"] < r["u"] or (a["u"] == r["u"] and a["off"] + len(alias_text(a)) <= r["poff"]))
            and a["lo"] <= r["u"] < a["hi"])


def lawref_base(r, units, aliases, names):
    """生成した LawRef 1 件を、区分 1〜2 個だけの小さな事例にする"""
    a = aliases[r["alias"]] if r["via"] == "alias" else None
    if a is None or a["u"] == r["u"]:
        texts, ru, au = [units[r["u"]]["text"]], 0, 0
    else:
        texts, au, ru = [units[a["u"]]["text"], units[r["u"]]["text"]], 0, 1
    al = None if a is None else {"u": au, "off": a["off"], "num": a["num"], "mid": a["mid"], "name": a["name"],
                                 "lo": 0, "hi": len(texts)}
    e = F.extracted(r["tgt"])
    return {"texts": texts, "tree": G.tree_of(r["tgt"], "main"), "names": names[r["law"]],
            "law": {"num": e["lawnum"], "title": F.titles()[r["tgt"]]},
            "r": {"u": ru, "off": r["off"], "raw": r["raw"], "poff": r["poff"], "name": r["name"], "pos": r["pos"],
                  "key": r["key"], "alias": al, "link": r["link"], "same_word": r["same_word"],
                  "chain": [list(x) for x in r["chain"]]}}


def lawref_case(c):
    r, law, a = c["r"], c["law"], c["r"]["alias"]
    defs = [f"def X{i} : List Char := {G.cl(t)}" for i, t in enumerate(c["texts"])]
    defs.append("def us2 : List TextUnit := [" + ", ".join(f"⟨\"u{i}\", X{i}⟩" for i in range(len(c["texts"]))) + "]")
    defs.append(f"def L : LawTree := ⟨{G.cl(law['num'])}, {G.cl(law['title'])}, T⟩")
    defs.append("def N : List (List Char) := [" + ", ".join(G.cl(x) for x in c["names"]) + "]")
    via = ".title"
    if a is not None:
        defs.append(f"def A : Alias := ⟨{a['u']}, {a['off']}, {G.cl(a['num'])}, {G.cl(a['mid'])}, {G.cl(a['name'])}, "
                    f"{a['lo']}, {a['hi']}⟩")
        via = ".alias A"
    defs.append(f"def R : LawRef := ⟨{r['u']}, {r['off']}, {G.cl(r['raw'])}, {r['poff']}, {G.cl(r['name'])}, L, {via}, "
                f"{G.link_term(r)}, {G.pos_term(r['pos'])}, {G.key_term(r['key'])}⟩")
    return lean_file(c["tree"], "", defs, "theorem t : R.check us2 N = true := by decide +kernel")


def bump_kanji(s):
    """法令番号などの漢数字を 1 字だけ別の漢数字に替える"""
    for i, ch in enumerate(s):
        if ch in "一二三四五六七八九":
            return s[:i] + ("二" if ch != "二" else "三") + s[i + 1:]
    return s + "一"


def insert_text(m, u, at, s):
    """区分 u の位置 at に s を差し込み、後ろの位置 (参照・語・略称・並び) を詰め直す"""
    k = len(s)
    m["texts"][u] = m["texts"][u][:at] + s + m["texts"][u][at:]
    rr = m["r"]
    if rr["u"] == u:
        if rr["off"] >= at:
            rr["off"] += k
        if rr["poff"] >= at:
            rr["poff"] += k
        rr["chain"] = [[o + k if o >= at else o, x] for o, x in rr["chain"]]
    a = rr["alias"]
    if a is not None and a["u"] == u and a["off"] >= at:
        a["off"] += k


def lawref_mutants(c, rng):
    out = []

    def mut(op, f):
        m = copy.deepcopy(c)
        if f(m) is False:
            return
        out.append((op, m))
    r = c["r"]
    for op, t, x, rr in ref_mutants({"raw": r["raw"], "off": r["off"], "pos": r["pos"], "key": r["key"]},
                                    c["tree"], c["texts"][r["u"]], rng):
        def f(m, t=t, x=x, rr=rr):
            m["tree"] = t
            m["texts"][m["r"]["u"]] = x
            m["r"].update(off=rr["off"], pos=rr["pos"], key=rr["key"])
        mut("lawref:" + op, f)
    mut("lawref:name_offset_shifted", lambda m: m["r"].update(poff=m["r"]["poff"] + 1))
    mut("lawref:name_after_ref", lambda m: m["r"].update(poff=m["r"]["off"] + len(m["r"]["raw"])))
    mut("lawref:name_changed", lambda m: m["r"].update(name=m["r"]["name"][:-1] + "〓"))
    mut("lawref:law_title_changed", lambda m: m["law"].update(title=m["law"]["title"] + "〓"))
    mut("lawref:law_number_changed", lambda m: m["law"].update(num=bump_kanji(m["law"]["num"])))

    def name_inside_quotes(m):
        # 法令を示す語だけを「」の中に入れる (「同法」の手前で閉じ、参照は「」の外のまま)。
        # 語の直後に参照が続く形 (adjacent、並びの先頭が語の直後) は、閉じる位置が無いので作らない
        rr = m["r"]
        if rr["link"] != "same":
            return False
        insert_text(m, rr["u"], rr["off"] - len(rr["same_word"]), "」")
        insert_text(m, rr["u"], rr["poff"], "「")
    mut("lawref:name_inside_quotes", name_inside_quotes)

    def ref_inside_quotes(m):
        # 参照の文字列だけを「」の中に入れる (法令を示す語は外のまま)。「同法」はつなぎの語ごと入れる
        rr = m["r"]
        if rr["link"] == "adjacent":
            return False  # 語の直後に「が入り、語の右の切れ目の検査で落ちるので作らない
        insert_text(m, rr["u"], rr["off"] + len(rr["raw"]), "」")
        at = rr["off"] - (len(rr["same_word"]) if rr["link"] == "same" else 0)
        insert_text(m, rr["u"], at, "「")
    mut("lawref:ref_inside_quotes", ref_inside_quotes)

    def other_law_between(m):
        # 並びの終わりと参照の間 (「同法」の手前) に、別の法令名 (「この法律」) を差し込む
        rr = m["r"]
        if rr["link"] == "adjacent":
            return False
        at = rr["off"] - (len(rr["same_word"]) if rr["link"] == "same" else 0)
        insert_text(m, rr["u"], at, "この法律")
    mut("lawref:other_law_between", other_law_between)

    def longer_title_left(m):
        # 語を、系統で使われる長い法令名の末尾にする (「行政機関の保有する個人情報の保護に関する法律」の中の
        # 「個人情報の保護に関する法律」)。語の直前の字は語の切れ目の字なので、左端の検査 (leftEdge) だけで落ちる
        rr = m["r"]
        n = rr["name"]
        ws = [w for w in m["names"] if len(w) > len(n) and w.endswith(n) and w[-len(n) - 1] in NAME_PRECEDE]
        if not ws:
            ws = [w + n for w in ("個人情報の",)]
            m["names"] = sorted(set(m["names"]) | set(ws))
        insert_text(m, rr["u"], rr["poff"], ws[0][:-len(n)])
    mut("lawref:name_part_of_longer_left", longer_title_left)

    def longer_title_right(m):
        # 語の後ろに「施行令」を足し、別の法令名の一部にする
        rr = m["r"]
        if rr["link"] == "adjacent":
            return False
        insert_text(m, rr["u"], rr["poff"] + len(rr["name"]), "施行令")
    mut("lawref:name_part_of_longer_right", longer_title_right)

    def raw_with_other_text(m):
        # 参照の文字列を、参照の字でない次の字まで延ばす
        rr = m["r"]
        t = m["texts"][rr["u"]]
        e = rr["off"] + len(rr["raw"])
        if e >= len(t) or t[e] in "一二三四五六七八九十百千〇第条項号の同":
            return False
        rr["raw"] += t[e]
    mut("lawref:raw_with_other_text", raw_with_other_text)
    if r["raw"].startswith("第"):
        mut("lawref:raw_without_number", lambda m: m["r"].update(raw="第"))

    def raw_continues(m):
        # 文字列の直後に枝番号を足す (途中で切った文字列になる)
        rr = m["r"]
        insert_text(m, rr["u"], rr["off"] + len(rr["raw"]), "の二")
    mut("lawref:raw_continues", raw_continues)
    if (r["raw"][-1] in "項号" and r["link"] in ("adjacent", "same")
            and G.parse_ref(r["raw"][:-1])[0] == G.parse_ref(r["raw"])[0]):
        # 末尾の項・号を落とした文字列 (「第五条第二項」の「第五条第二」)。条は読めるままなので、形の検査だけで落ちる
        mut("lawref:raw_without_level", lambda m: m["r"].update(raw=m["r"]["raw"][:-1]))
    if r["link"] == "same":
        def same_kind(m):
            rr = m["r"]
            w = rr["same_word"]
            new = "同令" if w != "同令" else "同規則"
            t = m["texts"][rr["u"]]
            i = rr["off"] - len(w)
            m["texts"][rr["u"]] = t[:i] + new + t[rr["off"]:]
            d = len(new) - len(w)
            rr["off"] += d
            rr["same_word"] = new
            if SAME_KIND[new] in m["law"]["num"]:
                return False
        mut("lawref:same_word_kind_mismatch", same_kind)
    if r["link"] == "carried":
        mut("lawref:chain_dropped", lambda m: m["r"].update(chain=[]))

        def crosses_paren(m):
            # 並びと参照の間で括弧書が閉じる (「…を除く。）、第三十条」: 括弧書の外の、別の文脈の参照)
            rr = m["r"]
            insert_text(m, rr["u"], rr["off"], "）")
        mut("lawref:carried_crosses_paren", crosses_paren)

        def across_suppl(m):
            # 並びと参照の間に「附則」を挟む
            rr = m["r"]
            insert_text(m, rr["u"], rr["off"], "附則")
        mut("lawref:carried_across_suppl", across_suppl)
        if len(r["chain"]) >= 2:
            def chain_in_quotes(m):
                # 並びの 2 つ目を「」の中に入れる
                rr = m["r"]
                o, x = rr["chain"][1]
                insert_text(m, rr["u"], o + len(x), "」")
                insert_text(m, rr["u"], o, "「")
                rr["chain"][1][0] = o + 1
            mut("lawref:chain_element_in_quotes", chain_in_quotes)
        mut("lawref:chain_head_shifted", lambda m: m["r"]["chain"][0].__setitem__(0, m["r"]["chain"][0][0] + 1))

        def inherited_key_changed(m):
            # 書かれていない条を、別の条にする (木に区分があっても、並びから引き継いだ番号と合わない)
            rr = m["r"]
            k = rr["key"]
            for ai, a in enumerate(m["tree"]):
                if a["lo"] != list(k[0]) and not a["del"]:
                    if k[1] is None and k[2] is None:
                        rr["key"], rr["pos"] = (a["lo"], None, None), (ai, None, None)
                        return
                    for pi, p in enumerate(a["p"]):
                        if p["del"] or (k[1] is not None and not p["lo"] <= k[1] <= p["hi"]):
                            continue
                        if k[2] is None:
                            rr["key"], rr["pos"] = (a["lo"], k[1], None), (ai, pi, None)
                            return
                        for ii, it in enumerate(p["i"]):
                            if G.covers(it["lo"], it["hi"], k[2]) and not it["del"]:
                                rr["key"], rr["pos"] = (a["lo"], k[1], k[2]), (ai, pi, ii)
                                return
            return False
        mut("lawref:inherited_article_changed", inherited_key_changed)
    if r["link"] != "adjacent":
        mut("lawref:carried_as_adjacent", lambda m: m["r"].update(link="adjacent"))
    else:
        def adjacent_with_gap(m):
            # 語と参照の間に「、」を差し込む (語の右の切れ目は満たし、直後の検査だけで落ちる)
            rr = m["r"]
            insert_text(m, rr["u"], rr["poff"] + len(rr["name"]), "、")
        mut("lawref:adjacent_with_gap", adjacent_with_gap)
    if r["alias"] is not None:
        mut("lawref:alias_number_changed", lambda m: m["r"]["alias"].update(num=bump_kanji(m["r"]["alias"]["num"])))
        mut("lawref:alias_name_changed", lambda m: m["r"]["alias"].update(name=m["r"]["alias"]["name"] + "〓"))
        mut("lawref:alias_offset_shifted", lambda m: m["r"]["alias"].update(off=m["r"]["alias"]["off"] + 1))

        def f(m):
            a = m["r"]["alias"]
            i = a["off"] + alias_text(a).index("「") + 1
            t = m["texts"][a["u"]]
            m["texts"][a["u"]] = t[:i] + "〓" + t[i + 1:]
        mut("lawref:alias_text_changed", f)

        def alias_mid_paren(m):
            # 略称の定義の範囲の語に括弧を入れる (別の括弧書の略称を、前の法令番号に結び付ける形)
            a = m["r"]["alias"]
            at = a["off"] + len(a["num"]) + 3
            insert_text(m, a["u"], at, "（")
            a["mid"] = "（" + a["mid"]
        mut("lawref:alias_definition_with_paren", alias_mid_paren)

        def alias_in_quotes(m):
            # 略称の定義を「」の中に入れる (読み替え後の文言などの中の定義は、この法令の略称ではない)
            a = m["r"]["alias"]
            insert_text(m, a["u"], a["off"] + len(alias_text(a)), "」")
            insert_text(m, a["u"], a["off"] - 1, "「")
        mut("lawref:alias_inside_quotes", alias_in_quotes)
        if len(c["texts"]) == 2:
            def g(m):
                m["texts"].reverse()
                m["r"]["u"], m["r"]["alias"]["u"] = 0, 1
            mut("lawref:alias_after_ref", g)

            def g2(m):
                # 略称の定義を、同じ区分の参照より後ろに置く
                a, rr = m["r"]["alias"], m["r"]
                rt, at = m["texts"][1], m["texts"][0]
                m["texts"] = [rt + at]
                a.update(u=0, off=len(rt) + a["off"], lo=0, hi=1)
                rr["u"] = 0
            mut("lawref:alias_later_in_same_unit", g2)
        mut("lawref:via_title_instead_of_alias", lambda m: m["r"].update(alias=None))
        mut("lawref:ref_outside_alias_range", lambda m: m["r"]["alias"].update(hi=m["r"]["u"]))
        mut("lawref:alias_outside_own_range", lambda m: m["r"]["alias"].update(lo=m["r"]["alias"]["u"] + 1))
    return [(op, m) for op, m in out if not lawref_ok(m)]


def defn_case(x, text):
    d = f"def Dn : Defn := {G.defn_term(x)}"
    return lean_file([], text, [d], "theorem t : Dn.check us = true := by decide +kernel")


def defn_mutants(x, text):
    out = [("defn:offset_shifted", dict(x, off=x["off"] + 1), text),
           ("defn:term_char_changed", dict(x, term=x["term"][:-1] + "〓"), text),
           ("defn:term_extended", dict(x, term=x["term"] + "等"), text)]
    i = x["off"] + (1 if x["form"] in ("toha", "ika") else 0)
    out.append(("defn:text_char_changed", x, text[:i] + "〓" + text[i + 1:]))
    other = {"toha": "ika", "ika": "toha", "inline": "limit", "limit": "inline", "other": "limit", "kakugo": "toha", "bare": "toha"}[x["form"]]
    out.append(("defn:form_changed", dict(x, form=other), text))
    if x["form"] in ("inline", "limit"):
        # 「をいう。」「に限る。」などで終わる括弧書を other と言い張る (句点の位置を m にする)
        w = next(w for w in (G.INLINE_TAILS + G.LIMIT_TAILS) if text.startswith(w, x["m"]))
        out.append(("defn:relabelled_as_other", dict(x, form="other", m=x["m"] + len(w) - 1), text))
    if x["form"] == "bare":
        # 「とは、」が無い・用語の前が条・項・号の「の」でも文の始めでもない・用語が語の途中から始まる・括弧書の終わりがずれる
        out.append(("defn:bare_toha_missing", x, text[:x["e"] + 1] + "〓" + text[x["e"] + 2:]))
        out.append(("defn:bare_inside_word", dict(x, off=x["off"] + 1, term=x["term"][1:]), text))
        out.append(("defn:bare_after_plain_word", dict(x, off=x["off"] + 1, e=x["e"] + 1),
                    text[:x["off"]] + "甲" + text[x["off"]:]))
        if x["e"] > x["off"] + len(x["term"]):
            out.append(("defn:bare_paren_end_shifted", dict(x, e=x["e"] - 1), text))
    e = x["off"] + len(x["term"]) + 2
    if x["form"] == "toha":
        out.append(("defn:toha_missing", x, text[:e] + "〓" + text[e + 1:]))
    if x["form"] == "ika" and x["off"] > 0:
        out.append(("defn:ika_lead_missing", x, text[:x["off"] - 1] + "〓" + text[x["off"]:]))
        out.append(("defn:ika_toiu_missing", x, text[:e] + "〓" + text[e + 1:]))
    if x["form"] in ("inline", "limit", "other"):
        # 「その他の記述等」の「他の記述等」、読点を含む語、平仮名で始まる語
        t2 = text[:x["off"]] + "その他の" + text[x["off"]:]
        sh = len("その他の")
        y = dict(x, off=x["off"] + 2, term="他の" + x["term"], e=x["e"] + sh, m=x["m"] + sh)
        out.append(("defn:term_starts_inside_sonota", y, t2))
        t3 = text[:x["off"]] + "甲、" + text[x["off"]:]
        out.append(("defn:term_with_comma", dict(x, term="甲、" + x["term"], e=x["e"] + 2, m=x["m"] + 2), t3))
        t4 = text[:x["off"]] + "　あ" + text[x["off"]:]
        out.append(("defn:term_starts_with_kana", dict(x, off=x["off"] + 1, term="あ" + x["term"], e=x["e"] + 2,
                                                       m=x["m"] + 2), t4))
        if len(x["term"]) >= 2:
            out.append(("defn:term_suffix_only", dict(x, term=x["term"][1:], off=x["off"] + 1), text))
        out.append(("defn:paren_end_shifted", dict(x, e=x["e"] - 1), text))
        out.append(("defn:tail_shifted", dict(x, m=x["m"] + 1), text))
        if x["form"] != "other":
            # 括弧書の終わりの句に、括弧の外の句点を足す (範囲の語でない文が続く形)
            w = next(w for w in (G.INLINE_TAILS + G.LIMIT_TAILS) if text.startswith(w, x["m"]))
            k = x["m"] + len(w)
            out.append(("defn:tail_with_period", dict(x, e=x["e"] + 2), text[:k] + "甲。" + text[k:]))
        k = x["e"] - 1
        out.append(("defn:tail_scope_changed", x, text[:k] + "〓" + text[k + 1:]))
    return [(op, y, t) for op, y, t in out if not G.defn_ok(y, [{"text": t}] * (y["u"] + 1))]


def cycle_base(c, dd, units, terms, names):
    """定義の循環 1 件を、使う区分 (と「次条」の確かめに要る間の区分) だけの小さな事例にする。区分の id はそのまま"""
    ds = [dict(dd[k]) for k in c["defs"]]
    es = copy.deepcopy(c["edges"])
    need, keep_text = set(), set()
    for x in ds:
        need.add(x["u"])
        keep_text.add(x["u"])
        if x["form"] == "kakugo":
            need.add(x["e"])
            keep_text.add(x["e"])
    for e, a in zip(es, ds):
        if e["kind"] != "use":
            need.add(e["v"])
            keep_text.add(e["v"])
        if e["kind"] == "ref" and e["raw"][:2] in ("次条", "前条"):
            need |= set(range(min(a["u"], e["v"]), max(a["u"], e["v"]) + 1))
    order = sorted(need)
    m = {n: i for i, n in enumerate(order)}
    us = [{"id": units[n]["id"], "law": units[n]["law"], "text": units[n]["text"] if n in keep_text else ""} for n in order]
    for x in ds:
        x["u"] = m[x["u"]]
        if x["form"] == "kakugo":
            x["e"] = m[x["e"]]
    for e in es:
        if e["kind"] != "use":
            e["v"] = m[e["v"]]
        if e["kind"] == "lawref":
            e["r"]["u"] = m[e["r"]["u"]]
    return {"units": us, "defs": ds, "edges": es, "terms": list(terms), "names": names}


def cycle_ok_case(cs):
    import cycles as CY
    return CY.cycle_ok(cs["units"], cs["terms"], cs["names"], cs["defs"], {"defs": list(range(len(cs["defs"]))), "edges": cs["edges"]},
                       G.defn_ok)


def cycle_case(cs):
    defs = [f"def X{i} : List Char := {G.cl(u['text'])}" for i, u in enumerate(cs["units"])]
    defs.append("def us2 : List TextUnit := [" + ", ".join(f"⟨{G.s_lit(u['id'])}, X{i}⟩" for i, u in enumerate(cs["units"])) + "]")
    defs.append("def DT : List (List Char) := [" + ", ".join(G.cl(x) for x in cs["terms"]) + "]")
    for lid in sorted({e["r"]["tgt"] for e in cs["edges"] if e["kind"] == "lawref"}):
        defs.append(f"def {G.tname(lid, 'main')} : Tree := [" + ",\n  ".join(G.art_term(a) for a in G.tree_of(lid, "main")) + "]")
        defs.append(f"def CL_{lid} : LawTree := ⟨{G.cl(F.extracted(lid)['lawnum'])}, {G.cl(F.titles()[lid])}, {G.tname(lid, 'main')}⟩")
    defs.append("def NM : List (List Char) := [" + ", ".join(G.cl(x) for x in cs["names"]) + "]")
    defs.append(f"def C : Cycle := {G.cycle_term(cs['defs'], cs['edges'])}")
    return lean_file([], "", defs, "theorem t : C.check us2 DT NM = true := by decide +kernel")


def cycle_insert(cs, u, at, s):
    """区分 u の位置 at に s を差し込み、その区分の後ろの位置をずらす"""
    cs = copy.deepcopy(cs)
    t = cs["units"][u]["text"]
    cs["units"][u]["text"] = t[:at] + s + t[at:]
    k = len(s)
    for x in cs["defs"]:
        if x["u"] == u:
            for f in ("off", "e", "m"):
                if f in x and x[f] >= at and not (f == "e" and x["form"] == "kakugo"):
                    x[f] += k
    for e, a in zip(cs["edges"], cs["defs"]):
        if e["kind"] in ("use", "ref") and a["u"] == u and e["p"] >= at:
            e["p"] += k
        if e["kind"] != "use" and e["v"] == u and e["q"] >= at:
            e["q"] += k
        if e["kind"] == "lawref" and e["r"]["u"] == u:
            for f in ("off", "poff"):
                if e["r"][f] >= at:
                    e["r"][f] += k
    return cs


def set_field(m, v, i, val):
    """区分 v の id の欄 i を val にする"""
    f = m["units"][v]["id"].split("|")
    while len(f) <= i:
        f.append("")
    f[i] = val
    m["units"][v]["id"] = "|".join(f)


def cycle_mutants(cs):
    out = []
    n = len(cs["defs"])
    ds, es = cs["defs"], cs["edges"]

    def mut(op, f):
        m = copy.deepcopy(cs)
        r = f(m)
        out.append((op, r if r is not None else m))
    for i, (e, a) in enumerate(zip(es, ds)):
        b = ds[(i + 1) % n]
        if e["kind"] == "use":
            p = e["p"]
            mut("cycle:use_offset_shifted", lambda m, i=i: m["edges"][i].update(p=m["edges"][i]["p"] + 1))
            out.append(("cycle:period_before_use", cycle_insert(cs, a["u"], p, "。")))
            q = cycle_insert(cycle_insert(cs, a["u"], p + len(b["term"]), "」"), a["u"], p, "「")
            out.append(("cycle:use_inside_quotes", q))
            out.append(("cycle:use_inside_longer_word", cycle_insert(cs, a["u"], p, "甲")))
            out.append(("cycle:paren_closes_before_use", cycle_insert(cs, a["u"], p, "）")))
            out.append(("cycle:next_definition_before_use", cycle_insert(cs, a["u"], p, "「甲」とは、")))
            out.append(("cycle:use_after_other_law_ref", cycle_insert(cs, a["u"], p, "甲法第二条第一項に規定する")))
            out.append(("cycle:use_is_next_definition", cycle_insert(cs, a["u"], p + len(b["term"]), "とは、")))
            out.append(("cycle:use_after_definition_verb", cycle_insert(cs, a["u"], p, "丁をいい、")))
            out.append(("cycle:use_after_verb_toshi", cycle_insert(cs, a["u"], p, "丁とし、")))
            out.append(("cycle:use_in_other_term_inclusion", cycle_insert(cs, a["u"], p, "丙には、")))
            out.append(("cycle:use_in_container_ni", cycle_insert(cs, a["u"], p, "丙に")))
            out.append(("cycle:use_after_verb_soushou", cycle_insert(cs, a["u"], p, "丁を総称し、")))
            out.append(("cycle:use_in_container_ni_list", cycle_insert(cs, a["u"], p, "丙に戊及び")))
            out.append(("cycle:use_after_bare_mo", cycle_insert(cs, a["u"], p, "丙も")))
            out.append(("cycle:use_in_container_ni_noun", cycle_insert(cs, a["u"], p, "丙に払込み及び")))
            out.append(("cycle:use_in_container_ni_counter", cycle_insert(cs, a["u"], p, "丙に一つ以上の")))
            out.append(("cycle:use_in_container_he", cycle_insert(cs, a["u"], p, "丙へ")))
            out.append(("cycle:use_old_version", cycle_insert(cs, a["u"], p, "改正前の")))
            out.append(("cycle:use_in_coordinate_clause", cycle_insert(cs, a["u"], p + len(b["term"]), "を丙とし、戊")))
            out.append(("cycle:use_in_coordinate_clause_paren", cycle_insert(cs, a["u"], p + len(b["term"]), "を丙とし（己に限る。）、戊")))
            out.append(("cycle:use_in_treaty_title", cycle_insert(cs, a["u"], p + len(b["term"]), "の地位に関する協定")))
            out.append(("cycle:use_after_old_article", cycle_insert(cs, a["u"], p, "改正前の第一条に規定する")))
            out.append(("cycle:use_after_ordinance", cycle_insert(cs, a["u"], p, "都道府県の条例に規定する")))
            out.append(("cycle:use_followed_by_paren", cycle_insert(cs, a["u"], p + len(b["term"]), "（甲法に規定するものをいう。）")))
            tt = cs["units"][a["u"]]["text"]
            mut("cycle:use_inside_law_name", lambda m, w=tt[max(p - 1, 0):p + len(b["term"]) + 2]: m.__setitem__("names", list(m["names"]) + [w]))
            pn = cycle_insert(cycle_insert(cs, a["u"], p + len(b["term"]), "を含むものとする。）とは、己をいい、"), a["u"], p, "丁（")
            out.append(("cycle:use_in_paren_of_next_definition", pn))
            out.append(("cycle:use_after_same_law", cycle_insert(cs, a["u"], p, "同法に規定する")))
            out.append(("cycle:use_in_shared_head", cycle_insert(cs, a["u"], p + len(b["term"]), "、甲とは、")))
            out.append(("cycle:use_in_reverse_definition", cycle_insert(cs, a["u"], p + len(b["term"]), "を含むものを「甲」という。")))
            out.append(("cycle:use_is_next_definition_paren",
                        cycle_insert(cs, a["u"], p + len(b["term"]), "（甲を含む。）とは、")))
            t = cs["units"][a["u"]]["text"]
            longer = b["term"] + t[p + len(b["term"]):p + len(b["term"]) + 2]
            mut("cycle:longer_term_listed", lambda m, longer=longer: m["terms"].append(longer))
        else:
            v = e["v"]
            if e["q"] == 0 and cs["units"][v]["text"] and not cs["units"][v]["text"].startswith(b["term"]):
                pass
            mut("cycle:ref_target_moved", lambda m, i=i: m["edges"][i].update(v=(m["edges"][i]["v"] + 1) % len(m["units"])))
            if v != b["u"]:
                mut("cycle:target_item_extended", lambda m, v=v: m["units"][v].update(text=m["units"][v]["text"] + "の区域"))
            if e["kind"] == "ref":
                out.append(("cycle:ref_after_other_law", cycle_insert(cs, a["u"], e["p"], "甲法第一条及び")))
                out.append(("cycle:ref_tail_right_column", cycle_insert(cs, a["u"], e["p"] + len(e["raw"]), "に定める者及び")))
                out.append(("cycle:ref_tail_scope_phrase", cycle_insert(cs, a["u"], e["p"] + len(e["raw"]), "において")))
                out.append(("cycle:ref_after_treaty", cycle_insert(cs, a["u"], e["p"], "甲条約第一条及び")))
                out.append(("cycle:ref_after_law_number", cycle_insert(cs, a["u"], e["p"], "（平成元年法律第一号）")))
                out.append(("cycle:ref_old_version", cycle_insert(cs, a["u"], e["p"], "改正前の")))
            if e["kind"] == "ref" and e["raw"].startswith("次条"):
                def to_prev(m, i=i, a=a):
                    u = a["u"]
                    t = m["units"][u]["text"]
                    p = m["edges"][i]["p"]
                    m["units"][u]["text"] = t[:p] + "前" + t[p + 1:]
                    m["edges"][i]["raw"] = "前" + m["edges"][i]["raw"][1:]
                mut("cycle:ref_next_to_prev", to_prev)
            if e["kind"] == "lawref":
                mut("cycle:lawref_law_id_changed", lambda m, i=i: m["edges"][i].update(lid=m["edges"][i]["r"]["tgt"][:-1] + "X"))
                end = e["r"]["off"] + len(e["r"]["raw"])
                def tail_broken(m, i=i, a=a, end=end):
                    t = m["units"][a["u"]]["text"]
                    m["units"][a["u"]]["text"] = t[:end + 1] + "〓" + t[end + 2:]
                mut("cycle:defined_by_ref_tail_broken", tail_broken)
                out.append(("cycle:lawref_old_version", cycle_insert(cs, a["u"], e["r"]["poff"], "改正前の")))
                if v == b["u"]:
                    out.append(("cycle:ref_tail_term_inside_longer_word",
                                cycle_insert(cs, a["u"], end + 5 + len(b["term"]), "甲")))
            if e["kind"] == "ref" and e["raw"][:2] in ("次条", "前条"):
                def skip_article(m, v=v):
                    art = m["units"][v]["id"].split("|")[2]
                    nxt = str(int(art.split("_")[0]) + 1) if art.split("_")[0].isdigit() else art
                    for k in range(len(m["units"])):
                        if m["units"][k]["id"].split("|")[2] == art:
                            set_field(m, k, 2, nxt)
                mut("cycle:ref_next_article_omitted", skip_article)

                def to_suppl(m):
                    for k in range(len(m["units"])):
                        set_field(m, k, 1, "suppl:甲")
                mut("cycle:ref_next_from_suppl", to_suppl)
            if v != b["u"]:
                mut("cycle:ref_target_other_paragraph", lambda m, v=v: set_field(m, v, 3, "2"))
                mut("cycle:ref_target_subitem", lambda m, v=v: set_field(m, v, 5, "1"))
                mut("cycle:ref_target_lead_paragraph", lambda m, v=v: set_field(m, v, 4, ""))
                bt = b["term"]
                mut("cycle:ref_target_item_paren", lambda m, v=v, bt=bt: m["units"][v].update(
                    text=bt + "（甲法に規定する" + bt + "をいう。）" + m["units"][v]["text"][len(bt):]))
                mut("cycle:ref_target_item_column", lambda m, v=v, bt=bt: m["units"][v].update(
                    text=bt + "　甲法第二条第一項に規定する" + bt + m["units"][v]["text"][len(bt):]))
            mut("cycle:edge_relabelled_use", lambda m, i=i: m["edges"].__setitem__(i, {"kind": "use", "p": m["edges"][i].get("p", 0)}))
    for k, x in enumerate(ds):
        if x["form"] == "toha":
            sb = cycle_insert(cs, x["u"], x["off"] + len(x["term"]) + 4, "それぞれ")
            out.append(("cycle:toha_shared_body", cycle_insert(sb, x["u"], x["off"], "「甲」又は")))
            out.append(("cycle:toha_respective_head", cycle_insert(cs, x["u"], x["off"], "「甲」又は")))
            out.append(("cycle:body_niatsuteha", cycle_insert(cs, x["u"], x["off"] + len(x["term"]) + 4, "（甲にあつては、丁）")))
            out.append(("cycle:body_nitsuiteha", cycle_insert(cs, x["u"], x["off"] + len(x["term"]) + 4, "（甲については、丁）")))
        if x["form"] == "bare":
            def toha_gone(m, k=k):
                y = m["defs"][k]
                t = m["units"][y["u"]]["text"]
                m["units"][y["u"]]["text"] = t[:y["e"] + 1] + "〓" + t[y["e"] + 2:]
            mut("cycle:bare_toha_missing", toha_gone)
            if x["off"] >= 2:
                def prefix_broken(m, k=k):
                    y = m["defs"][k]
                    t = m["units"][y["u"]]["text"]
                    m["units"][y["u"]]["text"] = t[:y["off"] - 2] + "〓" + t[y["off"] - 1:]
                mut("cycle:bare_prefix_not_ref", prefix_broken)
    mut("cycle:edges_rotated", lambda m: m.update(edges=m["edges"][1:] + m["edges"][:1]))
    mut("cycle:single_def", lambda m: m.update(defs=m["defs"][:1], edges=m["edges"][:1]))
    mut("cycle:repeated_def", lambda m: m.update(defs=[m["defs"][0]] * n))

    return [(op, m) for op, m in out if not cycle_ok_case(m)]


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


MULTI = ("reading2", "substMissing")


def multi_case(f, units):
    """複数の区分を使う証拠 (reading2・substMissing) を、使う区分だけを持つ小さな事例にする"""
    ev = dict(f["evidence"])
    need = [ev["u"]] + ([ev["u2"]] if ev["kind"] == "reading2" else list(ev["targets"]))
    order = list(dict.fromkeys(need))
    remap = {n: i for i, n in enumerate(order)}
    ev["u"] = remap[ev["u"]]
    if ev["kind"] == "reading2":
        ev["u2"] = remap[ev["u2"]]
    else:
        ev["targets"] = [remap[t] for t in ev["targets"]]
    return [units[n]["text"] for n in order], ev


def multi_file(texts, ev):
    term = G.fault_term({"evidence": ev, "law": ""}, None)
    defs = [f"def X{i} : List Char := {G.cl(t)}" for i, t in enumerate(texts)]
    defs.append("def us2 : List TextUnit := [" + ", ".join(f"⟨\"u{i}\", X{i}⟩" for i in range(len(texts))) + "]")
    defs.append(f"def Fl : Fault := {term}")
    return lean_file([], "", defs, "theorem t : Fl.check us2 = true := by decide +kernel")


def multi_mutants(texts, ev):
    out = []
    if ev["kind"] == "reading2":
        k = ev["off2"] + 1
        t = list(texts)
        t[ev["u2"]] = t[ev["u2"]][:k] + "〓" + t[ev["u2"]][k + 1:]
        out.append(("fault:second_quote_changed", t, ev))
        out.append(("fault:second_offset_shifted", texts, dict(ev, off2=ev["off2"] + 1)))
        # 2 か所を同じ引用にする (一つの箇所を二つの箇所と言い張る証拠)
        out.append(("fault:second_same_as_first", texts, dict(ev, u2=ev["u"], off2=ev["off"], quote2=ev["quote"])))
    else:
        t = list(texts)
        tg = ev["targets"][0]
        t[tg] = t[tg] + ev["x"]
        out.append(("fault:phrase_present_in_target", t, ev))
        out.append(("fault:targets_empty", texts, dict(ev, targets=[])))
        k = ev["off"] + 1
        t = list(texts)
        t[ev["u"]] = t[ev["u"]][:k] + "〓" + t[ev["u"]][k + 1:]
        out.append(("fault:text_char_changed", t, ev))
        k = ev["off"] + len(ev["x"]) + 2
        t = list(texts)
        t[ev["u"]] = t[ev["u"]][:k] + "〓" + t[ev["u"]][k + 1:]
        out.append(("fault:toarunoha_missing", t, ev))
        # X を次の「…」とあるのは まで延ばし、「」をまたがせる (「A」とあるのは「B」と、「C」とあるのは の A」…「C)
        tx = texts[ev["u"]]
        a0 = ev["off"] + 1 + len(ev["x"])
        nxt = tx.find("」とあるのは", a0 + 1)
        if nxt > 0:
            out.append(("fault:subst_phrase_crosses_quotes", texts, dict(ev, x=tx[ev["off"] + 1:nxt])))
        # 読み替え規定が別の「」の中にある (読み替え後の文言の中の「X」とあるのは)
        t = list(texts)
        t[ev["u"]] = t[ev["u"]][:ev["off"]] + "「" + t[ev["u"]][ev["off"]:] + "」"
        out.append(("fault:subst_inside_quotes", t, dict(ev, off=ev["off"] + 1)))
    return [(op, t, e) for op, t, e in out
            if not G.check_fault_py({"evidence": e}, [{"text": x} for x in t])]


# 変異 1 件の lean 1 本あたりのメモリ上限 (MB)
LEAN_MEM_MB = 3072


def run_lean(src):
    with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False, dir=F.out_dir("tmp")) as fh:
        fh.write(src)
        path = fh.name
    try:
        p = subprocess.run(["lake", "env", "lean", "-M", str(LEAN_MEM_MB), path], cwd=LEAN_DIR, capture_output=True, text=True,
                           timeout=900)
        log = p.stdout + p.stderr
        if p.returncode == 0:
            return "pass", log[-400:]
        # カーネルの拒否 (decide が偽に評価した、またはカーネルが Eq.refl true の証明を受け付けなかった) と、
        # それ以外の誤り (構文・型) を分ける
        errs = [ln for ln in log.splitlines() if re.search(r":\d+:\d+: error", ln)]
        rejected = bool(errs) and all("decide" in ln or "(kernel) application type mismatch" in ln for ln in errs)
        return ("rejected" if rejected else "error"), log[-600:]
    finally:
        Path(path).unlink()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("family", nargs="?", default="appi")
    ap.add_argument("--per-op", type=int, default=15, help="演算子ごとに作る変異の数の上限")
    ap.add_argument("--workers", type=int, default=2, help="同時に動かす lean の数 (1 本あたり最大 LEAN_MEM_MB)")
    ap.add_argument("--seed", type=int, default=20261208)
    ap.add_argument("--only", default="", help="この接頭辞の演算子 (対照を含む) だけを走らせる (例: cycle)")
    a = ap.parse_args()
    rng = random.Random(a.seed)
    d = F.out_dir(a.family)
    units = json.loads((d / "units.json").read_text())
    faults = json.loads((d / "faults.json").read_text()) if (d / "faults.json").exists() else []
    norms = json.loads((d / "reading.json").read_text())["norms"] if (d / "reading.json").exists() else []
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
    lawrefs, _, _, used, names = G.lawref_list(a.family, units)
    aliases = dict(used)
    for r in rng.sample(lawrefs, min(len(lawrefs), 32)):
        c = lawref_base(r, units, aliases, names)
        assert lawref_ok(c), r
        add("control:lawref", lawref_case(c), True)
        for op, m in lawref_mutants(c, rng):
            add(op, lawref_case(m), False)
    dp = d / "defs.json"
    if dp.exists():
        dd = [x for x in json.loads(dp.read_text())["defs"] if G.defn_ok(x, units) and x["form"] != "kakugo"]
        by_form = {}
        for x in dd:
            by_form.setdefault(x["form"], []).append(x)
        sample = [x for v in by_form.values() for x in rng.sample(v, min(len(v), 8))]
        for x in sample:
            text = units[x["u"]]["text"]
            y = dict(x, u=0)
            add("control:defn", defn_case(y, text), True)
            for op, yy, t in defn_mutants(y, text):
                add(op, defn_case(yy, t), False)
        # 定義の循環 (すべて)
        dj = json.loads(dp.read_text())
        dall = dj["defs"]
        cterms = sorted({x["term"] for x in dall})
        for c in dj.get("cycles", []):
            cs = cycle_base(c, dall, units, cterms, G.cycle_names(d))
            if not cycle_ok_case(cs):
                print("循環の事例が Python で通らない", c["terms"])
                continue
            add("control:cycle", cycle_case(cs), True)
            for op, m in cycle_mutants(cs):
                add(op, cycle_case(m), False)
    for n in rng.sample(norms, min(len(norms), 30)):
        text = units[n["u"]]["text"]
        add("control:norm", norm_case(n, text), True)
        for op, nn, x in norm_mutants(n, text, rng):
            add(op, norm_case(nn, x), False)
    us = sorted({n["u"] for n in norms})
    if norms:
        add("control:cover", cover_case(len(units), [n["u"] for n in sorted(norms, key=lambda n: n["u"])]), True)
        for k in rng.sample(range(len(units)), 6):
            add("cover:unit_dropped", cover_case(len(units), [n["u"] for n in sorted(norms, key=lambda n: n["u"]) if n["u"] != k]), False)
        add("cover:extra_unit", cover_case(len(units) + 1, [n["u"] for n in sorted(norms, key=lambda n: n["u"])]), False)
    for f in faults:
        if f["evidence"]["kind"] in MULTI:
            texts, ev = multi_case(f, units)
            add("control:fault", multi_file(texts, ev), True)
            for op, t, e in multi_mutants(texts, ev):
                add(op, multi_file(t, e), False)
            continue
        tree, text, term = fault_case(f, units)
        add("control:fault", fault_file(tree, text, term), True)
        for op, t, x, tm in fault_mutants(f, units):
            add(op, fault_file(t, x, tm), False)
    # 括弧: 対応の取れた文に、証拠として括弧の誤りを主張しても通らない
    ok_units = [n for n, u in enumerate(units) if u["text"] and paren_ok(u["text"]) and "（" in u["text"]]
    for n in rng.sample(ok_units, min(6, len(ok_units))):
        add("fault:bracket_on_balanced", lean_file([], units[n]["text"], ["def Fl : Fault := .bracket 0"],
                                                   "theorem t : Fl.check us = true := by decide +kernel"), False)
    if a.only:
        jobs = [j for j in jobs if j[0].split(":")[-1 if j[0].startswith("control:") else 0].startswith(a.only)]
    print("Lean ファイル", len(jobs), "(対照", sum(1 for j in jobs if j[2]), ")")

    with ThreadPoolExecutor(a.workers) as ex:
        res = list(ex.map(lambda j: run_lean(j[1]), jobs))
    table = {}
    bad = []
    for (op, _, expect), (st, log) in zip(jobs, res):
        t = table.setdefault(op, {"n": 0, "as_expected": 0})
        t["n"] += 1
        if (st == "pass") if expect else (st == "rejected"):
            t["as_expected"] += 1
        else:
            bad.append({"op": op, "expected_pass": expect, "status": st, "log": log})
    out = {"cases": len(jobs), "controls": sum(1 for j in jobs if j[2]),
           "mutants": sum(1 for j in jobs if not j[2]), "by_operator": table, "unexpected": bad}
    (d / ("mutation_results.json" if not a.only else f"mutation_results_{a.only}.json")).write_text(
        json.dumps(out, ensure_ascii=False, indent=1))
    for op, t in sorted(table.items()):
        print(f"  {op:32s} {t['as_expected']}/{t['n']}")
    print("期待と違ったもの", len(bad))


if __name__ == "__main__":
    main()
