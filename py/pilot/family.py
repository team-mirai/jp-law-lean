"""法令系統 (法律 + 施行令 + 施行規則など) の定義と、共通の読み込み処理。

系統は、親の法律の題名で決める。題名が一致する法令と、「<題名>施行」で始まる法令が属する。
"""
import json
import sys
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
DATA = ROOT / "data"
XML = DATA / "xml"
EX = DATA / "extracted"

FAMILIES = {
    "appi": {"title": "個人情報の保護に関する法律", "name": "個人情報保護法"},
    # 道路関係の法律。titles の順に一つずつ広げる (先頭が親。各題名の施行令・施行規則も含む)
    "road": {"title": "道路法", "name": "道路法",
             "titles": ["道路法", "高速自動車国道法"]},
    # 全法令の件数を見積もるための層別標本 (py/survey/sample.py が ids_file を書く)。出力は data/survey/
    "survey": {"title": "", "name": "層別標本", "ids_file": "survey/sample.json", "dir": "survey"},
}

# 基準日。未施行の版は data/current.txt に含まれない。
BASE_DATE = (2026, 12, 8)


def out_dir(fam):
    d = DATA / FAMILIES[fam].get("dir", f"pilot/{fam}")
    d.mkdir(parents=True, exist_ok=True)
    return d


@lru_cache(maxsize=None)
def current_paths():
    out = {}
    for line in (DATA / "current.txt").read_text().split():
        out[line.split("_")[0]] = XML / line
    return out


@lru_cache(maxsize=None)
def extracted(lid):
    return json.loads((EX / f"{lid}.json").read_text())


# 期間 1 (py/survey/) は補わない版で依頼文を作ったので、保存した応答を使い回せるよう、そこでは False にする
FILL_TITLES = True


class _Titles(dict):
    """法令 ID から題名。index.json は題名から ID を引く表なので、同じ題名の法令が複数あると 1 つしか残らない。
    残らなかった ID は抽出結果の題名で補う"""

    def __missing__(self, lid):
        if not FILL_TITLES:
            raise KeyError(lid)
        try:
            t = extracted(lid)["title"]
        except (OSError, KeyError):
            raise KeyError(lid) from None
        self[lid] = t
        return t

    def get(self, k, default=None):
        try:
            return self[k]
        except KeyError:
            return default


@lru_cache(maxsize=None)
def titles():
    idx = json.loads((DATA / "index.json").read_text())["titles"]
    return _Titles({v: k for k, v in idx.items()})


def members(fam):
    if "ids_file" in FAMILIES[fam]:
        return [x["id"] for x in json.loads((DATA / FAMILIES[fam]["ids_file"]).read_text())["laws"]]
    ts = FAMILIES[fam].get("titles") or [FAMILIES[fam]["title"]]
    cur = current_paths()
    ids = [lid for lid, title in titles().items() if lid in cur
           and any(title == t or (title.startswith(t + "施行") and not title.startswith(t + "施行法")) for t in ts)]
    if not ids:
        sys.exit(f"系統 {fam} の法令が見つかりません")
    # 題名の並びの順 (親の法律を先頭に)、同じ題名の中は法律を先に、続けて法令番号順
    def rank(i):
        title = titles()[i]
        k = next(n for n, t in enumerate(ts) if title == t or title.startswith(t + "施行"))
        return (k, title != ts[k], i)
    return sorted(ids, key=rank)


def arg_family():
    fam = sys.argv[1] if len(sys.argv) > 1 else "appi"
    if fam not in FAMILIES:
        sys.exit(f"未知の系統: {fam} (定義済み: {', '.join(FAMILIES)})")
    return fam
