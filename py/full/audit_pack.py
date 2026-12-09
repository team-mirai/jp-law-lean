"""期間 3 の精度の抜き取り検査の束を作る。

    python3 py/full/audit_pack.py [--n 240] [--per 20] [--seed 11]

data/full/final.json (重複を除いた確定) から、出どころ (読解・機械・定義) ごとに件数に比例して無作為に選ぶ
(各出どころ最低 10 件)。束 data/full/audit/packets/A<nn>.md には、主張・位置・条の全文・参照先の本文を書く。
検査役が先の判断に引きずられないよう、二次読解と反証の理由は入れない。
法令の全文は `python3 py/survey/lookup.py <法令ID> <条>` で引ける。
検査役は data/full/audit/results/A<nn>.json に [{"id", "audit": correct|incorrect|unsure, "reason"}] を書く。
"""
import argparse
import json
import random
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in ("", "pilot", "survey", "census"):
    sys.path.insert(0, str(HERE.parent / p))
import family as F  # noqa: E402
from read import label, target_text  # noqa: E402
from verify import article_text, whole_article  # noqa: E402
from lawctx import Law, BoundedDict  # noqa: E402

F.FILL_TITLES = True
D = F.DATA / "full" / "audit"


def describe(x):
    if x["source"] == "reading":
        return (f"「{x['quote']}」について: {x['explanation']}", x.get("fix") or "(なし)")
    if x["source"] == "definition":
        return (f"{x['claim']} (使用箇所の前後: {x['ctx']})", "(なし)")
    return (f"「{x['raw']}」(前後: {x['ctx']}) について、機械的な検査の指摘: {x['claim']}", "(なし)")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--n", type=int, default=240)
    ap.add_argument("--per", type=int, default=20)
    ap.add_argument("--seed", type=int, default=11)
    a = ap.parse_args()
    final = json.loads((F.DATA / "full" / "final.json").read_text())
    rng = random.Random(a.seed)
    by_src = {}
    for x in final:
        by_src.setdefault(x["source"], []).append(x)
    quota = {s: max(10, round(a.n * len(v) / len(final))) for s, v in by_src.items()}
    pick = []
    for s, v in sorted(by_src.items()):
        pick += rng.sample(v, min(quota[s], len(v)))
    rng.shuffle(pick)
    for d in ("packets", "results"):
        (D / d).mkdir(parents=True, exist_ok=True)
    laws, by_law = {}, BoundedDict()
    index = []
    for p in range(0, len(pick), a.per):
        name = f"A{p // a.per:02d}"
        parts = []
        for x in pick[p:p + a.per]:
            lid = x["law"]
            if lid not in laws:
                if len(laws) > 40:
                    laws.clear()
                laws[lid] = Law(lid)
            L = laws[lid]
            n = next((i for i, u in enumerate(L.units) if u["id"] == x.get("unit_id")), None)
            art = article_text(L.units, n) if n is not None else "(区分を特定できない)"
            refs = "\n".join(f"{F.titles().get(tl, tl)} {k}: {target_text(L.units, by_law, tl, k)}"
                             for tl, k in dict.fromkeys(L.rbu.get(n, [])))[:6000] if n is not None else ""
            tgt = ""
            if x["source"] == "mechanical" and x.get("target") and all(x["target"]):
                tl, k = x["target"]
                tgt = f"{F.titles().get(tl, tl)} 第{k.split('/')[0].replace('_', 'の')}条 (現行):\n" + \
                      (whole_article(L.units, tl, k.split("/")[0]) or "(現行版にその条が無い)")
            claim, fix = describe(x)
            parts.append(f"""## {x['id']}

- 法令: {x['title']} ({lid})
- 位置: {label(L.units[n]) if n is not None else x.get('unit_label', '')}
- 出どころ: {x['source']} / 分類: {x['family']} / {x['kind']}
- 指摘: {claim}
- 直し方の案: {fix}
- 主張の区別: {'役目を終えた規定 (適用の終わった附則など) に残った不整合' if x['stale'] else '現行の条文として直すべき誤り'}

### 該当する条の全文
{art}

### その条が参照している条項の本文
{refs or '(なし)'}

### 参照先の条 (機械の検査が指す先)
{tgt or '(なし)'}
""")
            index.append({"id": x["id"], "packet": name, "source": x["source"], "family": x["family"], "stale": x["stale"]})
        (D / "packets" / f"{name}.md").write_text(f"# 抜き取り検査 {name}\n\n" + "\n".join(parts))
    (D / "index.json").write_text(json.dumps({"seed": a.seed, "population": dict(Counter(x["source"] for x in final)),
                                              "quota": quota, "items": index}, ensure_ascii=False, indent=1))
    print("確定", len(final), "検査", len(pick), dict(Counter(x["source"] for x in pick)),
          "束", (len(pick) + a.per - 1) // a.per)


if __name__ == "__main__":
    main()
