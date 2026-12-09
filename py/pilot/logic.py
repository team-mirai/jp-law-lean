"""論理の誤りに絞った読解 (1 回目の読解とは別の依頼)。2 つのモデルがそれぞれ独立に読む。

    python3 py/pilot/logic.py appi [--models openai/gpt-6.1-terra,google/gemini-3.1-pro-preview]

1 回目の読解 (read.py) は規範の書き出しと誤りの指摘を 1 つの依頼で行うため、論理の誤りへの注意が薄くなる。
ここでは論理の誤りだけを、次の材料を添えて探させる:
- 用語集: 依頼の区分に適用される定義 (defs.py が拾ったもの。用語・定義の位置・範囲・本文)
- 参照先の本文: 依頼の区分が参照している条項の文 (read.py と同じ)
- 探す型の一覧: 米国版 lean-us-law の round 3 の「型」(数値と換算、件数と列挙、内訳と合計、
  同じ義務に 2 つの上限、同じ行為に義務と禁止) に、日本の法令に多い型 (以上/以下・超える/未満の境界の抜けと重なり、
  ただし書・除外の向き、読み替え後の文が成り立たない、準用の読み替え漏れ) を足したもの
矛盾は 2 か所の引用 (quote と other_quote) で示させ、どちらも原文にあるものだけを残す。
2 つのモデルの指摘は区分と引用の重なりで突き合わせ、片方だけ・両方の件数を記録する (捕獲再捕獲で総数を見積もるため)。
結果は data/pilot/<系統>/logic.json。候補は verify.py が二次読解にかける。
"""
import argparse
import hashlib
import json
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from openrouter import chat, load_key  # noqa: E402
import family as F  # noqa: E402
from read import label, chunks, toc, ref_context, refs_by_unit, parse_json, unit_no  # noqa: E402

MODELS = ["openai/gpt-6.1-terra", "google/gemini-3.1-pro-preview"]
LOGIC_TYPES = ["contradiction", "circular_definition", "overlapping_definition", "dead_provision", "uncovered_case",
               "inverted_wording", "numeric_mismatch", "broken_substitution"]

PROMPT = """あなたは日本の法令の校閲者で、論理の誤りだけを探します。以下は「{title}」の条文の一部で、[U番号] ごとに 1 つの区分 (項・号・細分) です。
基準日は 2026 年 12 月 8 日、条文はこの日の現行版です。

探すのは次の型だけです (type に書く):
- contradiction: 同じ場合に両立しない 2 つの規定 (同じ行為に義務と禁止、同じ義務に異なる期限・上限、内訳と合計の不一致)
- circular_definition: 定義が互いに相手を使っていて、意味が決まらない
- overlapping_definition: 同じ用語の定義が、範囲が重なったまま食い違う
- dead_provision: 要件が満たされることのない規定、存在しない場合を前提にした規定
- uncovered_case: 場合分けや列挙から明らかに漏れた場合があり、適用が決まらない
- inverted_wording: 以上/以下、超える/未満、含む/除く、前/後、できる/できない、しなければならない/してはならない の向きが、条文の趣旨や他の規定と逆
- numeric_mismatch: 「次の各号」「前三項」「二以上」などの数と実際の号・項の数、数値と換算・計算の不一致
- broken_substitution: 読み替え規定・準用規定で、読み替えた後の文が成り立たない、読み替えが必要なのに漏れている

守ること:
- 確信が持てるものだけを書く。誤りが無ければ空のリスト。誤りの無い条文の方がずっと多い
- 字句の誤り (誤字・脱字) や、参照先の条番号の誤り、廃止された名称は探さない (別の検査が受け持つ)
- 附則の経過措置が過去の状態を指すのは誤りではない
- 下の「用語集」の定義を当てはめて読むこと。用語集にない語は通常の意味で読む
- 他の条との関係に関わる指摘は、その条の本文が「条文」か「参照先の本文」に示されているときだけ書く
- quote は誤りの箇所を含む、その区分の本文からそのまま写した部分文字列 (10〜80 字)。一字でも変えないこと
- 矛盾など 2 か所に関わるものは、もう一方を other_u と other_quote に書く (同じ依頼の区分に限る。無ければ空文字)
- explanation は根拠 (日本語、250 字以内)。severity は strong (適用を誤らせる) か weak

出力は次の形の JSON だけにしてください (前後に説明文を付けない):
{{"faults": [{{"u": "U12", "type": "contradiction", "quote": "...", "other_u": "U15", "other_quote": "...", "explanation": "...", "severity": "strong"}}]}}

参考: この法令の章立てと条の見出し
{toc}

用語集 (この依頼の区分に適用される定義):
{glossary}

参照先の本文 (この依頼の区分が参照している条項):
{refs}

条文:
{body}
"""


