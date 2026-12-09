"""期間 4 段 A: 全法令の「参照先が実在する」証明を、カーネル検査 (`decide +kernel`) の定理にする。

入力
  - data/lean4/groups.json: 実在を確かめる参照の束 (`export_groups.py` が Check モジュールから書き出したもの)
  - lean/JpLaw/Data/D*.lean: 法令の木 (`py/gen_lean.py` の生成物)
出力
  - lean/JpLaw/Full/R<nnn>.lean: 定理。木は既存の `JpLaw.Data.D<nnn>` を import する
  - lean/JpLaw/Full.lean: 全 R モジュールを import する
  - data/lean4/index.json: 定理・モジュール・件数の索引と、定理に入れなかった参照 (理由つき)

方式はパイロット (`py/pilot/gen_lean.py`) と同じ。参照ごとに、参照先の区分の位置 (条・項・号のリスト上の添字) を
Python で求め、Lean では `Ref.checkTarget` (= `holdsAt`) でその位置の 1 件だけを照合する。
木の全体を探索しないので、カーネルの評価で回る。`holdsAt_sound` が、照合に通れば番号どおりの区分が
削除されずに木の中にあること (`Present`) を保証する。

生成は決定的 (同じ入力から同じ定理名・同じ分割)。
"""
import argparse
import hashlib
import json
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "py" / "pilot"))
from gen_lean import find_pos  # noqa: E402  パイロットの holdsAt の写し

LEAN = ROOT / "lean" / "JpLaw"
DATA = LEAN / "Data"
OUT = LEAN / "Full"
GROUPS = ROOT / "data" / "lean4" / "groups.json"
INDEX = ROOT / "data" / "lean4" / "index.json"

REFS_PER_THM = 100
REFS_PER_MODULE = 12000

DEF_RE = re.compile(r"^def ([TS]_\w+?)(?:_(\d+))? : Tree := (.*)$")


def to_tree(src):
    j = json.loads(src.replace("⟨", "[").replace("⟩", "]"))
    return [{"lo": a[0], "hi": a[1], "del": a[2],
             "p": [{"lo": p[0], "hi": p[1], "del": p[2],
                    "i": [{"lo": i[0], "hi": i[1], "del": i[2]} for i in p[3]]} for p in a[3]]} for a in j]


def load_trees():
    """名前 → (モジュール, 木)"""
    out = {}
    for f in sorted(DATA.glob("D*.lean")):
        mod = f.stem
        chunks = {}
        name = None
        buf = []

        def flush():
            if name is not None:
                chunks[name] = "".join(buf)

        for line in f.read_text().splitlines():
            m = DEF_RE.match(line)
            if m:
                flush()
                n, chunk, body = m.groups()
                if chunk is None:
                    name = None
                    buf = []
                    out[n] = (mod, [a for c in body.split("++") for a in to_tree(chunks.pop(c.strip()))])
                else:
                    name, buf = f"{n}_{chunk}", [body]
            elif name is not None and line.startswith("  ⟨"):
                buf.append(line)
            else:
                flush()
                name, buf = None, []
        flush()
        if chunks:
            sys.exit(f"{f.name}: unassembled chunks {list(chunks)[:3]}")
    return out


def parse_key(k):
    a, p, i = k.split("/")
    return ([int(x) for x in a.split("_")], int(p) if p else None, [int(x) for x in i.split("_")] if i else None)


def lst(xs):
    return "[" + ",".join(str(x) for x in xs) + "]"


def key_term(k):
    a, p, i = k
    return f"⟨{lst(a)}, {'some ' + str(p) if p is not None else 'none'}, {'some ' + lst(i) if i is not None else 'none'}⟩"


def pos_term(p):
    ai, pi, ii = p
    return f"⟨{ai}, {'some ' + str(pi) if pi is not None else 'none'}, {'some ' + str(ii) if ii is not None else 'none'}⟩"


# --- `JpLaw.resolve` (Basic.lean) の写し。理由の分類と、native 版の主張の再確認に使う ---

def lex_le(a, b):
    for x, y in zip(a, b):
        if x < y:
            return True
        if x > y:
            return False
    return len(a) <= len(b)


