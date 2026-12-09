"""全法令版の Check モジュールから、`native_decide` の定理 (`refs_ok_*`・`alt_ok_*`) を外す。

期間 4 段 A で、同じ参照の束をすべて `JpLaw.Full.R*` のカーネル検査の定理に入れた (件数は data/lean4/index.json)。
残るのは `decide +kernel` の `fail_*`・`noante_*` だけなので、import する Data モジュールも、それらが使う木の分に減らす。
`py/gen_lean.py` も同じ形を出すように直してある (束は data/lean4/groups.json に書く)。
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "lean" / "JpLaw"
NATIVE = re.compile(r"^theorem (refs_ok|alt_ok)_\w+ : .* := by native_decide$")
TREE = re.compile(r"\b([TS]_[0-9A-Z]{15})\b")


def data_modules():
    mod = {}
    for f in sorted((LEAN / "Data").glob("D*.lean")):
        for m in re.finditer(r"^def ([TS]_[0-9A-Z]{15}) : Tree", f.read_text(), re.M):
            mod[m.group(1)] = f.stem
    return mod


def main():
    mod = data_modules()
    removed = 0
    for f in sorted((LEAN / "Check").glob("C*.lean")):
        lines = f.read_text().split("\n")
        body_start = lines.index("namespace JpLaw")
        head, body = lines[:body_start], lines[body_start:]
        out = []
        for line in body:
            if NATIVE.match(line):
                removed += 1
                if out and out[-1].startswith("/--"):
                    out.pop()
                continue
            out.append(line)
        deps = sorted({mod[t] for line in out if line.startswith("theorem ") for t in TREE.findall(line)})
        opts = [l for l in head if l.startswith("set_option")]
        f.write_text("\n".join(["import JpLaw.Basic"] + [f"import JpLaw.Data.{d}" for d in deps] + opts + out))
    print("removed", removed)


if __name__ == "__main__":
    main()
