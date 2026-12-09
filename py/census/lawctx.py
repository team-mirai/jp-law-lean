"""法令 1 本ずつの読み込み (全法令を扱う段で使う)。

系統 (py/pilot/family.py) の段は系統の全区分を 1 つのリストで持つが、全法令では大きすぎるので、
区分・参照先の表・他法令の本文の取り置きを法令ごとに作り、取り置きの数に上限を付ける。
"""
import sys
import threading
from collections import OrderedDict
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent / "pilot"))
import family as F  # noqa: E402
import read as R  # noqa: E402
from checks import build_index, unit_of_loc  # noqa: E402
from units import law_units  # noqa: E402

# 他法令の区分の取り置きは、全法令を回すと際限なく増えるので、新しく使った 400 法令までにする
R.other_units = lru_cache(maxsize=400)(R.other_units.__wrapped__)


def parse_loose(text):
    """応答から最初の JSON の値を読む。後ろに続く文字 (2 つ目の JSON や説明文) は捨てる"""
    import json
    try:
        return R.parse_json(text)
    except (ValueError, json.JSONDecodeError):
        i = text.find("{")
        if i < 0:
            raise
        return json.JSONDecoder().raw_decode(text[i:])[0]


def loose_judges():
    """二次読解 (verify) と反証 (confirm) の応答の読み取りを parse_loose にする (全法令の段でだけ使う)"""
    import verify as V
    import confirm as C
    V.parse_json = C.parse_json = parse_loose
    V.chat = C.chat = chat_retry_long


def chat_retry_long(key, model, prompt, max_tokens, timeout):
    """応答が max_tokens で切れたら、上限を 4 倍にして 1 回だけ依頼し直す"""
    from openrouter import chat
    try:
        return chat(key, model, prompt, max_tokens, timeout)
    except RuntimeError as e:
        if "途中で切れた" not in str(e):
            raise
        return chat(key, model, prompt, max_tokens * 4, timeout)


class BoundedDict(OrderedDict):
    """target_text が参照先の法令の本則の区分を取り置く dict。上限を超えたら古いものから捨てる"""

    def __init__(self, limit=400):
        super().__init__()
        self.limit = limit
        self.lock = threading.Lock()

    def __setitem__(self, k, v):
        with self.lock:
            OrderedDict.__setitem__(self, k, v)
            while len(self) > self.limit:
                self.popitem(last=False)

    def get(self, k, default=None):
        with self.lock:
            return OrderedDict.get(self, k, default)


class Law:
    """法令 1 本の区分と、区分ごとの参照先。skip_amend なら改正附則 (suppl:<改正法令番号>) の区分を除く"""

    def __init__(self, lid, skip_amend=False):
        self.lid = lid
        us = law_units(lid)
        self.units = [u for u in us if not (skip_amend and u["scope"].startswith("suppl:"))]
        self.idx = build_index(self.units)
        self.rbu = {}
        for r in F.extracted(lid)["refs"]:
            if r["status"] not in ("ok", "ok_ambiguous") or r["kind"] not in ("internal", "external", "suppl_to_main"):
                continue
            n = unit_of_loc(self.idx, lid, r["loc"], self.units, r["ctx"])
            tl = r.get("law") if r["kind"] == "external" else lid
            if n is not None and tl:
                self.rbu.setdefault(n, []).append((tl, r["target"]))

    def main_units(self):
        return [u for u in self.units if u["scope"] == "main"]

    def unit(self, lid, loc, raw, ctx):
        n = None
        if loc.get("art") is not None and loc.get("para") is not None:
            n = unit_of_loc(self.idx, lid, {"scope": loc.get("scope", "main"), **loc}, self.units, ctx)
        if n is not None and (not raw or raw in self.units[n]["text"]):
            return n
        for probe in (ctx, raw):
            if probe:
                hit = [m for m, u in enumerate(self.units) if probe in u["text"]]
                if hit:
                    return hit[0]
        return n
