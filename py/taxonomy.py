"""不整合の分類: 米国版 (lexifina/lean-us-law) の 5 つの種類と 3 つの知り方に揃える。

種類 (family) は「読み手がその不整合について問うこと」、型 (kind) はその答えで、直し方が変わる単位。
知り方 (basis) は、その不整合をどう知ったか。
- proved: Lean のカーネルが証明した (参照先が無い、号の欠番など)。誤りかどうかの判断は別に読解で確かめる
- mechanical: 機械の検査で見つけ、証明はしていない
- reading: 読解で見つけ、別の読み手が確かめたものだけ

この対応は docs/TAXONOMY.md に表で示す。
"""

FAMILIES = {
    "reference": ["missing", "repealed_or_moved", "mismatch"],
    "numbering": ["duplicate", "skipped"],
    "wording": ["wrong_word", "missing_word", "extra_word", "punctuation", "figure"],
    "logic": ["conflict", "uncovered_case", "never_applies", "circular_definition", "ambiguous_term", "inverted"],
    "outdated": ["deadline_passed", "defunct_body", "defunct_law", "defunct_system"],
}
BASES = ["proved", "mechanical", "reading"]

# 全法令版 (py/candidates.py) のクラス → (種類, 型)。参照のクラスは、役目を終えた規定に残ったもの (stale) を
# repealed_or_moved とし、それ以外の確定した誤りを missing とする
MAIN_CLASSES = {
    "R-INT": ("reference", "missing"),
    "R-EXT": ("reference", "missing"),
    "R-SUP": ("reference", "missing"),
    "R-REL": ("reference", "missing"),
    "LNIF": ("reference", "missing"),
    "CITE": ("reference", "mismatch"),
    "STRUCT": ("numbering", "duplicate"),
    "TXT-DAI": ("wording", "missing_word"),
    "TXT-BR": ("wording", "punctuation"),
    "TXT-REP": ("wording", "extra_word"),
}

# パイロット (py/pilot/checks.py) の機械チェック → (種類, 型)
PILOT_CHECKS = {
    "broken_ref": ("reference", "missing"),
    "yomikae": ("reference", "mismatch"),
    "bracket": ("wording", "punctuation"),
    "item_gap": ("numbering", "skipped"),
    "stale_name": ("outdated", "defunct_body"),
    "expired": ("outdated", "deadline_passed"),
    ("definition", "conflict"): ("logic", "ambiguous_term"),
    ("definition", "cycle"): ("logic", "circular_definition"),
    ("definition", "scope_leak"): ("logic", "ambiguous_term"),
}

# 読解の指摘の (category, type) → (種類, 型)
READING_TYPES = {
    ("logic", "contradiction"): ("logic", "conflict"),
    ("logic", "circular_definition"): ("logic", "circular_definition"),
    ("logic", "overlapping_definition"): ("logic", "ambiguous_term"),
    ("logic", "dead_provision"): ("logic", "never_applies"),
    ("logic", "uncovered_case"): ("logic", "uncovered_case"),
    ("logic", "inverted_wording"): ("logic", "inverted"),
    ("wording", "typo"): ("wording", "wrong_word"),
    ("wording", "wrong_word"): ("wording", "wrong_word"),
    ("wording", "missing_word"): ("wording", "missing_word"),
    ("wording", "extra_word"): ("wording", "extra_word"),
    ("wording", "numeric_mismatch"): ("wording", "figure"),
    ("wording", "bracket"): ("wording", "punctuation"),
    ("wording", "punctuation"): ("wording", "punctuation"),
    ("outdated", "expired_deadline"): ("outdated", "deadline_passed"),
    ("outdated", "abolished_body"): ("outdated", "defunct_body"),
    ("outdated", "abolished_law"): ("outdated", "defunct_law"),
    ("outdated", "obsolete_system"): ("outdated", "defunct_system"),
    ("reference", "missing_target"): ("reference", "missing"),
    ("reference", "wrong_target"): ("reference", "mismatch"),
    ("reference", "wrong_law"): ("reference", "mismatch"),
    ("reference", "stale_numbering"): ("reference", "repealed_or_moved"),
}


def of_reading(category, typ):
    """読解の指摘の分類を (種類, 型) にする。型が一覧に無ければ、種類の最初の型ではなく 'other' とする"""
    if (category, typ) in READING_TYPES:
        return READING_TYPES[(category, typ)]
    return (category if category in FAMILIES else "other", "other")


def of_main(cls, stale):
    fam, kind = MAIN_CLASSES[cls]
    if stale and fam == "reference":
        kind = "repealed_or_moved"
    return fam, kind


def of_pilot(check, kind=None):
    return PILOT_CHECKS.get((check, kind)) or PILOT_CHECKS[check]
