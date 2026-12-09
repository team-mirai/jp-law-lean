"""全法令の不整合の件数を見積もるための、層別の標本を引く。

    python3 py/survey/sample.py [--seed 20261209]

現行法令 (data/current.txt) を、種別 (法律・政令・府省令) × 年代 (昭和以前・平成以後) × 大きさで層に分け、
層ごとに決まった数を無作為に引く。大きさは本文 (Sentence 要素) の字数で、小 (2 万字未満)・中 (20 万字未満)・大。
大きな法令は数が少ないので、種別をまとめて年代だけで 2 層にする。
出力: data/survey/laws.json (全法令の素性)、data/survey/sample.json (層の大きさと標本)
"""
import argparse
import json
import random
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
DATA = ROOT / "data"
SMALL, LARGE = 20_000, 200_000
PER_STRATUM = {"小": 4, "中": 5, "大": 3}
KIND = {"Act": "法律", "Constitution": "法律", "CabinetOrder": "政令", "ImperialOrder": "政令",
        "MinisterialOrdinance": "府省令", "Rule": "府省令"}


def law_rows():
    idx = {v: k for k, v in json.loads((DATA / "index.json").read_text())["titles"].items()}
    rows = []
    for line in (DATA / "current.txt").read_text().split():
        lid = line.split("_")[0]
        t = (DATA / "xml" / line).read_text(encoding="utf-8")
        body = " ".join(re.findall(r"<Sentence[^>]*>(.*?)</Sentence>", t, re.S))
        rows.append({"id": lid, "title": idx.get(lid, ""), "era": int(lid[0]), "year": int(lid[1:3]),
                     "lawtype": re.search(r'LawType="(\w+)"', t).group(1),
                     "chars": len(re.sub(r"<[^>]+>|\s", "", body)),
                     "amends": len(re.findall(r"<SupplProvision[^>]*AmendLawNum=", t))})
    return rows


def stratum(r):
    era = "昭和以前" if r["era"] <= 3 else "平成以後"
    if r["chars"] >= LARGE:
        return f"大/{era}"
    size = "小" if r["chars"] < SMALL else "中"
    return f"{KIND[r['lawtype']]}/{era}/{size}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--seed", type=int, default=20261209)
    a = ap.parse_args()
    out = DATA / "survey"
    out.mkdir(parents=True, exist_ok=True)
    rows = law_rows()
    (out / "laws.json").write_text(json.dumps(rows, ensure_ascii=False))
    groups = defaultdict(list)
    for r in rows:
        groups[stratum(r)].append(r)
    rng = random.Random(a.seed)
    strata, laws = {}, []
    for name in sorted(groups):
        g = sorted(groups[name], key=lambda r: r["id"])
        k = PER_STRATUM[name.split("/")[0] if name.startswith("大") else name.split("/")[-1]]
        pick = rng.sample(g, k)
        strata[name] = {"laws": len(g), "chars": sum(r["chars"] for r in g), "sampled": k}
        laws += [{**r, "stratum": name} for r in pick]
    (out / "sample.json").write_text(json.dumps({"seed": a.seed, "strata": strata, "laws": laws},
                                                ensure_ascii=False, indent=1))
    for name, s in strata.items():
        print(f"{name:16} 法令 {s['laws']:5}  字数 {s['chars']:>11,}  標本 {s['sampled']}")
    print("標本", len(laws), "法令", f"{sum(r['chars'] for r in laws):,} 字")


if __name__ == "__main__":
    main()
