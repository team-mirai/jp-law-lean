"""精度の抜き取り検査の材料を作る: 確定した指摘から最大 200 件を無作為に選び、検査役が読む束にする。

    python3 py/survey/audit_pack.py [--n 200] [--per 10]

data/survey/audit/laws/<法令ID>.txt に法令の全文 (区分ごとに 1 行、ラベル付き) を、
data/survey/audit/packets/P<nn>.md に 1 束 (--per 件) ずつ、指摘・条の全文・参照先の本文を書く。
検査役が先の判断に引きずられないよう、束には二次読解と反証の理由を入れず、1 回目の読解の主張だけを示す。
検査役は、パイプラインのどのモデルとも別の読み手で、束を読んで data/survey/audit/results/P<nn>.json に判定を書く。
まとめは py/survey/audit_collect.py。
"""
import argparse
import json
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pilot"))
import family as F  # noqa: E402
F.FILL_TITLES = False  # 期間 1 の依頼文を変えない (py/pilot/family.py)
from read import label, refs_by_unit  # noqa: E402
from confirm import context  # noqa: E402
from verify import claim_of  # noqa: E402

FAM = "survey"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--n", type=int, default=200)
    ap.add_argument("--per", type=int, default=10)
    ap.add_argument("--seed", type=int, default=7)
    a = ap.parse_args()
    d = F.out_dir(FAM)
    units = json.loads((d / "units.json").read_text())
    items = [x for x in json.loads((d / "confirmed.json").read_text())["items"] if x["confirmed"]]
    rng = random.Random(a.seed)
    pick = sorted(rng.sample(items, min(a.n, len(items))), key=lambda x: (x["law"], x["unit"]))
    out = d / "audit"
    (out / "laws").mkdir(parents=True, exist_ok=True)
    (out / "packets").mkdir(parents=True, exist_ok=True)
    (out / "results").mkdir(parents=True, exist_ok=True)
    for lid in {x["law"] for x in pick}:
        lines = [f"{F.titles()[lid]} ({lid})"]
        lines += [f"[{label(u)}{('（' + u['caption'] + '）') if u['caption'] and u['scope'] == 'main' else ''}] {u['text']}"
                  for u in units if u["law"] == lid]
        (out / "laws" / f"{lid}.txt").write_text("\n".join(lines))
    rbu = refs_by_unit(units, FAM)
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    index = []
    for p in range(0, len(pick), a.per):
        name = f"P{p // a.per:02d}"
        parts = []
        for x in pick[p:p + a.per]:
            art, refs, rel = context(x, units, rbu, by_law)
            parts.append(f"""## {x['id']}

- 法令: {F.titles()[x['law']]} ({x['law']}) — 全文: data/survey/audit/laws/{x['law']}.txt
- 位置: {label(units[x['unit']])}
- 分類: {x['family']} / {x['kind']} (読解の分類 {x['category']}/{x['type']})
- 指摘: {claim_of(x, units)}
- 直し方の案: {x.get('fix') or '(なし)'}
- 主張の区別: {'役目を終えた規定 (適用の終わった附則など) に残った不整合' if x['verdict'] == 'spent_provision' else '現行の条文として直すべき誤り'}

### 該当する条の全文
{art}

### その条が参照している条項の本文
{refs}

### 関係する条の全文
{rel}
""")
            index.append({"id": x["id"], "packet": name})
        (out / "packets" / f"{name}.md").write_text(f"# 抜き取り検査 {name}\n\n" + "\n".join(parts))
    (out / "index.json").write_text(json.dumps({"seed": a.seed, "population": len(items), "items": index},
                                               ensure_ascii=False, indent=1))
    print("確定", len(items), "検査", len(pick), "束", (len(pick) + a.per - 1) // a.per)


if __name__ == "__main__":
    main()
