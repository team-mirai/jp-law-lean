"""現行法令の条を表示する (抜き取り検査の検査役が、示されていない条や他の法令を確かめるため)。

    python3 py/survey/lookup.py <法令の題名か法令ID> [条 (例: 68_2_5 または 第六十八条の二の五)] [--suppl]

題名は完全一致を優先し、無ければ部分一致の候補を並べる。条を省くと条の見出しの一覧を出す。
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pilot"))
import family as F  # noqa: E402
from units import law_units  # noqa: E402
from read import label  # noqa: E402
from extract import kanji_num  # noqa: E402


def art_key(s):
    s = s.strip()
    if re.fullmatch(r"[\d_]+", s):
        return s
    m = re.fullmatch(r"第?([一二三四五六七八九十百千〇]+)条((?:の[一二三四五六七八九十百千〇]+)*)", s)
    if not m:
        sys.exit(f"条の書き方が読めない: {s}")
    parts = [str(kanji_num(m.group(1)))] + [str(kanji_num(x)) for x in m.group(2).split("の")[1:]]
    return "_".join(parts)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        sys.exit(__doc__)
    q = args[0]
    titles = F.titles()
    cur = F.current_paths()
    if q in cur:
        lid = q
    else:
        exact = [i for i, t in titles.items() if t == q and i in cur]
        if exact:
            lid = exact[0]
        else:
            part = [(i, t) for i, t in titles.items() if q in t and i in cur]
            if len(part) != 1:
                print("候補:", *[f"{i} {t}" for i, t in part[:30]], sep="\n")
                return
            lid = part[0][0]
    scope = "suppl" if "--suppl" in sys.argv else "main"
    us = [u for u in law_units(lid) if u["scope"] == scope]
    print(titles[lid], lid)
    if len(args) < 2:
        seen = []
        for u in us:
            if u["art"] not in seen:
                seen.append(u["art"])
                print(f"第{u['art'].replace('_', 'の')}条{u['caption']}")
        return
    a = art_key(args[1])
    sel = [u for u in us if u["art"] == a]
    if not sel:
        print("その条は無い")
    for u in sel:
        print(f"[{label(u)}{('（' + u['caption'] + '）') if u['caption'] else ''}] {u['text']}")


if __name__ == "__main__":
    main()
