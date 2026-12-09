"""期間 3 の締め: 全法令の読解の確定と、機械の層 (期間 2) の確定をまとめる。

    python3 py/full/aggregate.py [--offline]

1. 読解の確定 (data/full/laws/*.json) と機械の層の確定 (data/census/confirmed.json) を集める
2. 重複を除く
   - 読解と機械: 同じ区分で、機械の参照の文字列が読解の引用に含まれるか、引用と文脈が 6 字以上重なるもの。
     機械の側 (Lean の証明などの根拠がある) を残す
   - 機械どうし: 同じ区分・同じクラスの候補は、同じ原因 (並んだ参照の一つずつ) が多いので 1 件と数える
3. 反映の遅れ: 参照の不整合について、参照元の現行版が施行された日の参照先の本文を e-Gov API で取り寄せて比べる
   (py/survey/lag.py と同じ比べ方)。参照先の区分が無いという機械の確定は、その日に参照先があったかで見る
   (あったなら、参照元の追従の改正が e-Gov にまだ載っていないだけかもしれない)
4. data/full/final.json (確定の一覧) と data/full/summary.json (集計) を書く

取り寄せた本文は data/full/lag_cache.json に残し、--offline ではそれだけを使う。
"""
import argparse
import base64
import difflib
import json
import sys
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in ("", "pilot", "survey", "census"):
    sys.path.insert(0, str(HERE.parent / p))
import family as F  # noqa: E402
from lag import provision_text, get_json, API, EARLIEST  # noqa: E402
from lawctx import Law  # noqa: E402
from candidates import build_pools, load_laws  # noqa: E402
from census import cand_id, KEEP  # noqa: E402

F.FILL_TITLES = True
D = F.DATA / "full"


