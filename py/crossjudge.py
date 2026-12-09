import json
import re
import subprocess
import sys
import concurrent.futures as cf
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
from finalize import GONE
from openrouter import load_key, chat

ROUND3 = "--new3" in sys.argv
NEW = "--new" in sys.argv or ROUND3
OUT = ROOT / "data" / ("crossjudge_new3" if ROUND3 else "crossjudge_new" if NEW else "crossjudge")
MODELS = ["google/gemini-4-argon", "openai/gpt-6.2-astra", "anthropic/claude-fable-5.2"]
BATCH = 8
WINDOW = 5000
NEGATIVE_QUOTA = {"R-INT": 10, "R-EXT": 20, "CITE": 15, "TXT-BR": 10, "R-SUP": 5}
VERDICTS = ["real_error", "not_error_convention", "false_positive_parser", "data_issue_egov", "unclear"]


def show(*args):
    r = subprocess.run([sys.executable, "-I", str(ROOT / "py" / "show.py"), *args], capture_output=True, text=True, cwd=ROOT, check=True)
    return r.stdout.strip()


def clip(text, needle):
    if len(text) <= WINDOW:
        return text
    i = text.find(needle) if needle else -1
    i = max(0, i - WINDOW // 2) if i >= 0 else 0
    return ("…" if i else "") + text[i:i + WINDOW] + "…"


def target_art(c):
    m = re.search(r"の第(\d+)条((?:の\d+)*)", c.get("claim", ""))
    return "_".join([m.group(1)] + re.findall(r"\d+", m.group(2))) if m else None


def art_label(a):
    head, *rest = str(a).split("_")
    return f"第{head}条" + "".join(f"の{x}" for x in rest)


def packet(c):
    loc = c["loc"]
    parts = [f"## 候補 {c['id']}（{c['cls']}）",
             f"機械チェックの主張: {c['claim']}",
             f"参照元: {c['src_title']} {art_label(loc.get('art'))} 第{loc.get('para')}項" + (f" 第{loc.get('item')}号" if loc.get("item") else "") + f"（{'附則' if str(loc.get('scope', '')).startswith('suppl') else '本則'}）",
             f"問題の文字列: 「{c['raw']}」",
             "### 参照元の条文（e-Gov 現行版）",
             clip(show(c["src_law"], str(loc.get("art")), *(["--suppl"] if str(loc.get("scope", "")).startswith("suppl") else [])), c["raw"])]
    ta = target_art(c)
    in_suppl = c.get("tree") == "suppl"
    tshow = lambda: clip(show(c["tgt_law"], "-" if in_suppl and ta == "0" else ta, *(["--suppl"] if in_suppl else [])), "")
    tlabel = ("原始附則の" if in_suppl else "") + ("項" if in_suppl and ta == "0" else art_label(ta or ""))
    if c.get("tgt_law") and ta and (c["tgt_law"] != c["src_law"]):
        parts += [f"### 参照先と解析された法令: {c.get('tgt_title')} {tlabel}（e-Gov 現行版の表示。存在しなければ近い条番号が出る）", tshow()]
    elif c.get("tgt_law") and ta and (in_suppl or ta != str(loc.get("art"))):
        parts += [f"### 同じ法令の{tlabel}（存在しなければ近い条番号が出る）", tshow()]
    return "\n".join(parts)


PROMPT = """あなたは日本の法令（法制執務）に精通した読み手です。機械的に検出された「法令の参照・字句の不整合の候補」を、添付の条文を読んで一件ずつ独立に判定してください。条文は e-Gov 法令データ（2026-12-08 時点で施行中の版）です。

verdict の定義:
- real_error: 現行の法令本文に客観的な誤り・不整合がある（参照先の条項が存在しない/削除済み、「前項」等に先行条項が無い、誤字・脱字・重複、法令名と法令番号の食い違い、括弧の閉じ忘れ。参照先法令の改正に参照側が追随していない場合も含む）。
- not_error_convention: 起草慣行上は正しい（原始附則が制定時点の条番号を指す、「改正前の〜」「なお従前の例」で旧規定を指す、題名改正前の名称を意図的に引用 等）。
- false_positive_parser: 機械解析の誤り（参照先法令の取り違え、表・様式・別表の番号、用語の一部、読替え表の行 等）。
- data_issue_egov: e-Gov データの表記・構造の問題の可能性が高い。
- unclear: 添付の条文だけでは判断できない。
real_error のときは severity を slip（字句の誤りだが意味は明らか）か strong（要件効果が変わる/規定が機能しない）にする。それ以外は none。

出力は JSON 配列だけ（前後に説明文やコードフェンスを付けない）。各要素は {"id": "...", "verdict": "...", "severity": "slip|strong|none", "reason": "日本語で1〜2文"}。全候補について返すこと。

"""


def sample():
    v = [r for r in json.load(open(ROOT / "data" / "verified.json")) if r["id"] not in GONE]
    pos = [r for r in v if r["confirmed"]]
    neg = []
    for cls, k in NEGATIVE_QUOTA.items():
        pool = [r for r in v if r["cls"] == cls and not r["confirmed"]]
        step = max(1, len(pool) // k)
        neg += pool[::step][:k]
    return pos, neg


def parse(text, ids):
    s = text[text.find("["): text.rfind("]") + 1]
    res = {x["id"]: x for x in json.loads(s)}
    if sorted(res) != sorted(ids) or any(x.get("verdict") not in VERDICTS for x in res.values()):
        raise ValueError(f"応答の ID か verdict が不正: {sorted(set(res) ^ set(ids))}")
    return res


def run_batch(key, model, name, items):
    dest = OUT / f"{model.split('/')[-1]}_{name}.json"
    ids = [c["id"] for c in items]
    if dest.exists():
        res = json.loads(dest.read_text())
        if sorted(res.get("ids", res["results"])) != sorted(ids):
            raise ValueError(f"{dest.name} の ID がバッチと一致しない")
        return res
    prompt = PROMPT + "\n\n".join(packet(c) for c in items)
    text, usage = chat(key, model, prompt, 20000, 900)
    res = {"model": model, "batch": name, "ids": ids, "usage": usage, "results": parse(text, ids)}
    dest.write_text(json.dumps(res, ensure_ascii=False, indent=1))
    return res


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    if NEW:
        items = [dict(c, group="new") for c in json.load(open(ROOT / "data" / ("newcands3.json" if ROUND3 else "newcands.json")))]
    else:
        pos, neg = sample()
        items = [dict(c, group="confirmed") for c in pos] + [dict(c, group="rejected") for c in neg]
    batches = [(f"b{i // BATCH:02d}", items[i:i + BATCH]) for i in range(0, len(items), BATCH)]
    if "--dump" in sys.argv:
        print(PROMPT + "\n\n".join(packet(c) for c in batches[0][1]))
        return
    (OUT / "items.json").write_text(json.dumps([{k: c[k] for k in ("id", "cls", "group")} for c in items], ensure_ascii=False))
    key = load_key()
    jobs = [(m, n, b) for m in MODELS for n, b in batches]
    with cf.ThreadPoolExecutor(12) as ex:
        futs = {ex.submit(run_batch, key, m, n, b): (m, n) for m, n, b in jobs}
        for f in cf.as_completed(futs):
            m, n = futs[f]
            try:
                r = f.result()
                print(m, n, len(r["results"]), r["usage"].get("cost"), flush=True)
            except Exception as e:
                print(m, n, "ERROR", str(e)[:200], flush=True)


if __name__ == "__main__":
    main()