def covers(lo, hi, k):
    return lex_le(lo, k) and lex_le(k, hi)


def find_first(xs, k):
    return next((x for x in xs if covers(x["lo"], x["hi"], k)), None)


def resolve(t, key):
    art, pn, ik = key
    a = find_first(t, art)
    if a is None:
        return "missingArticle"
    if a["del"]:
        return "deletedArticle"
    if pn is None and ik is None:
        return "ok"
    if pn is not None:
        p = next((p for p in a["p"] if p["lo"] <= pn <= p["hi"]), None)
        if p is None:
            return "missingPara"
        if p["del"]:
            return "deletedPara"
        if ik is None:
            return "ok"
        i = find_first(p["i"], ik)
        return "missingItem" if i is None else ("deletedItem" if i["del"] else "ok")
    if not a["p"]:
        return "missingPara"
    p, rest = a["p"][0], a["p"][1:]
    i = find_first(p["i"], ik)
    if i is not None:
        return "deletedItem" if i["del"] else "ok"
    if not rest:
        return "missingItem"
    if any((j := find_first(q["i"], ik)) is not None and not j["del"] for q in rest):
        return "ambiguous"
    if any(find_first(q["i"], ik) is not None for q in rest):
        return "deletedItem"
    return "missingItem"


def why_no_pos(t, key):
    """`holdsAt` が通る位置が無い理由 (native 版の `resolve` では通っていた参照について)"""
    art, pn, ik = key
    st = resolve(t, key)
    if st not in ("ok", "ambiguous"):
        return f"resolve does not succeed ({st}); the native theorem would not hold"
    a = find_first(t, art)
    if pn is None and ik is not None:
        p0 = a["p"][0]
        if p0["del"]:
            return ("item-only reference resolved in the first paragraph, which is marked deleted "
                    "(resolve does not check the paragraph's deletion flag in this case; holdsAt does)")
    return "no position satisfies holdsAt (unclassified)"


def h8(*parts):
    return hashlib.sha1("|".join(str(x) for x in parts).encode()).hexdigest()[:8]


