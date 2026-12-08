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
}

# 基準日。未施行の版は data/current.txt に含まれない。
BASE_DATE = (2026, 12, 8)


def out_dir(fam):
    d = DATA / "pilot" / fam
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


@lru_cache(maxsize=None)
def titles():
    idx = json.loads((DATA / "index.json").read_text())["titles"]
    return {v: k for k, v in idx.items()}


def members(fam):
    t = FAMILIES[fam]["title"]
    ids = [lid for lid, title in titles().items() if title == t or title.startswith(t + "施行")]
    if not ids:
        sys.exit(f"系統 {fam} の法令が見つかりません")
    # 法律を先頭に、続けて法令番号順
    return sorted(ids, key=lambda i: (titles()[i] != t, i))


def arg_family():
    fam = sys.argv[1] if len(sys.argv) > 1 else "appi"
    if fam not in FAMILIES:
        sys.exit(f"未知の系統: {fam} (定義済み: {', '.join(FAMILIES)})")
    return fam
