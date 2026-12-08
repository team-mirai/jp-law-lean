import collections
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
XML = ROOT / "data" / "xml"
CUTOFF = "20261208"


def versions():
    out = collections.defaultdict(list)
    for d in XML.iterdir():
        if d.is_dir():
            law_id, date = d.name.split("_")[:2]
            out[law_id].append((date, d.name))
    return {k: sorted(v) for k, v in out.items()}


def main():
    picked = []
    for vs in versions().values():
        current = [name for date, name in vs if date <= CUTOFF]
        if current:
            picked.append(f"{current[-1]}/{current[-1]}.xml")
    (ROOT / "data" / "current.txt").write_text("".join(f"{p}\n" for p in sorted(picked)))
    print("laws", len(picked))


if __name__ == "__main__":
    main()