def scope_label(x, units):
    """用語集に書く範囲の説明。範囲の語に加え、実際に適用される区分の最初と最後を示す"""
    sc = x["scope"]
    if not sc:
        return x["scope_text"] or "(なし)"
    lo, hi = units[min(sc)], units[max(sc)]
    word = x["scope_text"] or ("この定義から後" if x["form"] in ("ika", "inline") else "法令全体")
    if x["form"] in ("ika", "inline") and x["scope_text"]:
        word = f"{word}の、この定義から後"
    return f"{word} ({label(lo)}〜{label(hi)})"


def glossary(defs, units, ns):
    """依頼の区分のどれかに適用される定義の一覧"""
    want = set(ns)
    out = []
    for x in defs:
        if want & set(x["scope"]):
            u = units[x["u"]]
            out.append(f"- 「{x['term']}」({label(u)}、範囲: {scope_label(x, units)}): {x['body'][:160]}")
    return "\n".join(out[:120]) or "(なし)"


def ask(key, model, units, ns, cache_dir, tag, tocs, ctx, gl):
    body = "\n".join(f"[U{n}] {label(units[n])}{('（' + units[n]['caption'] + '）') if units[n]['caption'] and not units[n]['scope'].startswith('appdx') else ''}: {units[n]['text']}" for n in ns)
    lid = units[ns[0]]["law"]
    prompt = PROMPT.format(title=F.titles()[lid], toc=tocs[lid], glossary=gl, refs=ctx or "(なし)", body=body)
    h = hashlib.sha1(prompt.encode()).hexdigest()[:10]
    path = cache_dir / f"{tag}_{h}.json"
    if path.exists():
        return json.loads(path.read_text())
    text, usage = chat(key, model, prompt, 32000, 900)
    rec = {"model": model, "units": ns, "usage": usage, "response": text}
    try:
        rec["parsed"] = parse_json(text)
    except (ValueError, json.JSONDecodeError) as e:
        rec["error"] = str(e)
    path.write_text(json.dumps(rec, ensure_ascii=False, indent=1))
    return rec


def collect(units, recs):
    out, bad = [], {"quote": 0, "unit": 0, "type": 0, "other_quote": 0}
    for rec in recs:
        allowed = set(rec["units"])
        for x in (rec.get("parsed") or {}).get("faults", []):
            n = unit_no(x.get("u"))
            q = x.get("quote") or ""
            if n not in allowed:
                bad["unit"] += 1
                continue
            off = units[n]["text"].find(q) if q else -1
            if off < 0:
                bad["quote"] += 1
                continue
            if x.get("type") not in LOGIC_TYPES:
                bad["type"] += 1
                continue
            on, oq, ooff = unit_no(x.get("other_u") or ""), x.get("other_quote") or "", None
            if on is not None and oq:
                if on in allowed and oq in units[on]["text"]:
                    ooff = units[on]["text"].find(oq)
                else:
                    bad["other_quote"] += 1
                    on, oq = None, ""
            else:
                on, oq = None, ""
            cat = "wording" if x["type"] == "numeric_mismatch" else ("reference" if x["type"] == "broken_substitution" else "logic")
            out.append({"u": n, "category": cat, "type": x["type"], "off": off, "quote": q, "other_u": on,
                        "other_off": ooff, "other_quote": oq, "explanation": x.get("explanation", ""),
                        "severity": x.get("severity", ""), "model": rec["model"]})
    return out, bad


def _same_span(u1, off1, q1, u2, off2, q2):
    if u1 is None or u1 != u2 or not q1 or not q2:
        return False
    if off1 is not None and off2 is not None:
        return off1 < off2 + len(q2) and off2 < off1 + len(q1)
    return q1 in q2 or q2 in q1


def overlaps(a, b):
    """同じ指摘か: 主の引用が重なる。2 か所の指摘は、主と副を逆に書いたもの (a の副 = b の主、a の主 = b の副) も同じとみなす"""
    if _same_span(a["u"], a["off"], a["quote"], b["u"], b["off"], b["quote"]):
        return True
    return (_same_span(a.get("other_u"), a.get("other_off"), a.get("other_quote"), b["u"], b["off"], b["quote"])
            and _same_span(a["u"], a["off"], a["quote"], b.get("other_u"), b.get("other_off"), b.get("other_quote")))


