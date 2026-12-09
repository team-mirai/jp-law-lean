"""系統の定義を拾い、適用範囲を区分の集合に読み、定義どうし・定義と用語の使い方を突き合わせる。

    python3 py/pilot/defs.py appi

拾う定義の形 (form):
- toha:   「（この法律|この章、第六章及び第七章|前項 …）において「X」とは、…をいう」
- ika:    「…（…。[以下][この章において][単に]「X」という。）」「…と総称する。）」  (略称・言い換え。「以下」の無い
          「（第四十一条第一項において「X」という。）」も拾う)
- inline: 「X（…をいう。[以下][この条において]同じ。）」     (用語に「」が付かない形)
- limit:  「X（…に限る／を除く／を含む。[以下][この章において]同じ。）」 (既にある用語の縮小・拡張)
- other:  「X（…当該職員。[以下][この条において]同じ。）」 (上の四つ以外で終わる括弧書。既にある用語の言い換え)
- kakugo: 「次の各号に掲げる用語の意義は、当該各号に定めるところによる」の各号「X　…」
- bare:   「第三条第二号の一般国道（以下「国道」という。）とは、…をいう」「X とは、」(「」の無い用語。文の始めにあるか、
          文の始めの「第K条…の」に続くもの。「前項の承認とは」「AとBとは」は拾わない)

同じ用語に括弧書が続けて付く形 (「外国（…をいう。…）（…を除く。…）」) は、一つの定義として本文をつなぐ。
inline・limit の用語は、括弧の直前の名詞句のうち、漢字・片仮名と「の」「における」からなる語の切れ目で始まる形から、
系統の別の定義の用語か、同じ法令の他の箇所で使われている最長のものを採る (「開示の実施の方法」「行政機関の長」)。

適用範囲は区分 (units.json の番号) の集合に読む。「以下」で始まる形は、定義のある区分から先だけ。
「以下」の無い形は、範囲の句の区分と定義のある区分。「…を除き、以下」は差集合。
規則が「法において使用する用語の例による」と定めるときは、法の法令全体の定義の範囲に規則の全区分を加える。
突き合わせ (米国版 lean-us-law の tools/defs.py に倣い、その撤回例から学んだ点を足す):
- conflict: 同じ法令の同じ用語で、範囲が交わり、本文が異なる組。片方の範囲が他方を含むときは
  狭いほうが優先するのが通例なので候補にせず nested に記録する (米国版は包含も候補にし、のちに 66 件を撤回した)
- cycle:    定義の文に、その位置で有効な別の用語が現れること、または定義の文の参照 (「次条各号」) が指す区分に
          別の用語が現れることを辺として、閉路を探す (cycles.py。米国版には無い)
- leak:     範囲を限った造語の用語が、同じ法令の範囲外で、それを覆う定義なしに使われている (米国版には無い)
出力は data/pilot/<系統>/defs.json。候補は checks.py が mech.json に入れ、二次読解にかける。
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import family as F  # noqa: E402

K = "[一二三四五六七八九十百千〇]+"
KN = {c: i for i, c in enumerate("〇一二三四五六七八九")}
OWN = ("この法律", "この政令", "この規則", "この命令", "この府令", "この省令")
TOHA_RE = re.compile(r"(?:^|。)([^。「」]{0,80}?)「([^」]{1,40})」とは、")
IKA_RE = re.compile(r"「([^「」（）]{1,40})」(という|と総称する)")
# 範囲の句。「以下この条及び次条（第三十一条第三項において読み替えて準用する場合を含む。）において」のように
# 括弧書を一つ含むものも拾う
SCOPE = r"((?:[^（）「」。]|（[^（）「」]*）){0,120}?)"
TAIL_RE = re.compile(r"(をいう|に限る|を除く|を含む|)。" + SCOPE + r"同じ。?）")
SEG_RE = re.compile(r"(?:([^「」（）。]+?)を除き、)?(以下)?(?:((?:[^「」（）。]|（[^（）「」]*）)*?)において)?(単に)?")
REF_TERM_RE = re.compile(r"(?:法|令|規則)?第" + "[一二三四五六七八九十百千〇]+" + r"(?:条|項|号|章|節|款|目)")
KAKUGO_RE = re.compile(r"次の各号に掲げる用語の意義は")
# 「」の無い定義: 文の始めか、参照 (条・項・号で終わる) の「の」に続く用語、括弧書 (一重の入れ子まで)、「とは、」
BARE_RE = re.compile(r"(?:^|(?<=。))((?:第[一二三四五六七八九十百千〇第条項号の]*?[条項号]の)?)([一-鿿々ァ-ヶー・]{2,20}?)"
                     r"(（(?:[^（）]|（[^（）]*）)*）)?とは、")
TERM_CHARS = r"[一-龥々〆ヵヶァ-ヴー・]"
WORD = r"[一-鿿々〆ヵヶァ-ヴー・]"
CAND_RE = re.compile(WORD + r"(?:" + WORD + r"|の|における)*")
NOT_START = ("当該", "その", "同", "前", "次", "この", "これ", "それ", "各")
BORROW_RE = re.compile(r"この(?:規則|政令|命令|省令|府令)において使用する用語は、(.+?)(?:（[^（）]*）)?において使用する用語の例による")


def kanji_num(s):
    """漢数字 → 整数 (百・十の位取りに対応)"""
    total, cur = 0, 0
    for c in s:
        if c in KN:
            cur = cur * 10 + KN[c]
        elif c == "十":
            total += (cur or 1) * 10
            cur = 0
        elif c == "百":
            total += (cur or 1) * 100
            cur = 0
        elif c == "千":
            total += (cur or 1) * 1000
            cur = 0
    return total + cur


def art_id(s):
    """「第二十三条の二」の「二十三条の二」の部分 → units の art の表記 (23_2)"""
    m = re.fullmatch(r"(" + K + r")条((?:の" + K + r")*)", s)
    if not m:
        return None
    parts = [kanji_num(m.group(1))] + [kanji_num(x) for x in re.findall(K, m.group(2))]
    return "_".join(map(str, parts))


def chap_no(struct):
    m = re.match(r"第(" + K + r")章", struct or "")
    return kanji_num(m.group(1)) if m else None


def quote_depth(s):
    d = 0
    for c in s:
        d = d + 1 if c == "「" else (max(d - 1, 0) if c == "」" else d)
    return d


def struct_prefix(struct, level):
    """構造の道筋 (「第五章… > 第四節… > 第一款…」) のうち、章・節・款の level 段目までの部分"""
    parts = struct.split(" > ") if struct else []
    return " > ".join(parts[:level])


def is_amend(u):
    """改正法令の附則 (系統の法令そのものではなく、改正した法令の一部)"""
    return u["scope"].startswith("suppl:")


class Law:
    """1 つの法令の区分の並び (条の順序・章・項の検索用)。附則は範囲 (scope) ごとに別のまとまりとして扱う"""

    def __init__(self, units, lid):
        self.units = units
        self.idx = [n for n, u in enumerate(units) if u["law"] == lid]
        self.main = [n for n in self.idx if units[n]["scope"] == "main"]
        self.own = [n for n in self.idx if not is_amend(units[n])]

    def block(self, scope):
        return [n for n in self.idx if self.units[n]["scope"] == scope]

    def arts(self, scope):
        out = []
        for n in self.block(scope):
            a = self.units[n]["art"]
            if not out or out[-1] != a:
                out.append(a)
        return out

    def chapter(self, k):
        return {n for n in self.main if chap_no(self.units[n]["struct"]) == k}

    def article(self, a, para=None, item=None, scope="main"):
        out = set()
        for n in self.block(scope):
            u = self.units[n]
            if u["art"] != a:
                continue
            if para is not None and u["para"] != str(para):
                continue
            if item is not None and u["item"] != str(item):
                continue
            out.add(n)
        return out

    def art_range(self, a, b, scope="main"):
        arts = self.arts(scope)
        if a not in arts or b not in arts:
            return None
        out = set()
        for x in arts[arts.index(a):arts.index(b) + 1]:
            out |= self.article(x, scope=scope)
        return out

    def next_art(self, a, step, scope="main"):
        arts = self.arts(scope)
        if a not in arts:
            return None
        i = arts.index(a) + step
        return arts[i] if 0 <= i < len(arts) else None


def parse_part(part, n, law):
    """適用範囲の句の 1 つ (「この章」「第六章から第八章まで」「第百七条第一項第二号」など) → 区分の集合。読めなければ None。
    附則の中では、「この条」「次条」「附則第十条」は同じ附則の中の条。改正法令の附則の「この法律」はその附則だけ"""
    units = law.units
    u = units[n]
    sc = u["scope"]
    part = part.strip()
    m = re.fullmatch(r"(.+?)において読み替えて準用する.+", part)
    if m:
        return parse_part(m.group(1), n, law)
    m = re.fullmatch(r"(.+号)[イロハニホヘトチリヌルヲワカヨタレソツネナラムウヰノオクヤマケフコエテアサキユメミシヱヒモセス]", part)
    if m:
        return parse_part(m.group(1), n, law)  # 号の細分 (イ・ロ) は号の区分として扱う
    m = re.fullmatch(r"第(" + K + r")項(?:第(" + K + r")号)?", part)
    if m:
        return law.article(u["art"], kanji_num(m.group(1)), kanji_num(m.group(2)) if m.group(2) else None, scope=sc) or None
    m = re.fullmatch(r"第(" + K + r")号", part)
    if m and u["item"]:
        return law.article(u["art"], u["para"], kanji_num(m.group(1)), scope=sc) or None
    if part in ("次号", "前号") and u["item"] and u["item"].isdigit():
        return law.article(u["art"], u["para"], int(u["item"]) + (1 if part == "次号" else -1), scope=sc) or None
    m = re.fullmatch(r"第(" + K + r"条(?:の" + K + r")*)第(" + K + r")項から第(" + K + r")項まで", part)
    if m and not is_amend(u):
        out = set()
        for pn in range(kanji_num(m.group(2)), kanji_num(m.group(3)) + 1):
            out |= law.article(art_id(m.group(1)), pn, scope="main")
        return out or None
    if part in OWN:
        return set(law.block(sc)) if is_amend(u) else set(law.own)
    if part in ("この章", "次章", "前章"):
        k = chap_no(u["struct"])
        if k is None:
            return set(law.main) if part == "この章" else None
        return law.chapter(k + {"この章": 0, "次章": 1, "前章": -1}[part]) or None
    if part in ("この節", "この款", "この目"):
        lv = {"この節": 2, "この款": 3, "この目": 4}[part]
        pre = struct_prefix(u["struct"], lv)
        return {m for m in law.main if struct_prefix(units[m]["struct"], lv) == pre}
    m = re.fullmatch(r"第(" + K + r")(節|款)", part)
    if m:
        lv = {"節": 2, "款": 3}[m.group(2)]
        pre = struct_prefix(u["struct"], lv - 1)
        want = kanji_num(m.group(1))
        out = set()
        for x in law.main:
            parts = units[x]["struct"].split(" > ")
            if struct_prefix(units[x]["struct"], lv - 1) == pre and len(parts) >= lv:
                mm = re.match(r"第(" + K + r")" + m.group(2), parts[lv - 1])
                if mm and kanji_num(mm.group(1)) == want:
                    out.add(x)
        return out or None
    if part in ("この条", "本条"):
        return law.article(u["art"], scope=sc)
    if part in ("この項", "本項"):
        return law.article(u["art"], u["para"], scope=sc)
    if part == "この号":
        return law.article(u["art"], u["para"], u["item"], scope=sc)
    if part in ("前項", "次項"):
        if not str(u["para"] or "").isdigit():  # 別表の区分には項の番号が無い (範囲を読めない句として扱う)
            return None
        p = int(u["para"]) + (-1 if part == "前項" else 1)
        return law.article(u["art"], p, scope=sc) or None
    m = re.fullmatch(r"(附則)?第(" + K + r"条(?:の" + K + r")*)から第(" + K + r"条(?:の" + K + r")*)まで", part)
    if m:
        bs = sc if (m.group(1) or sc != "main") else "main"
        return law.art_range(art_id(m.group(2)), art_id(m.group(3)), bs)
    m = re.fullmatch(r"附則第(" + K + r"条(?:の" + K + r")*)(?:第(" + K + r")項)?(?:第(" + K + r")号)?", part)
    if m and sc != "main":
        p = kanji_num(m.group(2)) if m.group(2) else None
        i = kanji_num(m.group(3)) if m.group(3) else None
        return law.article(art_id(m.group(1)), p, i, scope=sc) or None
    m = re.fullmatch(r"第(" + K + r")章から第(" + K + r")章まで", part)
    if m:
        out = set()
        for k in range(kanji_num(m.group(1)), kanji_num(m.group(2)) + 1):
            out |= law.chapter(k)
        return out
    m = re.fullmatch(r"第(" + K + r")章", part)
    if m:
        return law.chapter(kanji_num(m.group(1)))
    m = re.fullmatch(r"(?:第(" + K + r"条(?:の" + K + r")*)|(次条|前条))(?:第(" + K + r")項)?(?:第(" + K + r")号)?", part)
    if m:
        if m.group(1) and is_amend(u):
            return set()  # 改正法令の附則の「第十条」は改正法令の本則 (系統の外)
        bs = sc if m.group(2) else "main"
        a = art_id(m.group(1)) if m.group(1) else law.next_art(u["art"], 1 if m.group(2) == "次条" else -1, sc)
        if a is None:
            return None
        p = kanji_num(m.group(3)) if m.group(3) else None
        i = kanji_num(m.group(4)) if m.group(4) else None
        return law.article(a, p, i, scope=bs) or None
    m = re.fullmatch(r"(前項|次項)(?:第(" + K + r")号)", part)
    if m:
        p = int(u["para"]) + (-1 if m.group(1) == "前項" else 1)
        return law.article(u["art"], p, kanji_num(m.group(2)), scope=sc) or None
    return None


LAST = {}  # (区分, 号|項) → 同じ区分で直前に読んだ号・項の範囲 (「同号」「同項」の先行詞)


def parse_scope(phrase, n, law):
    """適用範囲の句全体 → (区分の集合, 読めなかった部分のリスト)。句は「、」「及び」「並びに」で並べたもの。
    「同号」「同項」は、同じ区分で直前に読んだ範囲の句の号・項"""
    phrase = re.sub(r"において$", "", phrase.strip())
    parts = [p for p in re.split(r"、|及び|並びに", phrase) if p]
    out, bad = set(), []
    ctx_art = ctx_para = None  # 直前に書かれた条 (と項)。「第五十四条第二項、第六項」の「第六項」は第五十四条の項
    for p in parts:
        ma = re.match(r"((?:法|令)?第" + K + r"条(?:の" + K + r")*)(第" + K + r"項)?", p)
        if ma:
            ctx_art, ctx_para = ma.group(1), (ma.group(1) + ma.group(2) if ma.group(2) else None)
        elif ctx_art and re.match(r"第" + K + r"項", p):
            p = ctx_art + p
        elif ctx_art and re.match(r"第" + K + r"号", p):
            p = (ctx_para or ctx_art) + p
        if p in ("同号", "同項"):
            s = LAST.get((n, p[1]))
        else:
            s = parse_part(p, n, law)
            if s is not None:
                for lv in ("号", "項"):
                    if p.endswith(lv):
                        LAST[(n, lv)] = s
        if s is None:
            bad.append(p)
        else:
            out |= s
    return out, bad


def enclosing_paren(t, i):
    """t[i] を囲む「（」の位置。無ければ None"""
    d = 0
    for j in range(i - 1, -1, -1):
        if t[j] == "）":
            d += 1
        elif t[j] == "（":
            if d == 0:
                return j
            d -= 1
    return None


CONJ = ("又は", "若しくは", "及び", "並びに")


def phrase_before(t, j, limit=1000):
    """t[j] の直前の名詞句 (句読点・括弧・「」の後から)。括弧書は飛ばして含める。
    「、」の前の区切りが名詞で終わる (漢字・片仮名・「）」・「い」(漏えい・取扱い)・「もの」) なら、列挙の一部として遡って含める。
    「、又は取得した文書」のように今の句が接続の語で始まるときは、前の区切りが用言で終わっても含める"""
    k = _phrase_start(t, j, limit)
    cut = _clause_cut(t[k:j])
    if cut is not None:
        # 「開示請求に係る保有個人情報に次の各号に掲げる情報」: 句の中の主語・連用の語の後から始める
        return t[k + cut:j]
    while k > 1 and t[k - 1] == "、":
        k2 = _phrase_start(t, k - 1, limit)
        seg = t[k2:k - 1]
        if not seg:
            break
        nounish = bool(re.fullmatch(WORD, seg[-1])) or seg[-1] in "）い" or seg.endswith("もの")
        if not (nounish or t[k:j].startswith(CONJ)):
            break
        # 「保有個人情報に国、…以外の者」: 前の区切りの最後の助詞の後に用言が無ければ、助詞の後から始める
        cut = _after_last_particle(seg)
        if cut is not None:
            k = k2 + cut
            break
        k = k2
    return t[k:j]


CUT_AFTER = ("に対して", "ければ")


def _clause_cut(seg):
    """句の中で、主語や連用の語 (「…が」「…に」「…に対して」「…ければ」。「…の規定により」は連体修飾の中にあることが多いので切らない) が終わり、名詞句が始まる最後の位置。
    助詞 (が・は・を・に) は語の直後にあり、続く漢字・片仮名の語の後が平仮名 (用言の活用) でないときだけ切れ目とみる
    (「保有個人情報に次の各号に掲げる情報」の「情報に」は切れ目、「各号に掲げる」の「に」は連体修飾の中)"""
    d, last = 0, None
    for i, c in enumerate(seg):
        if c == "（":
            d += 1
            continue
        if c == "）":
            d = max(d - 1, 0)
            continue
        if d:
            continue
        end = None
        for w in CUT_AFTER:
            if seg.startswith(w, i):
                end = i + len(w)
        if end is None and c in "がはをに" and i > 0 and (re.fullmatch(WORD, seg[i - 1]) or seg[i - 1] == "）") \
                and not (seg[i - 1:i + 1] == "又は" or seg[i - 2:i + 1] == "並びに"):
            m = re.match(WORD + "+", seg[i + 1:])
            if m:
                after = seg[i + 1 + m.end():i + 2 + m.end()]
                if not after or not re.fullmatch(r"[ぁ-ゖ]", after) or after == "の" or seg.startswith("その他", i + 1 + m.end()):
                    end = i + 1
        if end is not None and end < len(seg) and re.fullmatch(WORD, seg[end]):
            last = end
    return last


def _after_last_particle(seg):
    """seg の括弧の外で、語の直後にある最後の助詞 (に・を・が・は・で・と・へ・も) の次の位置。
    その後ろに平仮名 (「の」と接続の語を除く) があれば、助詞は連体修飾の中にあるとみて None"""
    d, last = 0, None
    for i, c in enumerate(seg):
        if c == "（":
            d += 1
        elif c == "）":
            d = max(d - 1, 0)
        elif d == 0 and c in "にをがはでとへも" and i > 0 and (re.fullmatch(WORD, seg[i - 1]) or seg[i - 1] == "）"):
            if not (seg[i - 1:i + 1] == "又は" or seg[i - 2:i + 1] == "並びに"):
                last = i
    if last is None:
        return None
    tail = re.sub(r"（[^（）]*）", "", seg[last + 1:])
    for w in CONJ + ("の",):
        tail = tail.replace(w, "")
    return None if re.search(r"[ぁ-ゖ]", tail) else last + 1


def _phrase_start(t, j, limit):
    k, d = j, 0
    while k > 0 and j - k < limit:
        c = t[k - 1]
        if c == "）":
            d += 1
        elif c == "（":
            if d == 0:
                break
            d -= 1
        elif d == 0 and c in "、。「」　":
            break  # 「　」は号の見出しと本文の切れ目
        k -= 1
    if d > 0:
        # 上限で括弧書の途中に止まったときは、その括弧書の後から始める
        while k < j and d > 0:
            if t[k] == "（":
                d += 1
            elif t[k] == "）":
                d -= 1
            k += 1
    return k


def term_before(t, j):
    """t[j] の直前の造語らしい語 (漢字・片仮名の連なり)"""
    m = re.search(TERM_CHARS + r"{2,30}$", t[:j])
    return m.group(0) if m else None


def term_candidates(t, j):
    """t[j] (括弧) の直前の名詞句のうち、語の切れ目で始まり、漢字・片仮名と「の」「における」からなる形 (長い順)"""
    k = _phrase_start(t, j, 40)
    ph = t[k:j]
    out = []
    for i in range(len(ph)):
        if i > 0 and re.fullmatch(WORD, ph[i - 1]) and not t[:k + i].endswith("その他"):
            continue  # 「その他道路（…）」の「道路」は、「その他」の直後を語の切れ目とする
        c = ph[i:]
        if t[:k + i + 1].endswith("その他"):
            continue  # 「その他の記述等」の「他の記述等」は語ではない
        if (CAND_RE.fullmatch(c) and len(c) >= 2 and not c.startswith(NOT_START) and re.fullmatch(r"[一-鿿々ァ-ー]", c[0])
                and not REF_TERM_RE.match(c)):
            out.append(c)
    return out


def choose_term(t, j, known, law_text):
    """inline・limit の用語: 系統の別の定義の用語か、同じ法令の他の箇所でも使われている最長の候補"""
    cands = term_candidates(t, j)
    for c in cands:
        if c in known:
            return c
    for c in cands:
        if law_text.count(c) >= 2:
            return c
    return term_before(t, j)


def read_seg(seg):
    """範囲の句 (「以下この章において」「次号において」「次章…を除き、以下」) → (除く句, 以下か, 範囲の句, 単に)。読めなければ None"""
    m = SEG_RE.fullmatch(seg)
    if not m or not (m.group(2) or m.group(3) is not None):
        return None
    return m.group(1) or "", bool(m.group(2)), m.group(3) or "", bool(m.group(4))


def top_level_split(inner):
    """括弧書の中身を、「」と括弧の外の最後の「。」で分ける (本文, 範囲の句)"""
    d = q = 0
    last = -1
    for i, c in enumerate(inner):
        if c == "「":
            q += 1
        elif c == "」":
            q = max(q - 1, 0)
        elif q == 0 and c == "（":
            d += 1
        elif q == 0 and c == "）":
            d = max(d - 1, 0)
        elif q == 0 and d == 0 and c == "。":
            last = i
    return (inner[:last], inner[last + 1:]) if last >= 0 else ("", inner)


def matching_open(t, e):
    """t[e] の「）」に対応する「（」の位置 (「」の中は数えない)"""
    return enclosing_paren(t, e)


def extract(units, lids):
    defs, unparsed, ref_ext = [], [], []
    laws = {lid: Law(units, lid) for lid in lids}
    law_text = {lid: "\n".join(units[n]["text"] for n in laws[lid].idx) for lid in lids}
    # 「」付きの定義の用語 (inline・limit の用語の候補を選ぶのに使う)
    known = set()
    for u in units:
        known |= {m.group(2) for m in TOHA_RE.finditer(u["text"])}
        known |= {m.group(1) for m in IKA_RE.finditer(u["text"])}
    for n, u in enumerate(units):
        t = u["text"]
        law = laws[u["law"]]
        if not t:
            continue

        def scope_of(excl, from_here, scope_text):
            nested = re.findall(r"（[^（）]*）", scope_text)
            if nested:
                # 範囲の句の中の括弧書 (「…において読み替えて準用する場合を含む。」) は読まず、読めなかった部分に記録する
                scope_text = re.sub(r"（[^（）]*）", "", scope_text)
            if scope_text:
                sc, bad = parse_scope(scope_text, n, law)
            else:
                sc, bad = (set(law.block(u["scope"])) if is_amend(u) else set(law.own)), []
            if from_here:
                sc = {m for m in sc if m >= n}
            elif scope_text:
                sc = sc | {n}
            if excl:
                ex, bad2 = parse_scope(excl, n, law)
                sc -= ex
                bad += bad2
            return sc, bad + nested

        def add(form, term, off, body, seg, extra=None):
            if quote_depth(t[:off]) != 0:
                return None  # 読み替え規定の「」の中などの定義は、他の法令の文言
            excl, from_here, scope_text = seg
            sc, bad = scope_of(excl, from_here, scope_text)
            label = (excl + "を除き、" if excl else "") + ("以下" if from_here else "") + scope_text
            if bad:
                unparsed.append({"u": n, "term": term, "scope_text": label, "unparsed": bad})
            x = {"law": u["law"], "u": n, "off": off, "term": term, "form": form, "body": body,
                 "scope_text": label, "scope": sorted(sc), "partial": bool(bad)}
            x.update(extra or {})
            defs.append(x)
            return x

        for m in TOHA_RE.finditer(t):
            pre, term = m.group(1), m.group(2)
            off = m.start(2) - 1
            sm = re.search(r"((?:この|第|前|次)[^「」。]*?)において", pre)
            scope_text = sm.group(1) if sm else ""
            if not sm:
                pm = re.match(r"(前項|次項|第" + K + r"条[^「」。]*?|前条|次条)(?:第" + K + r"号)?(?:の|に規定する)$", pre.strip())
                scope_text = re.sub(r"(?:の|に規定する)$", "", pre.strip()) if pm else ""
                if not pm and pre.strip():
                    unparsed.append({"u": n, "term": term, "scope_text": pre, "unparsed": [pre]})
            body = t[m.end():]
            add("toha", term, off, body, ("", False, scope_text))
        for m in BARE_RE.finditer(t):
            # 「」の無い「第三条第二号の一般国道（以下「国道」という。）とは、」「市町村道とは、」(文の始め)
            term, prefix = m.group(2), m.group(1)
            off = m.start(2)
            if (not prefix and term[0] in "〇一二三四五六七八九十百千") or term.startswith(NOT_START) or quote_depth(t[:off]) != 0:
                # 文の始めの漢数字は号の番号 (別表の備考「二　所在地とは、…」)
                continue
            e = m.end() - 3
            if prefix and not re.fullmatch(r"第" + K + r"条(?:の" + K + r")*(?:第" + K + r"項)?(?:第" + K + r"号(?:の" + K + r")*)?の", prefix):
                continue  # 文の始めの参照が「第K条…の」の形でないもの (「前項の承認とは」など) は拾わない
            add("bare", term, off, t[e + 3:], ("", False, ""), {"e": e, "prefix": prefix})
        for m in IKA_RE.finditer(t):
            term = m.group(1)
            p = enclosing_paren(t, m.start())
            if p is None:
                continue
            pre, seg = top_level_split(t[p + 1:m.start()])
            rs = read_seg(seg)
            if rs is None:
                if seg.strip():
                    unparsed.append({"u": n, "term": term, "scope_text": seg, "unparsed": [seg], "form": "ika"})
                continue
            excl, from_here, scope_text, _ = rs
            base = phrase_before(t, p)
            if term.endswith("等") and len(term) >= 3 and re.sub(r"（[^（）]*）", "", base).endswith(term[:-1]):
                # 「…届出書及び当該届出書に記載すべき事項を記録した光ディスク（…を含む。以下「光ディスク等」という。）」:
                # 用語が「<主語の名詞>等」のときは、その名詞からを本文とする
                base = term[:-1]
            body = base + ("（" + pre + "）" if pre else "")
            add("ika", term, m.start(1) - 1, body, (excl, from_here, scope_text))
        by_paren = {}  # 括弧書の開き括弧の位置 → その括弧書で定義した定義 (続く括弧書をつなぐため)
        seen_close = set()  # 範囲の語で終わる括弧書として読んだ閉じ括弧の位置
        for m in TAIL_RE.finditer(t):
            e = m.end() - 1
            seen_close.add(e)
            p = enclosing_paren(t, m.start())
            if quote_depth(t[:m.start()]) != 0:
                continue
            if p is None or not paren_ok_(t[p + 1:e]):
                unparsed.append({"u": n, "term": None, "scope_text": m.group(2), "unparsed": [t[max(0, m.start() - 20):e + 1]],
                                 "form": "unmatched"})
                continue
            rs = read_seg(m.group(2))
            if rs is None:
                unparsed.append({"u": n, "term": None, "scope_text": m.group(2), "unparsed": [m.group(2)], "form": "unmatched"})
                continue
            excl, from_here, scope_text, _ = rs
            form = {"をいう": "inline", "": "other"}.get(m.group(1), "limit")
            inner = t[p + 1:m.start()]
            if p > 0 and t[p - 1] == "）":
                q = enclosing_paren(t, p - 1)
                prev = by_paren.get(q)
                if prev is not None:
                    # 「外国（…をいう。…）（…を除く。…）」: 前の括弧書の定義につなぐ
                    prev["body"] += "（" + inner + m.group(1) + "）"
                    prev.setdefault("more", []).append({"form": form, "scope_text": m.group(2)})
                    by_paren[p] = prev
                    continue
                unparsed.append({"u": n, "term": None, "scope_text": m.group(2), "unparsed": [t[max(0, p - 20):p]],
                                 "form": form})
                continue
            ph = t[_phrase_start(t, p, 40):p]
            if ((REF_TERM_RE.search(t[max(0, p - 12):p]) and re.search(r"(?:条|項|号|章|節|款|目|の[一二三四五六七八九十]+)$", t[:p]))
                    or re.fullmatch(r"(?:" + WORD + r"*法)?" + REF_TERM_RE.pattern + r"(?:第[一二三四五六七八九十百千〇]+(?:項|号))*(?:の"
                                    + WORD + "+)+", ph)
                    or t[:p].endswith(OWN)):
                # 「第三十三条第一項（同条第五項において準用する場合を含む。以下同じ。）」「第四十七条第一項の認定（…を含む。…）」
                # 「この法律（…にあっては、当該規定。以下この条において同じ。）」は参照の範囲の言い換えで、用語の定義ではない
                ref_ext.append({"u": n, "off": p, "scope_text": m.group(2)})
                continue
            term = choose_term(t, p, known, law_text[u["law"]])
            if not term:
                unparsed.append({"u": n, "term": None, "scope_text": m.group(2), "unparsed": [t[max(0, p - 20):p]],
                                 "form": form})
                continue
            body = (term + "（" + inner + m.group(1) + "）") if form in ("limit", "other") else inner + "をいう"
            x = add(form, term, p - len(term), body, (excl, from_here, scope_text), {"e": e, "m": m.start() if not m.group(1) else m.start(1)})
            if x is not None:
                by_paren[p] = x
        for mm in re.finditer(r"同じ。?）", t):
            if mm.end() - 1 not in seen_close and quote_depth(t[:mm.start()]) == 0:
                # 範囲の句が長い・括弧書を二つ以上含むなど、拾えなかった「…同じ。）」
                unparsed.append({"u": n, "term": None, "scope_text": None, "unparsed": [t[max(0, mm.start() - 40):mm.end()]],
                                 "form": "unmatched"})
        if KAKUGO_RE.search(t):
            pre = t[:KAKUGO_RE.search(t).start()]
            sm = re.search(r"((?:この|第)[^「」。]*?)において", pre)
            scope_text = sm.group(1) if sm else ""
            for k in range(n + 1, len(units)):
                v = units[k]
                if v["law"] != u["law"] or v["art"] != u["art"] or v["para"] != u["para"] or not v["item"]:
                    break
                if v["sub"]:
                    continue
                parts = v["text"].split("　", 1)
                if len(parts) == 2 and 1 <= len(parts[0]) <= 40:
                    sc, bad = parse_scope(scope_text, n, law) if scope_text else (set(law.own), [])
                    defs.append({"law": u["law"], "u": k, "off": 0, "term": parts[0], "form": "kakugo", "body": parts[1],
                                 "scope_text": scope_text, "scope": sorted(sc), "partial": bool(bad), "e": n})
    extract.ref_ext = ref_ext  # 参照の範囲の言い換え (定義ではない)。main が件数を出す
    return defs, unparsed


def paren_ok_(s):
    d = q = 0
    for c in s:
        if c == "「":
            q += 1
        elif c == "」":
            if q == 0:
                return False
            q -= 1
        elif q > 0:
            continue
        elif c == "（":
            d += 1
        elif c == "）":
            if d == 0:
                return False
            d -= 1
    return d == 0 and q == 0


def borrowing(units, lids):
    """「この規則において使用する用語は、<親法令>において使用する用語の例による」 → {子法令: 親法令}"""
    titles = F.titles()
    by_title = {titles.get(lid): lid for lid in lids}
    out = {}
    for u in units:
        m = BORROW_RE.search(u["text"])
        if m and m.group(1) in by_title and by_title[m.group(1)] != u["law"]:
            out[u["law"]] = by_title[m.group(1)]
    return out


def apply_borrowing(defs, units, lids):
    """親法令の法令全体の定義の範囲に、子法令の全区分 (改正法令の附則を除く) を加える"""
    bor = borrowing(units, lids)
    laws = {lid: Law(units, lid) for lid in lids}
    for child, parent in bor.items():
        whole = set(laws[parent].own)
        add = sorted(laws[child].own)
        for x in defs:
            if x["law"] == parent and set(x["scope"]) >= whole:
                x["scope"] = sorted(set(x["scope"]) | set(add))
                x["borrowed_by"] = child
    return bor


def norm_body(s):
    return re.sub(r"\s", "", s)


def terms_in(text, terms):
    """text の「」の外に現れる用語 (各位置で最長一致)。(位置, 用語) のリスト"""
    out, i, d = [], 0, 0
    by_first = {}
    for x in terms:
        by_first.setdefault(x[0], []).append(x)
    for v in by_first.values():
        v.sort(key=len, reverse=True)
    while i < len(text):
        c = text[i]
        if d == 0 and c in by_first:
            hit = next((x for x in by_first[c] if text.startswith(x, i)), None)
            if hit:
                out.append((i, hit))
                i += len(hit)
                continue
        d = d + 1 if c == "「" else (max(d - 1, 0) if c == "」" else d)
        i += 1
    return out


def compare(defs, units, bor=None, names=None):
    bor = bor or {}
    root = lambda lid: bor.get(lid, lid)  # noqa: E731
    by = {}
    for i, x in enumerate(defs):
        by.setdefault((root(x["law"]), x["term"]), []).append(i)
    conflicts, nested = [], []
    for (lid, term), ix in by.items():
        for a in range(len(ix)):
            for b in range(a + 1, len(ix)):
                A, B = defs[ix[a]], defs[ix[b]]
                if norm_body(A["body"]) == norm_body(B["body"]):
                    continue
                sa, sb = set(A["scope"]), set(B["scope"])
                inter = sa & sb
                if not inter:
                    continue
                rec = {"law": lid, "term": term, "defs": [ix[a], ix[b]], "overlap": len(inter),
                       "overlap_lo": min(inter), "overlap_hi": max(inter)}
                if sa < sb or sb < sa:
                    rec["narrower"] = ix[a] if len(sa) < len(sb) else ix[b]
                    nested.append(rec)
                else:
                    conflicts.append(rec)
    # 位置ごとに有効な定義
    covering = {}
    for i, x in enumerate(defs):
        for m in x["scope"]:
            covering.setdefault((units[m]["law"], m), {}).setdefault(x["term"], []).append(i)
    terms_by_law = {}
    for x in defs:
        terms_by_law.setdefault(x["law"], set()).add(x["term"])
    # 閉路: 定義の文に、その位置で有効な別の用語が現れるか、定義の文の参照が指す区分に現れる (cycles.py)
    import cycles as CY
    import gen_lean as G
    cycles, _, _ = CY.find(defs, units, covering, G.defn_ok, names, F.titles())
    # 範囲外の使用
    leaks = []
    for lid, terms in terms_by_law.items():
        for n, u in enumerate(units):
            if u["law"] != lid or not u["text"] or is_amend(u):
                continue
            cov = covering.get((lid, n), {})
            for pos, tm in terms_in(u["text"], terms):
                if tm in cov:
                    continue
                ds = [i for i in by[(root(lid), tm)] if defs[i]["law"] == lid]
                if not coined(tm, [defs[i] for i in ds]):
                    continue
                t = u["text"]
                before = t[max(0, pos - 6):pos]
                if before.endswith(("に規定する", "に定める", "にいう", "「")) or t.startswith(tm + "（", pos):
                    continue
                if any(defs[i]["u"] == n and defs[i]["off"] > pos for i in ds):
                    continue  # 同じ区分で、定義より前 (定義の文の中の前置き)
                leaks.append({"law": lid, "u": n, "off": pos, "term": tm, "defs": ds,
                              "ctx": t[max(0, pos - 30):pos + len(tm) + 30]})
    # 同じ用語・同じまとまり (章、附則) の使用は 1 つの候補にまとめる
    groups = {}
    for x in leaks:
        u = units[x["u"]]
        blk = u["scope"] if u["scope"] != "main" else (chap_no(u["struct"]) or 0)
        groups.setdefault((x["law"], x["term"], str(blk)), []).append(x)
    leak_groups = [{"law": k[0], "term": k[1], "block": k[2], "uses": v} for k, v in groups.items()]
    return conflicts, nested, cycles, leaks, leak_groups


def coined(term, ds):
    """一般語でなく、法令が作った語か (「」付きで定義され 4 字以上、か各号型)"""
    return len(term) >= 4 and any(d["form"] in ("toha", "ika", "kakugo") for d in ds)


PHRASE_CASES = [
    ("開示請求に係る保有個人情報に次の各号に掲げる情報", "次の各号に掲げる情報"),
    ("行政機関の長が第八十二条各項の決定", "第八十二条各項の決定"),
    ("本人に対して医師その他医療に関連する職務に従事する者", "医師その他医療に関連する職務に従事する者"),
    ("個人データの取扱いについてこの節の規定により個人情報取扱事業者が講ずべきこととされている措置に相当する措置",
     "個人データの取扱いについてこの節の規定により個人情報取扱事業者が講ずべきこととされている措置に相当する措置"),
    ("要配慮個人情報が含まれる個人データ（甲を除く。）の漏えい、滅失若しくは毀損", "要配慮個人情報が含まれる個人データ（甲を除く。）の漏えい、滅失若しくは毀損"),
    ("開示請求に係る保有個人情報に国、独立行政法人等及び開示請求者以外の者", "国、独立行政法人等及び開示請求者以外の者"),
    ("地方公共団体の機関　医療法第一条の五第一項に規定する病院", "医療法第一条の五第一項に規定する病院"),
]


def selftest():
    for src, want in PHRASE_CASES:
        got = phrase_before(src + "（", len(src))
        assert got == want, ("本文の切り出し", src, got)
    """抽出器の試験。各号型は系統に無いため、行政手続法 (平成五年法律第八十八号) 第二条で試す。
    分析の範囲は広げず、抽出の形が拾えるかだけを見る"""
    import units as U
    lid = json.loads((F.DATA / "index.json").read_text())["titles"]["行政手続法"]
    us = U.law_units(lid)
    defs, _ = extract(us, [lid])
    kak = [x["term"] for x in defs if x["form"] == "kakugo" and us[x["u"]]["art"] == "2"]
    want = ["法令", "処分", "申請", "不利益処分", "行政機関", "行政指導", "届出", "命令等"]
    missing = [w for w in want if w not in kak]
    assert not missing, ("各号型の取りこぼし", missing, kak)
    assert all(len(x["scope"]) == len([n for n, u in enumerate(us) if not is_amend(u)]) for x in defs
               if x["form"] == "kakugo" and us[x["u"]]["art"] == "2"), "「この法律において」の範囲"
    ika = {x["term"] for x in defs if x["form"] == "ika" and us[x["u"]]["art"] == "2"}
    assert {"規則", "許認可等"} <= ika, ika
    print("selftest ok: 各号型", len(kak), "件", kak, " 号の中の略称", sorted(ika))


def main():
    if "--selftest" in sys.argv:
        return selftest()
    fam = F.arg_family()
    d = F.out_dir(fam)
    units = json.loads((d / "units.json").read_text())
    defs, unparsed = extract(units, F.members(fam))
    bor = apply_borrowing(defs, units, F.members(fam))
    lp = d / "lawrefs.json"
    names = json.loads(lp.read_text()).get("names", {}) if lp.exists() else {}
    conflicts, nested, cycles, leaks, leak_groups = compare(defs, units, bor, names)
    out = {"defs": defs, "unparsed": unparsed, "ref_extensions": extract.ref_ext, "conflicts": conflicts, "nested": nested, "cycles": cycles, "leaks": leaks,
           "leak_groups": leak_groups, "borrowing": bor}
    (d / "defs.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    from collections import Counter
    print("定義", len(defs), dict(Counter(x["form"] for x in defs)), "範囲を読めない句", len(unparsed),
          dict(Counter(x.get("form", "") for x in unparsed)), " 参照の範囲の言い換え (定義でない)", len(extract.ref_ext))
    print("食い違う定義 (範囲が交わり包含でない)", len(conflicts), " 包含 (狭いほうが優先)", len(nested),
          " 閉路", len(cycles), " 範囲外の使用", len(leaks), f"({len(leak_groups)} まとまり)")


if __name__ == "__main__":
    main()