def overlap(a, b, n=6):
    if not a or not b:
        return False
    m = difflib.SequenceMatcher(None, a, b, autojunk=False).find_longest_match(0, len(a), 0, len(b))
    return m.size >= n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--offline", action="store_true")
    a = ap.parse_args()
    ver = {line.split("_")[0]: line.split("_")[1] for line in (F.DATA / "current.txt").read_text().split()}

    reading, laws_read = [], 0
    for p in sorted((D / "laws").glob("*.json")):
        r = json.loads(p.read_text())
        laws_read += 1
        for x in r["items"]:
            if x["confirmed"]:
                reading.append({"id": x["id"], "source": "reading", "law": x["law"], "title": F.titles()[x["law"]],
                                "unit_id": x["unit_id"], "unit": x["unit"], "unit_label": x["unit_label"],
                                "scope": x["scope"], "quote": x["quote"], "fix": x.get("v_fix") or x.get("fix"),
                                "family": x["family"], "kind": x["kind"], "type": x["type"],
                                "stale": x["verdict"] == "spent_provision", "severity": x.get("v_severity"),
                                "basis": "reading", "origin": x["origin"], "explanation": x["explanation"],
                                "reason": x.get("reason"), "r_reason": x.get("r_reason")})

    # 機械の確定。参照先 (法令・番号) を候補の母集団から引き、区分の ID が無いもの (全法令版の判定) は補う
    mech = json.loads((F.DATA / "census" / "confirmed.json").read_text())
    pools = build_pools(load_laws())
    tgt = {cand_id(c): (c.get("tgt_law"), c.get("key")) for cls in KEEP for c in pools[cls]}
    ctxs = {}
    for m in mech:
        m["target"] = tgt.get(m["id"], (None, None))
        if not m.get("unit_id") and m.get("loc"):
            if m["law"] not in ctxs:
                ctxs[m["law"]] = Law(m["law"])
            L = ctxs[m["law"]]
            n = L.unit(m["law"], m["loc"], m["raw"], m["ctx"])
            m["unit_id"] = L.units[n]["id"] if n is not None else None

    # 重複: 機械どうし (同じ区分・同じクラス)
    seen, mech_d = set(), []
    for m in mech:
        k = (m["law"], m["unit_id"], m["cls"]) if m["unit_id"] else m["id"]
        m["dup_of"] = None
        if k in seen:
            m["dup_of"] = next(x["id"] for x in mech_d if ((x["law"], x["unit_id"], x["cls"]) if x["unit_id"] else x["id"]) == k)
        else:
            seen.add(k)
        mech_d.append(m)
    by_unit = {}
    for m in mech:
        if m["unit_id"] and not m["dup_of"]:
            by_unit.setdefault(m["unit_id"], []).append(m)
    # 重複: 読解と機械
    for r in reading:
        r["dup_of"] = None
        for m in by_unit.get(r["unit_id"], []):
            if (m["raw"] and len(m["raw"]) >= 3 and m["raw"] in r["quote"]) or overlap(r["quote"], m["ctx"]):
                r["dup_of"] = m["id"]
                break

    items = mech + reading
    # 反映の遅れ
    cache_path = D / "lag_cache.json"
    cache = json.loads(cache_path.read_text()) if cache_path.exists() else {"text": {}, "pending": {}}
    docs, lawctx = {}, {}

    def doc(lid, asof):
        if (lid, asof) not in docs:
            if len(docs) > 200:
                docs.clear()
            if asof == "now":
                docs[(lid, asof)] = ET.parse(F.current_paths()[lid]).getroot()
            else:
                j = get_json(f"{API}/law_data/{lid}?asof={asof}&law_full_text_format=xml")
                docs[(lid, asof)] = ET.fromstring(base64.b64decode(j["law_full_text"]))
        return docs[(lid, asof)]

    def text(lid, asof, key):
        ck = f"{lid}|{asof}|{key}"
        if ck not in cache["text"]:
            if a.offline:
                return "?"
            try:
                cache["text"][ck] = provision_text(doc(lid, asof), key)
            except Exception as e:  # noqa: BLE001
                print("取り寄せられない", ck, str(e)[-80:], flush=True)
                cache["text"][ck] = "?"
        return cache["text"][ck]

    def pending(lid):
        if lid not in cache["pending"]:
            if a.offline:
                return []
            try:
                revs = get_json(f"{API}/law_revisions/{lid}").get("revisions", [])
            except Exception:  # noqa: BLE001
                return []
            cache["pending"][lid] = [r.get("amendment_law_num") for r in revs
                                     if r.get("current_revision_status") == "UnEnforced"]
        return cache["pending"][lid]

    n_checked = 0
    for x in items:
        x["lag"] = None
        if x["family"] != "reference" or x.get("dup_of"):
            continue
        src, v = x["law"], ver[x["law"]]
        asof = max(f"{v[:4]}-{v[4:6]}-{v[6:]}", EARLIEST)
        checks = []
        if x["source"] == "mechanical" and x["target"][0] and x["target"][1] and x["target"][0] != src \
                and ver.get(x["target"][0], "") > v:
            t, k = x["target"]
            then = text(t, asof, k)
            checks.append({"law": t, "key": k, "existed_then": then not in (None, "?"), "unknown": then == "?"})
            changed = [c for c in checks if c["existed_then"] or c["unknown"]]
        elif x["source"] == "reading":
            if src not in lawctx:
                if len(lawctx) > 50:
                    lawctx.clear()
                lawctx[src] = Law(src, skip_amend=True)
            L = lawctx[src]
            n = next((i for i, u in enumerate(L.units) if u["id"] == x["unit_id"]), None)
            ts = sorted({(t, k) for t, k in L.rbu.get(n, []) if t != src and ver.get(t, "") > v}) if n is not None else []
            for t, k in ts:
                now, then = text(t, "now", k), text(t, asof, k)
                checks.append({"law": t, "key": k, "same": now not in (None, "?") and now == then})
            changed = [c for c in checks if not c["same"]]
        else:
            continue
        if not checks:
            continue
        n_checked += 1
        pend = pending(src)
        x["lag"] = bool(changed or pend)
        x["lag_detail"] = {"asof": asof, "targets": checks, "pending": pend}
        if n_checked % 100 == 0:
            cache_path.write_text(json.dumps(cache, ensure_ascii=False, indent=0))
            print("反映の遅れを調べた", n_checked, flush=True)
    cache_path.write_text(json.dumps(cache, ensure_ascii=False, indent=0))

    final = [x for x in items if not x.get("dup_of")]
    summary = {
        "laws_read": laws_read, "laws_total": len(ver),
        "reading_confirmed": len(reading), "reading_dup_of_mechanical": sum(bool(r["dup_of"]) for r in reading),
        "mechanical_confirmed": len(mech), "mechanical_dup_same_unit": sum(bool(m["dup_of"]) for m in mech),
        "final": len(final),
        "final_current": sum(not x["stale"] for x in final),
        "final_stale": sum(x["stale"] for x in final),
        "lag_checked": n_checked, "lag_suspected": sum(x.get("lag") is True for x in final),
        "final_no_lag": sum(x.get("lag") is not True for x in final),
        "final_current_no_lag": sum(not x["stale"] and x.get("lag") is not True for x in final),
        "by_source": dict(Counter(x["source"] for x in final)),
        "by_family": dict(Counter(x["family"] for x in final)),
        "by_family_kind": dict(Counter(f"{x['family']}/{x['kind']}" for x in final).most_common()),
        "by_basis": dict(Counter(x["basis"] for x in final)),
        "by_severity": dict(Counter(x.get("severity") for x in final)),
        "laws_with_findings": len({x["law"] for x in final}),
        "top_laws": [[F.titles()[k], v] for k, v in Counter(x["law"] for x in final).most_common(15)],
    }
    (D / "final.json").write_text(json.dumps(final, ensure_ascii=False, indent=1))
    (D / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1))
    print(json.dumps(summary, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