def match_models(found):
    """モデルごとの指摘を、区分と引用の重なりで突き合わせて 1 つの候補にまとめる"""
    merged = []
    for f in found:
        m = next((g for g in merged if overlaps(g, f)), None)
        if m is None:
            merged.append(dict(f, found_by=[f["model"]], others=[]))
        elif f["model"] not in m["found_by"]:
            m["found_by"].append(f["model"])
            m["others"].append({k: f[k] for k in ("type", "quote", "explanation", "model")})
    return merged


def estimate(d):
    """二次読解の後で、2 つのモデルの指摘の重なりから、論理の誤りの総数を見積もる (Chapman の補正つき捕獲再捕獲)。
    モデルの見落としの癖は共通する (独立でない) ので、見積もりは下限の目安"""
    lg = json.loads((d / "logic.json").read_text())
    from assemble import adjudicate
    ver = {c["id"]: c for c in adjudicate(d, json.loads((d / "verified.json").read_text())["items"])}
    models = lg["models"]
    conf = []
    for i, c in enumerate(lg["candidates"]):
        v = ver.get(f"L{i:04d}")
        if v and v["verdict"] == "real_error":
            conf.append(c["found_by"])
    n1 = sum(1 for f in conf if models[0] in f)
    n2 = sum(1 for f in conf if models[1] in f)
    m = sum(1 for f in conf if models[0] in f and models[1] in f)
    est = (n1 + 1) * (n2 + 1) / (m + 1) - 1
    out = {"confirmed": len(conf), "n1": n1, "n2": n2, "both": m, "chapman_estimate": round(est, 1),
           "models": models, "note": "2 モデルの見落としは独立でないため、総数の下限の目安"}
    lg["estimate"] = out
    (d / "logic.json").write_text(json.dumps(lg, ensure_ascii=False, indent=1))
    print("捕獲再捕獲", out)
    return out


def main():
    if "--estimate" in sys.argv:
        return estimate(F.out_dir(sys.argv[1] if len(sys.argv) > 2 and not sys.argv[1].startswith("--") else "appi"))
    ap = argparse.ArgumentParser()
    ap.add_argument("family", nargs="?", default="appi")
    ap.add_argument("--models", default=",".join(MODELS))
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--chunk", type=int, default=8000)
    a = ap.parse_args()
    d = F.out_dir(a.family)
    units = json.loads((d / "units.json").read_text())
    defs = json.loads((d / "defs.json").read_text())["defs"]
    key = load_key()
    tocs = {lid: toc(units, lid) for lid in {u["law"] for u in units}}
    rbu = refs_by_unit(units, a.family)
    by_law = {}
    for u in units:
        if u["scope"] == "main":
            by_law.setdefault(u["law"], []).append(u)
    import read
    read.CHUNK_CHARS = a.chunk
    cs = chunks(units)
    models = a.models.split(",")
    print("依頼", len(cs), "x モデル", len(models))
    all_found, per_model, cost = [], {}, 0.0
    for model in models:
        cache = d / "logic" / model.replace("/", "_")
        cache.mkdir(parents=True, exist_ok=True)

        def run(args, model=model, cache=cache):
            tag, ns = args
            try:
                return ask(key, model, units, ns, cache, tag, tocs, ref_context(units, ns, rbu, by_law),
                           glossary(defs, units, ns))
            except Exception as e:  # noqa: BLE001
                print("失敗", model, tag, str(e)[:200])
                return {"model": model, "units": ns, "error": str(e)}
        with ThreadPoolExecutor(a.workers) as ex:
            recs = list(ex.map(run, [(f"c{i:03d}", ns) for i, ns in enumerate(cs)]))
        found, bad = collect(units, recs)
        c = sum((r.get("usage") or {}).get("cost") or 0 for r in recs)
        cost += c
        per_model[model] = {"requests": len(recs), "errors": sum(1 for r in recs if r.get("error")), "found": len(found),
                            "dropped": bad, "cost_usd": c}
        all_found += found
        print(model, per_model[model])
    merged = match_models(all_found)
    both = sum(1 for m in merged if len(m["found_by"]) >= 2)
    out = {"models": models, "per_model": per_model, "cost_usd": cost, "candidates": merged,
           "overlap": {"merged": len(merged), "both": both,
                       "only": {mo: sum(1 for m in merged if m["found_by"] == [mo]) for mo in models}}}
    (d / "logic.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(f"候補 {len(merged)} (両方 {both}) 費用 ${cost:.2f}")


if __name__ == "__main__":
    main()
