import collections
import functools
import glob
import hashlib
import itertools
import json
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from multiprocessing import Pool
from pathlib import Path

R = Path(__file__).resolve().parent.parent
D = R / "data"
sys.path.insert(0, str(R / "py"))
import finalize as F
from select_versions import CUTOFF

BASE = "1fa9993"
ZIP_SIZE = 276973430
ZIP_SHA256 = "4f8bcec405f4fe9611eeefcc91a6884d4f442a0172f6d435fdb4aae603c28d15"
C = collections.Counter
DOCS = {n: (R / n).read_text().splitlines() for n in ("README.md", "REPORT.md", "viz/index.html")}
results = []
hits = collections.defaultdict(list)


def J(p):
    return json.loads((D / p).read_text())


def git(*args):
    p = subprocess.run(["git", "-C", str(R), *args], capture_output=True, text=True)
    if p.returncode:
        sys.exit(f"git {' '.join(args)} failed. py/check_docs.py needs the git history up to commit {BASE}.\n{p.stderr}")
    return p.stdout


def at_base(p):
    return json.loads(git("show", f"{BASE}:data/{p}"))


def fmt(n):
    return f"{n:,}"


def need(doc, anchor, *texts, after=None):
    start = 0 if after is None else next(i for i, l in enumerate(DOCS[doc]) if after in l)
    ln = next((i for i, l in enumerate(DOCS[doc]) if i >= start and anchor in l), None)
    if ln is None:
        results.append(("NOTFOUND", doc, anchor, ""))
        return
    line = DOCS[doc][ln]
    for t in texts:
        if t in line:
            results.append(("OK", f"{doc}:{ln + 1}", t, ""))
            hits[(doc, ln)].append(t)
        else:
            results.append(("MISMATCH", f"{doc}:{ln + 1}", t, line.strip()[:240]))


def same(where, got, want):
    results.append(("OK" if got == want else "MISMATCH", where, str(want)[:200], "" if got == want else str(got)[:200]))


def cited(doc, anchor, text, source):
    need(doc, anchor, text)
    same(f"{text} in {source}", text in (R / source).read_text(), True)


def skip(what):
    results.append(("SKIP", what, "", ""))


def votes(folder):
    v = collections.defaultdict(dict)
    cost = 0.0
    for f in sorted((D / folder).glob("*_b*.json")):
        r = json.loads(f.read_text())
        cost += r["usage"].get("cost") or 0
        for i, x in r["results"].items():
            v[i][r["model"].split("/")[-1]] = x["verdict"]
    return v, cost


def nreal(v):
    return sum(x == "real_error" for x in v.values())


def bad(status):
    return sum(n for k, n in status.items() if k.startswith(("missing_", "deleted_")))


def est_cell(cls, e):
    if cls in F.CENSUS:
        return f"{e['est']}（全件判定）"
    if e["est"] == 0:
        return f"0（上限 約 {fmt(e['hi'])}）"
    return f"約 {e['est']}（{e['lo']}〜{e['hi']}）"


def dai_kind(r):
    pre = r["ctx"][:r["ctx"].find(r["raw"])]
    if pre.endswith("条の"):
        return "extra_jo"
    if re.search(r"第[一二三四五六七八九十百千]+の$", pre):
        return "missing_jo"
    return "missing_dai"


@functools.lru_cache(maxsize=1)
def lawnums():
    return json.loads((D / "index.json").read_text())["lawnums"]


def abbrev_conflicts(rel):
    import extract as E
    root = ET.parse(D / "xml" / rel).getroot()
    law_id = rel.split("_")[0]
    if root.find(".//MainProvision") is None:
        return []
    defs = collections.defaultdict(set)
    for m in E.ABBREV_RE.finditer(E.text_of(root.find("LawBody"))):
        ln = E.lawnum_from_text(m.group(1))
        if ln:
            defs[m.group(2)].add(lawnums().get(ln, "LN:" + ln))
    return [k for k, v in defs.items() if len(v - {law_id}) > 1]