HEADER = """/-!
生成物 (`py/lean4/gen_kernel.py`)。手で直さないこと。

参照先が実在することを、参照ごとの位置の照合 (`Ref.checkTarget`、中身は `holdsAt`) で確かめる。
すべて `decide +kernel` (カーネルの評価) で、`native_decide` を使わない。
健全性は `JpLaw.Full.refs_sound` (`all checkTarget` に通れば、どの参照も `Present`)。
-/"""


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", type=int, default=None, help="最初の n モジュールだけ書く (測定用)")
    ap.add_argument("--refs-per-module", type=int, default=REFS_PER_MODULE)
    args = ap.parse_args()

    trees = load_trees()
    groups = json.loads(GROUPS.read_text())

    # 参照元の法令ごとに、定理に入れる参照と入れない参照を分ける
    plan = []  # (src, kind, [(tname, key, pos)])
    unproven = []
    totals = {"main": 0, "alt": 0}
    for src in sorted(groups):
        for kind in ("main", "alt"):
            refs = []
            for tname, keys in groups[src].get(kind, []):
                if tname not in trees:
                    sys.exit(f"tree {tname} not found in Data modules")
                t = trees[tname][1]
                for k in keys:
                    totals[kind] += 1
                    key = parse_key(k)
                    pos = find_pos(t, key)
                    if pos is None:
                        unproven.append({"src": src, "kind": kind, "tree": tname, "key": k, "reason": why_no_pos(t, key)})
                        continue
                    refs.append((tname, key, pos))
            if refs:
                plan.append((src, kind, refs))

    # モジュールへの分割: 参照元の法令の順に詰め、参照の数が上限を超えたら次へ
    modules = []
    cur, n = [], 0
    for item in plan:
        if cur and n + len(item[2]) > args.refs_per_module:
            modules.append(cur)
            cur, n = [], 0
        cur.append(item)
        n += len(item[2])
    if cur:
        modules.append(cur)

    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir(parents=True)

    index = {"refs_per_theorem": REFS_PER_THM, "refs_per_module": args.refs_per_module,
             "totals": totals, "modules": [], "theorems": [], "unproven": unproven}
    written = modules if args.only is None else modules[:args.only]
    for mi, items in enumerate(written):
        mname = f"R{mi:03d}"
        deps = set()
        body = []
        nrefs = 0
        for src, kind, refs in items:
            prefix = "refs" if kind == "main" else "alt"
            for c in range(0, len(refs), REFS_PER_THM):
                chunk = refs[c:c + REFS_PER_THM]
                name = f"{prefix}_{src}_{c // REFS_PER_THM:03d}"
                for tname, _, _ in chunk:
                    deps.add(trees[tname][0])
                terms = ",\n  ".join(f"⟨0, 0, [], {tname}, {pos_term(pos)}, {key_term(key)}⟩" for tname, key, pos in chunk)
                what = "主たる読み方で解決した参照" if kind == "main" else "別の読み方でだけ解決した参照"
                body.append(f"/-- {src} の{what} {c + 1}〜{c + len(chunk)}: 参照先が削除されずに木の中にある -/")
                body.append(f"def {name}_data : List Ref := [\n  {terms}]")
                body.append(f"theorem {name} : {name}_data.all Ref.checkTarget = true := by decide +kernel\n")
                index["theorems"].append({"thm": f"JpLaw.Full.{name}", "module": mname, "src": src, "kind": kind,
                                          "refs": len(chunk), "trees": sorted({t for t, _, _ in chunk})})
                nrefs += len(chunk)
        lines = ["import JpLaw.Full.Base"] + [f"import JpLaw.Data.{d}" for d in sorted(deps)] + [
            HEADER, "set_option maxRecDepth 200000", "set_option maxHeartbeats 0",
            "namespace JpLaw.Full", "open JpLaw JpLaw.Pilot", ""] + body + ["end JpLaw.Full", ""]
        text = "\n".join(lines)
        (OUT / f"{mname}.lean").write_text(text)
        index["modules"].append({"module": mname, "sources": len({s for s, _, _ in items}), "refs": nrefs,
                                 "data_imports": len(deps), "sha1": hashlib.sha1(text.encode()).hexdigest()})
    (OUT / "Base.lean").write_text(BASE)
    (LEAN.parent / "JpLaw" / "Full.lean").write_text(
        "\n".join(f"import JpLaw.Full.R{i:03d}" for i in range(len(written))) + "\n")
    index["module_count"] = len(written)
    index["refs_in_theorems"] = sum(m["refs"] for m in index["modules"])
    INDEX.write_text(json.dumps(index, ensure_ascii=False, indent=0))
    by_reason = {}
    for u in unproven:
        by_reason[u["reason"]] = by_reason.get(u["reason"], 0) + 1
    print(f"refs main {totals['main']} alt {totals['alt']}  in theorems {index['refs_in_theorems']}  "
          f"unproven {len(unproven)}  modules {len(written)}/{len(modules)}  theorems {len(index['theorems'])}")
    for r, c in sorted(by_reason.items(), key=lambda x: -x[1]):
        print(f"  {c:6d}  {r}")


BASE = """import JpLaw.Pilot.Kernel

/-!
# 全法令の実在の証明 (カーネル検査版) の共通部分

`JpLaw.Full.R*` の定理は、どれも `xs.all Ref.checkTarget = true` の形で、`decide +kernel` で示す。
ここでは、その形の定理から、参照ごとの意味 (`Present`: 番号どおりの条・項・号が削除されずに木の中にある) を取り出す。
-/

namespace JpLaw.Full
open JpLaw JpLaw.Pilot

/-- 参照 1 件の健全性: 位置の照合に通れば、参照先は削除されずに木の中にある -/
theorem Ref.checkTarget_sound {r : Ref} (h : r.checkTarget = true) : Present r.t r.k :=
  holdsAt_sound h

/-- 定理の形 (`xs.all Ref.checkTarget = true`) の健全性: 束の中のどの参照も、参照先が実在する -/
theorem refs_sound {xs : List Ref} (h : xs.all Ref.checkTarget = true) : ∀ r ∈ xs, Present r.t r.k := by
  intro r hr
  exact holdsAt_sound (List.all_eq_true.mp h r hr)

end JpLaw.Full
"""

if __name__ == "__main__":
    main()
