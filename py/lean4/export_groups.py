"""全法令版の Check モジュールから、実在を確かめる参照の束 (refs_ok・alt_ok) を取り出して JSON に書く。

`py/gen_lean.py` は法令の抽出結果 (`data/extracted/`) から参照の束を作るが、抽出結果はリポジトリに含めていない。
期間 4 のカーネル検査の生成器 (`gen_kernel.py`) の入力を、抽出を作り直さずに固定するため、
生成済みの `lean/JpLaw/Check/*.lean` にある `checkGroupsT` の引数をそのまま書き出す。

出力: data/lean4/groups.json
  {"<参照元の法令ID>": {"main": [["T_<法令ID>", ["<条>/<項>/<号>", ...]], ...], "alt": [...]}}
  キーの形は抽出結果と同じ (枝番号は "_" でつなぐ。例 "16_4/1/11_3")。
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CHECK = ROOT / "lean" / "JpLaw" / "Check"
OUT = ROOT / "data" / "lean4" / "groups.json"

THM = re.compile(r"^theorem (refs_ok|alt_ok)_(\w+) : checkGroupsT \[(.*)\] = true := by native_decide$")
PAIR = re.compile(r'\(([TS]_\w+), "([^"]*)"\)')


def key_of(s):
    a, p, i = s.split("|")
    return f"{a.replace('.', '_')}/{p}/{i.replace('.', '_')}"


def main():
    groups = {}
    for f in sorted(CHECK.glob("C*.lean")):
        for line in f.read_text().splitlines():
            m = THM.match(line)
            if not m:
                continue
            kind = "main" if m.group(1) == "refs_ok" else "alt"
            pairs = [[t, [key_of(k) for k in keys.split(";")] if keys else []] for t, keys in PAIR.findall(m.group(3))]
            g = groups.setdefault(m.group(2), {})
            if kind in g:
                sys.exit(f"duplicate {m.group(1)}_{m.group(2)}")
            g[kind] = pairs
    if not groups:
        sys.exit("no refs_ok/alt_ok theorems found (already removed?)")
    OUT.write_text(json.dumps(groups, ensure_ascii=False, sort_keys=True, separators=(",", ":")))
    n = {k: sum(len(ks) for g in groups.values() for _, ks in g.get(k, [])) for k in ("main", "alt")}
    print(f"sources {len(groups)}  main refs {n['main']}  alt refs {n['alt']}  -> {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