def main():
    rs = J("final.json")
    fs = J("final_summary.json")
    vc = J("viz_cache.json")
    li = J("lean_index.json")
    bli = J("before_lean_index.json")
    bs = J("before_status.json")
    b_li, b_vc, b_fs, b_fut = at_base("lean_index.json"), at_base("viz_cache.json"), at_base("final_summary.json"), at_base("future_ok.json")
    st, kd, E = vc["status"], vc["kinds"], fs["estimates"]
    current = (D / "current.txt").read_text().split()
    ids = {name: {c["id"] for c in J(name)} for name in ("newcands.json", "newcands2.json", "newcands3.json")}
    rnd = {r["id"]: "n3" if r["id"] in ids["newcands3.json"] else "n2" if r["id"] in ids["newcands2.json"] else "n1" if r["id"] in ids["newcands.json"] else "sample" for r in rs}
    pool = [r for r in rs if r["in_pool"]]
    fin = [r for r in rs if r["final"]]
    stl = [r for r in rs if r["stale"]]
    n1 = [r for r in rs if rnd[r["id"]] == "n1"]
    n3 = [r for r in rs if rnd[r["id"]] == "n3"]
    left = [r for r in rs if not r["in_pool"]]
    sev = C(r["severity"] for r in fin)
    tot_est = sum(e["final"]["est"] for e in E.values())
    tot_stale = sum(e["stale"]["est"] for e in E.values())
    maj = lambda r: r["panel_real"] * 2 > r["panel_n"]

    same("final_summary.final", fs["final"], len(fin))
    same("final_summary.stale", fs["stale_in_spent_provision"], len(stl))
    same("final_summary.judged_in_pool", fs["judged_in_pool"], len(pool))
    same("final_summary.left_pool", fs["left_pool"], dict(C(r["cls"] for r in left)))
    same("left pool rows are neither error nor stale", sum(r["category"] in F.ERROR_LIKE for r in left), 0)

    lean_txt = "".join(Path(f).read_text() for f in sorted(glob.glob(str(R / "lean/JpLaw/Check/*.lean"))))
    lean_all = lean_txt + "".join(Path(f).read_text() for f in glob.glob(str(R / "lean/**/*.lean"), recursive=True) if "/Check/" not in f and "/.lake/" not in f)
    thm = C(m.group(1) for m in re.finditer(r"^theorem (refs_ok|alt_ok|fail|noante)_", lean_txt, re.M))
    # 期間 4: 実在の証明 (refs_ok・alt_ok、native_decide) は外し、JpLaw.Full.R* のカーネル検査の定理にした
    full_txt = "".join(Path(f).read_text() for f in sorted(glob.glob(str(R / "lean/JpLaw/Full/R*.lean"))))
    thm_names = set(re.findall(r"^theorem (\S+)", lean_txt + full_txt, re.M))
    pos_keys, pos_thms = sum(li["positive"].values()), len(li["positive"])
    alt_keys, alt_thms = sum(li["positive_alt"].values()), len(li["positive_alt"])
    neg, noante, nounp = len(li["negative"]), len(li["noante"]), len(li["noante_unproven"])
    same("theorems in lean/JpLaw/Check", (thm["refs_ok"], thm["alt_ok"], thm["fail"], thm["noante"]), (0, 0, neg, noante))
    k4 = J("lean4/index.json")
    full_thm = C(m.group(1) for m in re.finditer(r"^theorem (refs|alt)_\w+ : \w+\.all Ref\.checkTarget = true := by decide \+kernel$", full_txt, re.M))
    same("kernel theorems in lean/JpLaw/Full", (full_thm["refs"], full_thm["alt"]),
         (sum(t["kind"] == "main" for t in k4["theorems"]), sum(t["kind"] == "alt" for t in k4["theorems"])))
    same("kernel theorems cover lean_index positive", (k4["totals"]["main"], k4["totals"]["alt"], len(k4["unproven"]), k4["refs_in_theorems"]),
         (pos_keys, alt_keys, 0, pos_keys + alt_keys))
    same("no native_decide in lean/", len(re.findall(r"by native_decide", "".join(
        Path(f).read_text() for f in glob.glob(str(R / "lean/JpLaw/**/*.lean"), recursive=True)))), 0)
    same("axioms.json has no native axioms", J("lean4/axioms.json")["native"], [])
    same("final.json lean_thm names exist in lean/", [r["id"] for r in rs if r["lean_thm"] and r["lean_thm"] not in thm_names], [])
    n_sorry = len(re.findall(r"\bsorry\b", lean_all))
    n_data = len(glob.glob(str(R / "lean/JpLaw/Data/*.lean")))
    log = (D / "lean_build.log").read_text()
    jobs = re.findall(r"Build completed successfully \((\d+) jobs\)", log)
    real = float(re.search(r"^real ([\d.]+)", log, re.M).group(1))
    same("data/lean_build.log is a full build", len(re.findall(r"Built JpLaw\.(?:Check|Data)\.", log)) > 200 and "Built JpLaw.Basic" in log, True)
    unchecked = st["law_unresolved"] + st["law_not_in_force_dataset"] + st["pending_appdx"] + st["suppl_extract_skip"]
    date = f"{CUTOFF[:4]}-{CUTOFF[4:6]}-{CUTOFF[6:]}"

    for doc in ("README.md", "REPORT.md"):
        need(doc, "8,999", fmt(len(current)), date)
    need("README.md", "- 結果:", f"誤りは {len(fin)} 件", f"重い誤り {sev['strong']} 件、軽い書き誤り {sev['slip']} 件", f"別に {len(stl)} 件")
    size = sum((R / p).stat().st_size for p in git("ls-files", "data").split())
    need("README.md", "判定の結果と中間データ", f"約 {size / 1e6:.0f}MB")
    ver = J("verified.json")
    gone = [r for r in ver if r["id"] in F.GONE]
    n_new = sum(len(v) for v in ids.values())
    same("judged rows are the kept sample plus every new candidate", len(rs), len(ver) - len(gone) + n_new)
    need("README.md", "判定した候補", f"{len(rs)} 件", f"標本 {len(J('candidates.json'))} 件", f"うち {len(ver) - len(gone)} 件", f"候補 {n_new} 件")
    same("data/batches holds the sample", sorted(c["id"] for f in sorted((D / "batches").glob("*.json")) for c in json.loads(f.read_text())), sorted(c["id"] for c in J("candidates.json")))
    same("data/batches_new holds the round-1 candidates", sorted(c["id"] for f in sorted((D / "batches_new").glob("*.json")) for c in json.loads(f.read_text())), sorted(ids["newcands.json"]))
    mt = (R / "py/mutate_test.py").read_text()
    seed = re.search(r"random.seed[(](\d+)[)]", mt).group(1)
    trials = re.search(r"else (\d+)", mt).group(1)
    need("README.md", "乱数の種は", f"種は {seed}", f"{trials} 回")
    need("README.md", "`newcands.json`", f"{len(ids['newcands.json'])} 件と {len(ids['newcands2.json'])} 件", f"{len(ids['newcands3.json'])} 件")
    need("README.md", "`in_pool`", f"{len(left)} 件")
    need("README.md", "`newly_bad.json`", f"{len(J('newly_bad.json'))} 件")
    need("README.md", "`empty_before.json`", f"{fmt(len(J('fixcheck/empty_before.json')))} 法令")
    pb3 = J("fixcheck/pools_before_round3.json")
    same("pools_before_round3.json keys are distinct", len({tuple(k) for k in pb3}), len(pb3))
    pb3_cls = sorted({k[0] for k in pb3})
    same("pools_before_round3.json classes", pb3_cls, sorted(set(E) - {"LNIF", "STRUCT"}))
    need("README.md", "`pools_before_round3.json`", f"{len(pb3_cls)} クラスで {fmt(len(pb3))} 個")
    pb3_n = C(k[0] for k in pb3)
    same("pools_before_round3.json counts differ from the base populations", any(pb3_n[c] != b_fs["estimates"][c]["population"] for c in pb3_cls), True)
    need("README.md", "`seamA_newly_bad.json`", f"{len(J('fixcheck/seamA_newly_bad.json'))} 件", f"{len(J('fixcheck/seamA_no_longer_bad.json'))} 件")
    need("README.md", "`future_ok.json`", f"{len(J('future_ok.json'))} 件")
    need("README.md", "`mis_titles.json`", f"{len(J('mis_titles.json'))} 件")
    need("README.md", "`current.txt`", f"{fmt(len(current))} 件")
    need("README.md", "バイト", fmt(ZIP_SIZE), ZIP_SHA256, date)
    zp = next((Path(a) for a in sys.argv[1:] if a.endswith(".zip")), D / "dl" / "all_xml.zip")
    if zp.exists():
        same(f"{zp} size", zp.stat().st_size, ZIP_SIZE)
        same(f"{zp} sha256", hashlib.sha256(zp.read_bytes()).hexdigest(), ZIP_SHA256)
    else:
        skip("data/dl/all_xml.zip is absent")

    need("REPORT.md", "| 法令数 |", f"| {fmt(len(current))} |")
    need("REPORT.md", "| 抽出した参照", fmt(vc["refs_total"]))
    need("REPORT.md", "| 参照の定理（Lean）", f"{fmt(pos_keys)} キーを {fmt(pos_thms)} 定理に束ねた")
    need("REPORT.md", "| 別の読み方だけの証明 | ― |", f"| {fmt(alt_keys)} キーを {alt_thms} 定理に束ねた |")
    need("REPORT.md", "| 不存在・削除済みの定理 | ― |", f"| {fmt(neg)}（注4） |")
    need("REPORT.md", "| 先行条項なしの定理 | ― |", f"| {noante} |")
    need("REPORT.md", "| 確定した誤り |", f"字句の誤り {len(fin)} 件", f"候補 {len(rs)} 件を判定", f"残る {len(pool)} 件", f"点推定は約 {tot_est} 件")
    need("REPORT.md", "| 古い規定に残った参照 | ― |", f"| {len(stl)} 件", f"推定は約 {tot_stale} 件")
    need("REPORT.md", "- 注2:", f"約 {unchecked / 1e4:.1f} 万件")
    need("REPORT.md", "法令名を特定できない前置きが付いた参照（", fmt(st["law_unresolved"]))
    need("REPORT.md", "参照先の法令が現行データに無いもの（", fmt(st["law_not_in_force_dataset"]))
    need("REPORT.md", "別表への参照（", fmt(st["pending_appdx"]))
    need("REPORT.md", "抄録された原始附則を指す参照（", fmt(st["suppl_extract_skip"]))
    need("REPORT.md", "- 注3:", fmt(vc["tree_refs"]), fmt(kd["relative"]), fmt(kd["suppl_local"]))
    need("REPORT.md", "「削除」と書かれた条・号", f"{sum(n['status'].startswith('deleted') for n in li['negative'])} 件")
    need("REPORT.md", "件がこれで解決", f"{fmt(st['ok_alt'])} 件")
    need("REPORT.md", "限られた別の読み方のどれかで解決", f"{fmt(st['ok_alt'])} 件")
    need("REPORT.md", "3. Lean 4（", (R / "lean/lean-toolchain").read_text().strip().split(":")[-1])
    need("REPORT.md", "モジュール）", f"{n_data} モジュール")
    need("REPORT.md", "附則にある", f"{nounp} 件")
    need("REPORT.md", "クリーンビルドで", f"{jobs[-1]} ジョブ", f"実時間 {int(real // 60)} 分 {round(real % 60)} 秒", f"`sorry` は {n_sorry} 件")
    need("REPORT.md", "   - 法令名と法令番号の食い違い（", f"{len(J('mis_titles.json'))} 件")
    need("REPORT.md", "   - 「第」の脱字（", f"脱字（{E['TXT-DAI']['population']} 件）", f"括弧の不整合（{E['TXT-BR']['population']} 件）")
    need("REPORT.md", "先行条項なしの 17 件を除く", f"{noante} 件")
    need("REPORT.md", "55 万件", f"{pos_keys // 10000} 万件")

    items = J("crossjudge/items.json")
    grp = {g: [i["id"] for i in items if i["group"] == g] for g in ("confirmed", "rejected")}
    ids158 = grp["confirmed"] + grp["rejected"]
    need("REPORT.md", "対象は、修正で新しく出た候補", f"候補 {sum(r['panel_judged'] for r in n1 + n3)} 件", f"誤りでないとした {len(grp['rejected'])} 件",
         f"略称の修正で出た {len(ids['newcands2.json'])} 件", f"標本の残り {len(ver) - len(gone) - len(ids158)} 件")

    cited("REPORT.md", "Opus は実データ", "3,240", "data/codereview/claude-opus-5.5.md")
    cited("REPORT.md", "Opus は実データ", "6,000", "data/codereview/claude-fable-5.2.md")
    cited("REPORT.md", "Opus は実データ", "534", "data/codereview/claude-fable-5.2.md")
    cited("REPORT.md", "救済だけで支えられた", "1,422", "data/codereview/fix-agent-report.md")
    cited("REPORT.md", "条を置かない本則 1,200 件を走査", "1,200", "data/codereview/fix-agent-report.md")
    cited("REPORT.md", "記録せずに捨てていた", "5.3 万", "data/codereview/claude-fable-5.2.md")
    cited("REPORT.md", "同じ関数を使い", "106,123", "data/codereview/fix-agent-report.md")
    need("REPORT.md", "- 2 席以上が独立に指摘したか", "欠陥 12 件")
    same("12 件の修正 in data/codereview/fix-agent-report.md", "12 件の修正" in (D / "codereview/fix-agent-report.md").read_text(), True)
    need("REPORT.md", "略称の定義を題名と照合する処理にも", f"{len(ids['newcands2.json'])} 件が新しい不存在の候補", f"（{len(ids['newcands2.json'])} 件とも")
    cited("REPORT.md", "同じ関数を使い", "300 法令", "data/codereview/fix-agent-report.md")
    cited("REPORT.md", "取り違えられていた（Fable", "55 件", "data/codereview/claude-fable-5.2.md")
    cited("REPORT.md", "40 字の打ち切りが残って", "372", "data/codereview/fix-agent-report.md")
    same("empty_before.json laws", len(J("fixcheck/empty_before.json")), 1200)

    org1 = C(r["origin"] for r in n1)
    need("REPORT.md", "1 回目の修正で新しく誤りの候補になった参照は",
         f"{len(n1) + len(ids['newcands2.json'])} 件", f"「解決」していたもの {org1['was_ok_alt']} 件", f"本則から出たもの {org1['articleless_law']} 件",
         f"その他の修正によるもの {org1['other_fix']} 件", f"略称の修正によるもの {len(ids['newcands2.json'])} 件")
    nlb, nb = J("fixcheck/seamA_no_longer_bad.json"), J("fixcheck/seamA_newly_bad.json")
    cause = C(x["cause"] for x in nlb)
    need("REPORT.md", "不存在・削除済みでなくなった参照は", f"{len(nlb)} 件", f"{len(nb)} 件")
    same("seamA files reconcile base and current BAD refs", bad(b_vc["status"]) + len(nb) - len(nlb), bad(st))
    need("REPORT.md", "他法令の抄録された附則と同じく", f"{cause['A2']} 件")
    need("REPORT.md", "台風の番号、算用数字の条番号", f"{cause['R1']} 件")
    need("REPORT.md", "「同令」を法律に", f"{cause['R3']} 件")
    need("REPORT.md", "条番号の重複・欠番の母集団は", f"{b_fs['estimates']['STRUCT']['population']} 件から {E['STRUCT']['population']} 件")
    need("REPORT.md", "未施行として除く参照は", f"{len(b_fut)} 件から {len(J('future_ok.json'))} 件")
    need("REPORT.md", "R-REL）は全件を数え直した", f"{b_fs['estimates']['R-REL']['population']} 件から {E['R-REL']['population']} 件")

    rows3 = [
        ("| 参照の総数 |", [sum(bs["status"].values()), b_vc["refs_total"], vc["refs_total"]]),
        ("| 不存在・削除済みの参照 |", [bad(bs["status"]), bad(b_vc["status"]), bad(st)]),
        ("| 別の読み方で解決した参照 |", [bs["status"]["ok_alt"], b_vc["status"]["ok_alt"], st["ok_alt"]]),
        ("| 不存在・削除済みの定理 |", [len(bli["negative"]), len(b_li["negative"]), neg]),
    ]
    ba = "### 修正の前後"
    for anchor, vals in rows3:
        need("REPORT.md", anchor, "| " + " | ".join(fmt(v) for v in vals) + " |", after=ba)
    same("before_status has no law_unresolved", "law_unresolved" in bs["status"], False)
    need("REPORT.md", "| 法令名を特定できない参照 |", f"| 記録なし | {fmt(b_vc['status']['law_unresolved'])} | {fmt(st['law_unresolved'])} |", after=ba)
    need("REPORT.md", "| 実在の証明（主たる読み方） |", f"| {fmt(sum(bli['positive'].values()))} キー（別読みだけのキー 1,422 を含む）",
         f"| {fmt(sum(b_li['positive'].values()))} キー・{fmt(len(b_li['positive']))} 定理 | {fmt(pos_keys)} キー・{fmt(pos_thms)} 定理 |", after=ba)
    same("before_lean_index has no positive_alt", "positive_alt" in bli, False)
    need("REPORT.md", "| 別の読み方だけの証明 |", f"| 区別なし | {fmt(sum(b_li['positive_alt'].values()))} キー・{len(b_li['positive_alt'])} 定理 | {fmt(alt_keys)} キー・{alt_thms} 定理 |", after=ba)
    need("REPORT.md", "| 先行条項なしの定理 |", f"| {len(bli['noante'])} | {len(b_li['noante'])}（ほかに記録のみ {len(b_li['noante_unproven'])} 件） | {noante}（ほかに記録のみ {nounp} 件） |", after=ba)
    old_t, new_t = {n["thm"] for n in b_li["negative"]}, {n["thm"] for n in li["negative"]}
    need("REPORT.md", "不存在・削除済みの定理は", f"{len(new_t - old_t)} 個増え、{len(old_t - new_t)} 個減った")
    c3 = C(r["cls"] for r in n3)
    need("REPORT.md", "2 回目の修正で新しく誤りの候補になった参照は", f"{len(n3)} 件",
         "内訳は " + "、".join(f"{k} {v} 件" for k, v in c3.most_common()))
    need("REPORT.md", "判定済みの候補のうち", f"{len(left)} 件")

    need("REPORT.md", "10 クラスで標本", f"{len(E)} クラス", f"標本 {len(ver)} 件", f"誤りとした {sum(r['confirmed'] for r in ver)} 件", f"外れた {len(gone)} 件",
         f"{len(ver) - len(gone)} 件を残した")
    same("GONE rows were all parser errors in round 1", {r["r1"]["verdict"] for r in gone}, {"false_positive_parser"})
    raw = J("verified_new_raw.json")["result"]
    r1 = [x for b in raw for x in b["r1"]]
    r2 = {x["id"]: x for b in raw for x in b["r2"]}
    r1e = [x for x in r1 if x["verdict"] == "real_error"]
    need("REPORT.md", "1 回目の修正で新しく出た候補", f"{len(r1)} 件は全件", f"誤りとした {len(r1e)} 件", f"{sum(bool(r2.get(x['id'], {}).get('agree')) for x in r1e)} 件で同意")
    raw3 = J("verified_new3_raw.json")["result"]
    r31 = [x for b in raw3 for x in b["r1"]]
    r32 = {x["id"]: x for b in raw3 for x in b["r2"]}
    r31e = [x for x in r31 if x["verdict"] in F.ERROR_LIKE]
    need("REPORT.md", "1 人目が下の物差しで判定した", f"候補 {len(r31)} 件", f"とした {len(r31e)} 件", f"{sum(bool(r32.get(x['id'], {}).get('agree')) for x in r31e)} 件で同意")
    items_n1, items_n3 = J("crossjudge_new/items.json"), J("crossjudge_new3/items.json")
    need("REPORT.md", "パネルには、標本で確定した", f"確定した {len(grp['confirmed'])} 件", f"誤りでないとされた {len(grp['rejected'])} 件",
         f"新しい候補 {len(items_n1) + len(items_n3)} 件（{len(items_n1)} 件と {len(items_n3)} 件）")
    adj = [r for r in rs if r["basis"] == "adjudicated"]
    adj12 = [r for r in adj if rnd[r["id"]] != "n3"]
    adj3 = [r for r in adj if rnd[r["id"]] == "n3"]
    need("REPORT.md", "割れた 59 件", f"割れた {len(adj)} 件", f"までの {len(adj12)} 件", f"出た {len(adj3)} 件")
    cp12 = [r for r in rs if r["basis"] == "claude+panel" and rnd[r["id"]] != "n3"]
    cp3 = [r for r in rs if r["basis"] == "claude+panel" and rnd[r["id"]] == "n3"]
    need("REPORT.md", "までの確定の候補", f"候補 {len(cp12)} 件", f"候補 {len(cp3)} 件")
    need("REPORT.md", "判定した 789 件のうち", f"{len(rs)} 件", f"{len(pool)} 件")

    dis = {d["id"]: d for d in J("adjudicate/disputed.json")}
    same("adjudicate/disputed.json covers the round 1-2 splits", sorted(dis), sorted(r["id"] for r in adj12))
    pv = lambda r: C(v["verdict"] for v in dis[r["id"]]["panel"].values())
    conv_reader = lambda r: any(v and v.get("verdict") == "not_error_convention" for v in dis[r["id"]]["claude_readers"].values())
    s12 = [r for r in adj12 if rnd[r["id"]] == "sample"]
    n12 = [r for r in adj12 if rnd[r["id"]] == "n1"]
    c2p = [r for r in s12 if r["claude"] and pv(r)["not_error_convention"] * 2 > r["panel_n"]]
    tie = [r for r in s12 if r["claude"] and max(pv(r).values()) == 1]
    p2c = [r for r in n12 if not r["claude"] and maj(r) and conv_reader(r)]
    same("tied sample split has one vote each for error, convention and unclear", [sorted(pv(r)) for r in tie], [["not_error_convention", "real_error", "unclear"]])
    same("round-1 splits go the other way only", [r["id"] for r in n12 if r["claude"] and pv(r)["not_error_convention"] * 2 > r["panel_n"]], [])
    need("REPORT.md", "割れる向きは対象によって逆だった", f"判定が割れた {len(adj12)} 件", f"標本の割れ {len(s12)} 件のうち {len(c2p)} 件", f"ほかに {len(tie)} 件",
         f"候補の割れ {len(n12)} 件のうち {len(p2c)} 件")
    v3, cost3 = votes("crossjudge_new3")
    c_only = [r for r in adj3 if r["claude"] and not maj(r)]
    same("round-3 Claude-only splits are all stale by Claude", {r["r2"]["verdict"] for r in c_only}, {"stale_in_spent_provision"})
    tv = C(C(v3[r["id"]].values()).most_common(1)[0][0] for r in c_only)
    need("REPORT.md", "パネルの選択肢には", f"割れた {len(adj3)} 件のうち {len(c_only)} 件",
         f"起草慣行上正しい {tv['not_error_convention']} 件、解析の誤り {tv['false_positive_parser']} 件")
    import crossjudge as CJ
    same("panel verdict set has no stale", "stale_in_spent_provision" in CJ.VERDICTS, False)

    for cls in E:
        e = E[cls]
        n = sum(r["cls"] == cls for r in pool)
        k = sum(r["final"] for r in rs if r["cls"] == cls)
        s = sum(r["stale"] for r in rs if r["cls"] == cls)
        same(f"estimates {cls} k", (e["final"]["k"], e["stale"]["k"]), (k, s))
        need("REPORT.md", f"| {cls} |", f"| {fmt(e['population'])} | {n} | {k} | {s} | {est_cell(cls, e['final'])} |")
    need("REPORT.md", "| 計 |", f"| {len(pool)} | {len(fin)} | {len(stl)} | 約 {tot_est} |")
    lc = C(r["cls"] for r in left)
    need("REPORT.md", "判定の列は、", f"{len(left)} 件（" + "、".join(f"{c} {lc[c]} 件" for c in E if lc[c]) + "）")
    need("REPORT.md", "推定の計算:", f"未判定 {sum(E[c]['unjudged'] for c in F.CENSUS)} 件")
    need("REPORT.md", "古い規定に残った参照の推定は", f"約 {tot_stale} 件", f"約 {E['R-EXT']['stale']['est']} 件）が R-EXT")
    need("REPORT.md", "の重さ:", f"確定 {len(fin)} 件", f"{sev['strong']} 件", f"{sev['slip']} 件")
    bys = C(rnd[r["id"]] for r in fin)
    need("REPORT.md", "修正前の標本から", f"確定 {len(fin)} 件", f"標本から {bys['sample']} 件", f"候補から {bys['n1']} 件", f"候補から {bys['n3']} 件")
    wa = [r for r in rs if r.get("origin") == "was_ok_alt"]
    need("REPORT.md", "広すぎた救済", f"{len(wa)} 件のうち {sum(r['final'] for r in wa)} 件")
    al = [r for r in rs if r.get("origin") == "articleless_law"]
    need("REPORT.md", "  - 条を置かない本則から", f"{sum(r['final'] for r in al)} 件")
    f3 = [r for r in n3 if r["final"]]
    need("REPORT.md", "2 回目の修正で出た 6 件のうち", f"{len(f3)} 件のうち {sum(r['cls'] == 'R-REL' and r['loc']['scope'].startswith('suppl') for r in f3)} 件")
    s3 = [r for r in n3 if r["stale"]]
    s3r2 = [r for r in s3 if r["origin"] == "R2"]
    need("REPORT.md", "2 回目の修正で出た 50 件からは", f"{len(n3)} 件", f"{len(s3)} 件", f"{len(s3r2)} 件")
    same("round-3 stale from hiragana chains are all Okinawa", all(r["src_title"].startswith("沖縄の復帰に伴う") for r in s3r2), True)
    need("REPORT.md", "の Semantic 系", f"{len(fin)} 件")

    vm = {v["id"]: v for v in ver}
    ri = [r for r in pool if r["set"] == "sample" and r["cls"] == "R-INT"]
    need("REPORT.md", "R-INT: 母集団に残る標本", f"{len(ri)} 件", f"{100 * sum(vm[r['id']]['r1']['verdict'] == 'false_positive_parser' for r in ri) / len(ri):.0f}%")
    need("REPORT.md", "条を置かない本則の", f"{len(al)} 件のうち {sum(r['category'] not in F.ERROR_LIKE for r in al)} 件")
    ext = [r for r in pool if r["cls"] == "R-EXT"]
    need("REPORT.md", "R-EXT: 誤りと古い規定", f"{len(ext)} 件の {round(10 * sum(r['final'] or r['stale'] for r in ext) / len(ext))} 割")
    stc = [r for r in rs if r["cls"] == "STRUCT"]
    need("REPORT.md", "STRUCT: 標本", f"{len([v for v in ver if v['cls'] == 'STRUCT'])} 件", f"{sum((not r['in_pool']) and '条ノ' in r['raw'] for r in stc)} 件")
    same("STRUCT sample has no error", sum(r["category"] in F.ERROR_LIKE for r in stc), 0)
    need("REPORT.md", "現行版に無く将来版にある参照", f"{len(J('future_ok.json'))} 件")

    need("REPORT.md", "最大 5,000 字", f"{fmt(CJ.WINDOW)} 字")
    vo, co = votes("crossjudge")
    vn, cn = votes("crossjudge_new")
    need("REPORT.md", "費用は約", f"約 {co + cn + cost3:.1f} ドル", f"標本分 {co:.1f} ドル", f"1 回目の新しい候補分 {cn:.1f} ドル", f"2 回目の新しい候補分 {cost3:.1f} ドル")
    same("every panel item has 3 votes", {len(v) for v in list(vo.values()) + list(vn.values()) + list(v3.values())}, {3})

    def panel_row(v, xs):
        return f"| {len(xs)} | {sum(nreal(v[i]) * 2 > len(v[i]) for i in xs)} | {sum(nreal(v[i]) == 3 for i in xs)} | {sum(nreal(v[i]) == 0 for i in xs)} |"
    need("REPORT.md", "| 標本で確定した候補 |", panel_row(vo, grp["confirmed"]))
    need("REPORT.md", "| 標本で誤りでないとされた候補 |", panel_row(vo, grp["rejected"]))
    need("REPORT.md", "| 1 回目の修正で出た候補 |", panel_row(vn, [i["id"] for i in items_n1]))
    need("REPORT.md", "| 2 回目の修正で出た候補 |", panel_row(v3, [i["id"] for i in items_n3]))
    M = {"Fable": "claude-fable-5.2", "Gemini": "gemini-4-argon", "GPT": "gpt-6.2-astra"}
    agree = {k: sum(vo[i].get(m) == "real_error" for i in grp["confirmed"]) for k, m in M.items()}
    need("REPORT.md", "標本で確定した 98 件への同意", f"{len(grp['confirmed'])} 件への同意", f"Fable {agree['Fable']} 件、Gemini {agree['Gemini']} 件、GPT {agree['GPT']} 件")

    def pairs(v, xs):
        p = [(a, b, sum((v[i][M[a]] == "real_error") == (v[i][M[b]] == "real_error") for i in xs)) for a, b in itertools.combinations(M, 2)]
        return "、".join(f"{a} と {b} {n}" for a, b, n in sorted(p, key=lambda t: (-t[2], ["Fable", "Gemini", "GPT"].index(t[0]))))
    n1ids, n3ids = [i["id"] for i in items_n1], [i["id"] for i in items_n3]
    need("REPORT.md", "2 社の一致（誤りとしたかどうか", f"標本 {len(ids158)} 件では {pairs(vo, ids158)}", f"候補 {len(n1ids)} 件では {pairs(vn, n1ids)}",
         f"候補 {len(n3ids)} 件では {pairs(v3, n3ids)}")

    def flags(v, xs):
        f = {k: sum(v[i][m] == "real_error" for i in xs) for k, m in M.items()}
        return "、".join(f"{k} {n}" for k, n in sorted(f.items(), key=lambda t: (-t[1], ["Fable", "GPT", "Gemini"].index(t[0]))))
    need("REPORT.md", "1 回目の修正で出た候補で誤りとした件数は", flags(vn, n1ids), flags(v3, n3ids))
    nb1 = [r for r in n1 if r["panel_judged"]]
    need("REPORT.md", "1 回目の修正で出た候補では、Claude の二重読解が",
         f"誤りとしたのが {sum(r['claude'] for r in nb1)} 件、パネルの過半数が {sum(maj(r) for r in nb1)} 件、両方が {sum(r['claude'] and maj(r) for r in nb1)} 件",
         f"古い規定としたのが {sum(r['claude'] for r in n3)} 件、パネルの過半数が {sum(maj(r) for r in n3)} 件、両方が {sum(r['claude'] and maj(r) for r in n3)} 件")
    res, res3 = J("adjudicate/result.json"), J("adjudicate/result_new3.json")

    def adj_split(res):
        by = collections.defaultdict(set)
        for a in res["adjudications"]:
            by[a["id"]].add(a["verdict"])
        return by, [k for k, v in by.items() if len(v) > 1]
    by12, split12 = adj_split(res)
    by3, split3 = adj_split(res3)
    need("REPORT.md", "1 回目の修正までの 30 件（", f"{len(by12)} 件（標本 {sum(rnd[r['id']] == 'sample' for r in adj12)} 件、新しい候補 {sum(rnd[r['id']] != 'sample' for r in adj12)} 件）",
         f"{len(by12) - len(split12)} 件で一致", f"（{''.join(split12)}）")
    same("round 1-2 split was overridden", set(split12) <= set(F.OVERRIDE), True)
    agreed3 = {next(iter(v)) for k, v in by3.items() if len(v) == 1}
    need("REPORT.md", "2 回目の修正で出た 29 件では", f"{len(by3)} 件では", f"{len(by3) - len(split3)} 件で一致", f"（{''.join(split3)}）")
    same("round-3 agreed adjudications are all stale", agreed3, {"stale_in_spent_provision"})
    same("round-3 split was overridden", set(split3) <= set(F.OVERRIDE), True)
    prec = ["N0089", "N0091", "N0115", "N0166", "N0168"]
    rmap = {r["id"]: r for r in rs}
    need("REPORT.md", "同じ形の N0089", "・".join(prec))
    same("precedents were not_error_convention by the Claude reader", {rmap[i]["r1"]["verdict"] for i in prec}, {"not_error_convention"})
    ac = C(r["category"] for r in adj)
    need("REPORT.md", "裁定の結果は、", f"誤り {ac['real_error']} 件、古い規定に残った参照 {ac['stale_in_spent_provision']} 件、起草慣行上正しい {ac['not_error_convention']} 件、e-Gov データの問題 {ac['data_issue_egov']} 件")
    same("adjudicated categories are fully listed", set(ac), {"real_error", "stale_in_spent_provision", "not_error_convention", "data_issue_egov"})
    cc12, cc3 = C(r["category"] for r in cp12), C(r["category"] for r in cp3)
    tg = {t["id"]: t for b in res["tags"] for t in b["tags"]}
    chk = {c["id"]: c for b in res["tags"] for c in b["check"]}
    ne = [i for i, t in tg.items() if t["verdict"] != "real_error"]
    need("REPORT.md", "1 回目の修正までに Claude とパネルがともに誤りとした",
         f"{len(cp12)} 件も", f"誤り {cc12['real_error']} 件、古い規定に残った参照 {cc12['stale_in_spent_provision']} 件、解析の誤り {cc12['false_positive_parser']} 件",
         f"非誤りとした {len(ne)} 件", f"出た {len(cp3)} 件は、誤り {cc3['real_error']} 件、古い規定に残った参照 {cc3['stale_in_spent_provision']} 件")
    same("second reader agreed on every non-error tag", sum(chk.get(i, {}).get("verdict") == tg[i]["verdict"] for i in ne), len(ne))
    rej = [rmap[i] for i in grp["rejected"]]
    need("REPORT.md", "標本で誤りでないとされた 60 件のうち", f"{len(rej)} 件のうち", f"標本 {len(rej)} 件", f"{sum(r['final'] for r in rej)} 件（{100 * sum(r['final'] for r in rej) / len(rej):.0f}%）")

    def has(title, cat, severity=None):
        same(f"final.json has {cat} {severity or ''} {title}", any(title in r["src_title"] and r["category"] == cat and r["in_pool"] and (severity is None or r["severity"] == severity) for r in rs), True)
    for t in ("特定周波数変更対策業務", "コンビナート等保安規則", "水質汚濁防止法施行規則", "船舶消防設備規則", "主要食糧の需給及び価格の安定に関する法律施行令",
              "手数料の納付手続の特例に関する省令", "厚生年金保険法施行規則", "構造改革特別区域法"):
        has(t, "real_error", "strong")
    for t in ("児童福祉法施行令", "航空法施行規則", "再生可能エネルギー電気の利用の促進に関する特別措置法施行規則", "入会林野等", "住民基本台帳法別表",
              "教員資格認定試験規程", "マンションの管理の適正化", "信用金庫法施行規則", "揮発油等の品質の確保等", "農業協同組合法施行規則",
              "健康保険法施行規則", "社会福祉士及び介護福祉士法施行規則", "特定計量器検定検査規則"):
        has(t, "real_error", "slip")
    for t in ("阪神・淡路大震災の被災者等に係る国税関係法律", "企業再建整備法", "沖縄の復帰に伴う", "独立行政法人造幣局法", "独立行政法人国立印刷局法"):
        has(t, "stale_in_spent_provision")
    dai = C(dai_kind(r) for r in fin if r["cls"] == "TXT-DAI")
    need("REPORT.md", "「第」の脱字の機械チェックで拾った", f"{sum(dai.values())} 件")
    need("REPORT.md", "  - 「第」の脱字 ", f"脱字 {dai['missing_dai']} 件")
    need("REPORT.md", "「条」が一字余計", f"余計 {dai['extra_jo']} 件")
    need("REPORT.md", "「条」が抜けている", f"{dai['missing_jo']} 件")
    rel = [r for r in fin if r["cls"] == "R-REL"]
    need("REPORT.md", "相手が削除済み、または無いもの", f"{sum(r['severity'] == 'slip' for r in rel)} 件（R-REL）")
    need("REPORT.md", "  - 原始附則の", f"{sum(r['loc']['scope'].startswith('suppl') for r in rel)} 件")
    same("R-REL strong errors", sum(r["severity"] == "strong" for r in rel), 1)
    need("REPORT.md", "公益事業関係の省令", f"省令 {sum('公益事業関係' in r['src_title'] for r in s3)} 件", f"省令 {sum('公害保安関係' in r['src_title'] for r in s3)} 件")
    tx = [r for r in rs if r["cls"] == "TXT-REP" and r["final"]]
    same("TXT-REP errors", sorted(r["raw"] for r in tx), sorted(["にに", "をを", "場合場合", "第第"]))

    cat = {r["id"]: r["category"] for r in rs}
    orig = J("origins.json")
    tracked = [r for r in rs if r["cls"] in ("R-INT", "R-EXT") and (r["final"] or r["stale"])]
    same("origins.json covers every tracked row", sorted(o["id"] for o in orig), sorted(r["id"] for r in tracked))
    errs = [o for o in orig if o["origin"] == "error"]
    need("REPORT.md", "R-INT と R-EXT の", f"{len(tracked)} 件をすべて", f"{len(errs)} 件（{'、'.join(o['src_title'] for o in errs)}）")
    years = C(o["history_from"][:4] for o in orig if o.get("history_from"))
    (y1, n1y), (y2, n2y), (y3, n3y) = years.most_common(3)
    need("REPORT.md", "始まりは法令により", f"{min(years)}〜{max(years)} 年", f"{y1} 年（{sum(years.values())} 件中 {n1y} 件",
         f"{min(y2, y3)} 年と {max(y2, y3)} 年（各 {n2y} 件）")
    same("third most common history year ties second", n2y, n3y)
    same("the most common history year is Okinawa", all(o["src_title"].startswith("沖縄の復帰に伴う") for o in orig if o.get("history_from", "").startswith(y1)), True)
    oc = C((o["origin"], cat[o["id"]]) for o in orig)
    for anchor, key in (("| 後から壊れた", "broke_later"), ("| 書かれた時点で誤っていた", "wrong_when_written"), ("| 履歴の始まりより前", "before_history"), ("| 追えなかった", "error")):
        need("REPORT.md", anchor, f"| {oc[(key, 'real_error')]} | {oc[(key, 'stale_in_spent_provision')]} |")
    same("origin classes", set(o["origin"] for o in orig), {"broke_later", "wrong_when_written", "before_history", "error"})
    bl = collections.defaultdict(list)
    for o in orig:
        if o["origin"] == "broke_later":
            bl[o["broken_by"]["num"]].append(o)
    for num, anchor in (("令和二年法律第八号", "所得税法等の一部を改正する法律（"), ("令和四年経済産業省令第二十四号", "令和四年経済産業省令第二十四号"),
                        ("令和七年総務省令第九十四号", "令和七年総務省令第九十四号（"), ("令和四年法律第三十二号", "令和四年法律第三十二号"),
                        ("令和元年経済産業省令第四十九号", "令和元年経済産業省令第四十九号"), ("令和元年農林水産省令第四十七号", "令和元年農林水産省令第四十七号"),
                        ("平成三十年政令第百七十三号", "平成三十年政令第百七十三号")):
        need("REPORT.md", anchor, f"{bl[num][0]['broken_by']['date']} 施行", f"{len(bl[num])} 件")
    rest = [n for n in bl if n not in ("令和二年法律第八号", "令和四年経済産業省令第二十四号", "令和七年総務省令第九十四号", "令和四年法律第三十二号",
                                       "令和元年経済産業省令第四十九号", "令和元年農林水産省令第四十七号", "平成三十年政令第百七十三号")]
    need("REPORT.md", "ほかに 3 件の古い規定", f"ほかに {sum(len(bl[n]) for n in rest)} 件", *rest)
    same("the other broke_later rows are stale", {cat[o["id"]] for n in rest for o in bl[n]}, {"stale_in_spent_provision"})
    r2l8 = bl["令和二年法律第八号"]
    same("令和2年法律第8号 broke only 阪神 and 水俣病 rows", sum(("阪神" in o["src_title"]) + ("水俣病" in o["src_title"]) for o in r2l8), len(r2l8))
    need("REPORT.md", "所得税法等の一部を改正する法律（", f"国税特例 {sum('阪神' in o['src_title'] for o in r2l8)} 件", f"施行令 {sum('水俣病' in o['src_title'] for o in r2l8)} 件")
    ww = C(o["src_title"] for o in orig if o["origin"] == "wrong_when_written")
    rep = DOCS["REPORT.md"]
    ww_sec = "\n".join(rep[rep.index("書かれた時点で誤っていたもの"):rep.index("履歴の始まりより前から壊れていたもの")])
    same("REPORT names every wrong_when_written law by its current title", sorted(t for t in ww if t not in ww_sec), [])
    wb = {o["id"]: o for o in orig}
    need("REPORT.md", "- 児童福祉法施行令 第44条の12（", f"（{ww['児童福祉法施行令']} 件）", f"{wb['N0001']['written_by']['num']}（{wb['N0001']['written_by']['date']} 施行）")
    same("国際物流・金融サービス rows were written and broken by the same amendment", [wb[i]["written_by"] == wb[i]["broken_by"] for i in ("N0029", "N0036")], [True, True])
    same("手数料 rows were written the day the target changed", {(wb[i]["written_by"]["date"], wb[i]["broken_by"]["date"]) for i in ("N0117", "N0118")}, {("2019-12-16", "2019-12-16")})
    need("REPORT.md", "手数料の納付手続の特例に関する省令（", f"（{ww['行政機関の保有する情報の公開に関する法律等に基づく手数料の納付手続の特例に関する省令']} 件）", f"（{wb['N0117']['written_by']['date']}）")
    m38 = next(o for o in orig if o["id"] == "M0038")
    need("REPORT.md", "第3条第2号は 2019-04-01", f"{m38['broken_by']['date']} に削除", f"{m38['written_by']['date']} に入った")
    same("wrong_when_written rows", sum(ww.values()), 9)
    c201 = next(o for o in orig if o["id"] == "C0201")
    same("船員保険法施行規則 example is before_history", (c201["origin"], c201["raw"].startswith("第百五条の五")), ("before_history", True))

    pa, pb = J("mutation_results.json")["per_kind"], J("before_mutation_results.json")["per_kind"]
    same("mutation trials", {v["trials"] for v in list(pa.values()) + list(pb.values())}, {40})
    need("REPORT.md", "種類ごとに", f"{next(iter(pa.values()))['trials']} 回試した")
    pc = lambda v: f"{100 * v['detected'] / v['trials']:g}%"
    for k, anchor in (("dangling_internal", "存在しない条番号"), ("deleted_target", "参照先の条を「削除」"), ("no_antecedent", "第1項に「前項」"),
                      ("repeat", "「をを」に重ねる"), ("missing_dai", "「第」を1つ落とす"), ("bracket", "閉じ括弧を1つ消す")):
        b, a = pb[k], pa[k]
        need("REPORT.md", anchor,
             f"| {b['detected']}/{b['trials']}（{pc(b)}） | {a['detected']}/{a['trials']}（{pc(a)}） | {a['extra_new_issues']}")
    nl = (D / "newlaw_lint.txt").read_text()
    heads = re.findall(r"^# (.+?) \((.+?)\): ", nl, re.M)
    finds = re.findall(r"^- \[(\w+)\]", nl, re.M)
    fut = [int(m) for m in re.findall(r"未施行条への参照 (\d+) 件", nl)]
    need("REPORT.md", "の新法", f"{len(heads)} 本")
    eras = {num[:3] for _, num in heads}
    same("new laws are from 令和7-8", eras, {"令和七", "令和八"})
    need("REPORT.md", "最多は 1 本で", f"{max(fut)} 件")
    need("REPORT.md", "残った指摘は計", f"{len(finds)} 件")
    need("REPORT.md", "未施行条への相対参照", f"{sum(not f.startswith('struct_') for f in finds)} 件")
    need("REPORT.md", "構造の欠番", f"{sum(f.startswith('struct_') for f in finds)} 件", f"精度 {100 * E['STRUCT']['final']['k'] // max(1, sum(r['cls'] == 'STRUCT' for r in pool))}%")

    need("REPORT.md", "確定 119 件を含め", f"確定 {len(fin)} 件")
    need("REPORT.md", "古い規定に残った参照を誤りに含めると", f"確定は {len(fin) + len(stl)} 件", f"約 {fmt(tot_est + tot_stale)} 件")
    need("REPORT.md", "裁定が割れた", f"{len(F.OVERRIDE)} 件", f"略称の修正で出た {sum(r['basis'] == 'manual' for r in rs)} 件を私が読んだ")
    same("manual rows are the abbreviation-fix candidates", sorted(r["id"] for r in rs if r["basis"] == "manual"), sorted(ids["newcands2.json"]))
    need("REPORT.md", "法令番号の妥当性だけ", f"{E['LNIF']['sampled']} 件")

    html = "\n".join(DOCS["viz/index.html"])
    conf_n = sum(r["panel_judged"] for r in rs if r["set"] == "new")
    need("viz/index.html", '<div class="tl">法令</div>', f'<div class="tv">{fmt(len(current))}</div>')
    need("viz/index.html", "実在を証明したキー", f'<div class="tv">{fmt(pos_keys)}</div>', f"{fmt(pos_thms)} 定理", f"{fmt(alt_keys)} キー")
    need("viz/index.html", "不存在の定理</div>", f'<div class="tv">{fmt(neg)}</div>')
    need("viz/index.html", "確定した誤り</div><div", f'<div class="tv">{len(fin)}</div>', f"strong {sev['strong']} ／ slip {sev['slip']}", f"推定 約 {fmt(tot_est)}")
    need("viz/index.html", "古い規定に残った参照</div><div", f'<div class="tv">{len(stl)}</div>')
    need("viz/index.html", "<section><h2>参照", f"参照 {vc['refs_total'] / 10000:.0f} 万件から誤り {len(fin)} 件まで")
    funnel = next((l for l in DOCS["viz/index.html"] if l.startswith('<div class="funnel">')), "")
    same("viz funnel", re.findall(r'<div class="tl">([^<]*)</div><div class="tv">([^<]+)</div>', funnel),
         [("抽出した参照", fmt(vc["refs_total"])), ("Lean で照合した参照", fmt(vc["tree_refs"])), ("Lean で実在を証明したキー", fmt(pos_keys)),
          ("不存在の定理", fmt(neg)), ("判定した候補", str(len(rs))), ("母集団に残る候補", str(len(pool))), ("確定した誤り", str(len(fin)))])
    need("viz/index.html", "誤りかどうかは判定で決めた", f"うち {len(left)} 件は 2 回目の修正で母集団から外れた", f"母集団に残る {len(pool)} 件で数えた")
    for cls in E:
        n = sum(r["cls"] == cls for r in pool)
        same(f"viz precision tip {cls}", f"判定 {n} 件中 {E[cls]['final']['k']} 件が誤り" in html, True)
    need("viz/index.html", "母集団への推定は合計で", f"約 {fmt(tot_est)} 件", f"約 {fmt(tot_stale)} 件")
    need("viz/index.html", "に独立に判定させた。", f"先の確定 {len(grp['confirmed'])} 件と棄却標本 {len(grp['rejected'])} 件、修正で新たに出た候補 {conf_n} 件")
    need("viz/index.html", "e-Gov API で二分探索した", f"{len(orig)} 件の改正履歴", f"{min(years)}〜{max(years)} 年", f"{len(errs)} 件は API の取得に失敗",
         f"{sum(o['origin'] == 'broke_later' for o in orig)} 件は", f"{sum(o['origin'] == 'wrong_when_written' for o in orig)} 件は書かれた", f"{sum(o['origin'] == 'before_history' for o in orig)} 件は履歴")
    need("viz/index.html", "判定した他法令の参照切れ", f"参照切れ {len(ext)} 件のうち誤りは {sum(r['final'] for r in ext)} 件", f"参照は {sum(r['stale'] for r in ext)} 件")
    need("viz/index.html", "（各 40 回）", f"各 {next(iter(pa.values()))['trials']} 回")
    need("viz/index.html", 'class="foot"', f"{len(left)} 件", f"{E['LNIF']['sampled']} 件", f"略称の修正で出た {sum(r['basis'] == 'manual' for r in rs)} 件を私が読んだ")
    need("viz/index.html", "<p class=\"lede\">2026-12-08", date)
    for name in re.findall(r"theorem (\S+) :", html):
        same(f"viz theorem {name} exists", name in thm_names, True)

    for doc in ("README.md", "REPORT.md"):
        for tok in re.findall(r"`([^`\s]+)`", "\n".join(DOCS[doc])):
            if not re.search(r"\.(py|json|md|log|txt|lean|html)$|/$", tok) or "<" in tok:
                continue
            found = glob.glob(str(R / tok)) or glob.glob(str(D / tok)) or list(D.rglob(tok.rstrip("/")))
            ignored = subprocess.run(["git", "-C", str(R), "check-ignore", "-q", tok], capture_output=True).returncode == 0
            if found or not ignored:
                same(f"{doc} cites `{tok}`", bool(found), True)
            else:
                skip(f"{doc} cites ignored `{tok}`")

    ex = D / "extracted"
    if ex.is_dir() and any(ex.iterdir()):
        import candidates as CA
        laws = CA.load_laws()
        pools = CA.build_pools(laws)
        same("finalize.rows(pools) == data/final.json", F.rows(pools) == rs, True)
        same("finalize.estimates == final_summary.json", F.estimates(rs, pools) == E, True)
        main_laws = [d for d in laws.values() if not d["no_article"]]
        A = sum(len(d["tree"]) for d in main_laws)
        P = sum(len(a["p"]) for d in main_laws for a in d["tree"])
        I = sum(len(p["i"]) for d in main_laws for a in d["tree"] for p in a["p"])
        noart = [d for d in laws.values() if d["no_article"]]
        NP = sum(len(a["p"]) for d in noart for a in d["tree"])
        NI = sum(len(p["i"]) for d in noart for a in d["tree"] for p in a["p"])
        need("REPORT.md", "| 条（section）", f"本則 {fmt(A)} 条")
        need("REPORT.md", "| 下位区分", f"本則 {fmt(P)} 項 ／ {fmt(I)} 号")
        need("REPORT.md", "- 注1:", f"（{fmt(len(noart))} 法令）の項 {fmt(NP)}・号 {fmt(NI)}")
        need("viz/index.html", "条（本則）", f'<div class="tv">{fmt(A)}</div>', f"項 {fmt(P)} ／ 号 {fmt(I)}")
        stt, kk, alt = C(), C(), C()
        for d in laws.values():
            for r in d["refs"]:
                stt[r["status"]] += 1
                kk[r["kind"]] += 1
                if r["status"] == "ok_alt":
                    law, key = r["alt_used"]
                    alt["item" if key != r["target"] else "own" if law == "internal" else "earlier"] += 1
        same("viz_cache status and kinds match data/extracted", (dict(stt), dict(kk)), (st, kd))
        need("REPORT.md", "自法令の参照として読む", f"約 {fmt(round(alt['own'], -1))} 件")
        before3 = {tuple(k) for k in J("fixcheck/pools_before_round3.json")}
        k3 = lambda c: (c["cls"], c["src_law"], json.dumps(c["loc"], sort_keys=True, ensure_ascii=False), c["raw"])
        fresh = [k3(c) for cls in sorted(pools) if cls not in ("LNIF", "STRUCT") for c in pools[cls] if k3(c) not in before3]
        same("py/newcands3.py logic reproduces data/newcands3.json", fresh, [k3(c) for c in J("newcands3.json")])
        rel_pool = pools["R-REL"]
        occ = C(F.pool_key(c) for c in rel_pool)
        rows_by_key = C(F.pool_key(r) for r in pool if r["cls"] == "R-REL")
        short = [k for k in occ if occ[k] > rows_by_key[k]]
        n_rel = sum(rows_by_key.values())
        same("R-REL rows cover every occurrence but one doubled 前項", (len(rel_pool) - n_rel, [k[3] for k in short], [occ[k] - rows_by_key[k] for k in short]), (1, ["前項"], [1]))
        need("REPORT.md", "R-REL の判定", f"判定 {n_rel} 件", f"母集団 {len(rel_pool)} 件")
        n_sup = sum(c["loc"]["scope"].startswith("suppl") for c in rel_pool)
        need("REPORT.md", "R-REL）は全件を数え直した", f"原始附則の {n_sup} 件", f"本則の出現 {len(rel_pool) - b_fs['estimates']['R-REL']['population'] - n_sup} 件")
    else:
        skip("data/extracted is absent: tree counts, final.json and estimates reproduction")

    xml = D / "xml"
    if xml.is_dir() and any(xml.iterdir()):
        n_ver = sum(1 for p in xml.iterdir() if p.is_dir())
        need("REPORT.md", "一括 XML（", f"{fmt(n_ver)} 版")
        need("README.md", "all_law_list.csv", f"{fmt(n_ver)} 版")
        same("data/xml has versions after the cutoff", any(p.name.split("_")[1] > CUTOFF for p in xml.iterdir() if p.is_dir()), True)
        abridged = set()
        gaga = 0
        for rel in current:
            b = (xml / rel).read_bytes()
            m = re.search(rb"<MainProvision[^>]*>", b)
            if m and b'Extract="true"' in m.group(0):
                abridged.add(rel.split("_")[0])
            gaga += re.sub(r"<[^>]+>", "", b.decode("utf-8")).count("がが")
        need("REPORT.md", "「がが」", f"{gaga} か所")
        into = [n for n in li["negative"] if n["tgt"] in abridged and n["which"] == "main"]
        thm_in = {n["thm"] for n in into}
        jr = [r for r in rs if r["lean_thm"] in thm_in]
        need("REPORT.md", "本則を抄録している法令が", f"{len(abridged)} 本", f"{len(into)} 個", f"{len(jr)} 件がこれに当たり、{sum(r['category'] not in F.ERROR_LIKE for r in jr)} 件は誤りでなく、{sum(r['stale'] for r in jr)} 件は古い規定")
        with Pool() as p:
            conflicts = [k for ks in p.map(abbrev_conflicts, current, chunksize=16) for k in ks]
        need("REPORT.md", "法令番号を添えた略称の定義のうち", f"{len(conflicts)} 件", f"{C(conflicts)['改正法']} 件が「改正法」")
        import extract as EX
        by_id = {l.split("_")[0]: l for l in current}
        out = "".join(subprocess.run([sys.executable, str(R / "py/lint.py"), str(xml / by_id[lawnums()[EX.lawnum_from_text(num)]])],
                                     capture_output=True, text=True, check=True).stdout for _, num in heads)
        same("py/lint.py reproduces data/newlaw_lint.txt", out == nl, True)
        import select_versions as SV
        picked = []
        for vs in SV.versions().values():
            cur = [name for d, name in vs if d <= CUTOFF]
            if cur:
                picked.append(f"{cur[-1]}/{cur[-1]}.xml")
        same("py/select_versions.py reproduces data/current.txt", sorted(picked), sorted(current))
    else:
        skip("data/xml is absent: version count, abridged mains, abbreviation conflicts, new-law lint")

    for doc in ("README.md", "REPORT.md"):
        for ln, line in enumerate(DOCS[doc]):
            spans = [(m.start(), m.end()) for t in hits[(doc, ln)] for m in re.finditer(re.escape(t), line)]
            code = [(m.start(), m.end()) for m in re.finditer(r"`[^`]*`", line)]
            for m in re.finditer(r"\d[\d,]*(?:\.\d+)?", line):
                if any(a <= m.start() and m.end() <= b for a, b in spans + code):
                    continue
                if re.match(r"\s*(?:[条項号章版]|回目|人目)", line[m.end():]) or line[max(0, m.start() - 1):m.start()] == "第":
                    continue
                if re.match(r"\d+\. ", line[m.start():]) and not line[:m.start()].strip() or re.search(r"(?:Lean|Python|SHA-|-a|v)\s?$", line[:m.start()]):
                    continue
                results.append(("UNTIED", f"{doc}:{ln + 1}", m.group(), line.strip()[:120]))

    verbose = "-v" in sys.argv
    for s, where, want, got in results:
        if s in ("MISMATCH", "NOTFOUND") or (verbose and s != "OK"):
            print(f"{s:9} {where:34} want={want} | {got}")
    n = C(r[0] for r in results)
    print(f"{n['OK']} OK, {n['MISMATCH']} MISMATCH, {n['NOTFOUND']} NOTFOUND, {n['SKIP']} SKIP, {n['UNTIED']} UNTIED")
    sys.exit(1 if n["MISMATCH"] or n["NOTFOUND"] else 0)


if __name__ == "__main__":
    main()
