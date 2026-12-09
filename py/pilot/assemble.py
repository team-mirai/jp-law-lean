"""二次読解で誤りとされたものを、Lean の証拠付きの誤り (faults.json) にまとめる。

    python3 py/pilot/assemble.py appi

real_error と spent_provision (役目を終えた規定に残った不整合) を残す。spent は別に数える。
証拠の種類は候補の出どころで決める: 機械チェックの候補はその検査の証拠、読解の指摘は原文の引用。
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import family as F  # noqa: E402
from read import label  # noqa: E402
from gen_lean import parse_key  # noqa: E402
from read import FAULT_TYPES  # noqa: E402

KEEP = {"real_error", "spent_provision"}
TYPES = {t for ts in FAULT_TYPES.values() for t in ts} | {"missing_target", "scope_leak", "broken_substitution"}
DEF_TYPES = {"conflict": "overlapping_definition", "cycle": "circular_definition", "scope_leak": "scope_leak"}


def norm_type(c, cat):
    """二次読解が書いた種類が決めた分類に無ければ、1 回目の分類か検査の種類から決める"""
    for t in (c.get("v_type"), c.get("type")):
        if t in TYPES:
            return t
    if c["check"] == "broken_ref":
        return "stale_numbering" if c["verdict"] == "spent_provision" else "missing_target"
    if c["check"] == "definition":
        return DEF_TYPES.get(c.get("kind"), "overlapping_definition")
    return {"bracket": "bracket", "item_gap": "missing_word", "stale_name": "abolished_body",
            "expired": "expired_deadline", "definition": "overlapping_definition",
            "yomikae": "stale_numbering" if c["verdict"] == "spent_provision" else "wrong_target"}.get(c["check"], "wrong_target")
CATS = {"reference", "wording", "logic", "outdated"}


def evidence(c, units):
    k = c["check"]
    if k == "broken_ref" and c.get("off") is not None:
        return {"kind": "brokenRef", "u": c["unit"], "off": c["off"], "raw": c["raw"], "tgt": c["target_law"],
                "which": c["tree"], "key": parse_key(c["key"]), "status": c["status"]}
    if k == "broken_ref":
        t = units[c["unit"]]["text"]
        q = c["ctx"] if c["ctx"] in t else c["raw"]
        return {"kind": "reading", "category": "reference", "u": c["unit"], "off": t.find(q), "quote": q}
    if k == "bracket":
        return {"kind": "bracket", "u": c["unit"]}
    if k == "item_gap":
        return {"kind": "itemGap", "pos": c["pos"]}
    if k == "stale_name":
        return {"kind": "staleName", "u": c["unit"], "off": c["off"], "abolished": c["abolished"]}
    if k == "expired":
        return {"kind": "expired", "u": c["unit"], "off": c["off"], "era": c["era"], "y": c["y"], "m": c["m"], "d": c["d"]}
    if k == "yomikae" and c.get("target_units"):
        return {"kind": "substMissing", "u": c["unit"], "off": c["off"], "x": c["phrase"], "targets": c["target_units"]}
    if k == "reading" and c.get("other_u") is not None and c.get("other_quote"):
        return {"kind": "reading2", "category": c.get("v_category") if c.get("v_category") in CATS else c["category"],
                "u": c["unit"], "off": c["off"], "quote": c["quote"], "u2": c["other_u"], "off2": c["other_off"],
                "quote2": c["other_quote"]}
    if k == "definition":
        t = units[c["unit"]]["text"]
        q = c["term"] if c.get("kind") == "scope_leak" else ("「" + c["term"] + "」" if "「" + c["term"] + "」" in t else c["term"])
        off = c["off"] if t.startswith(q, c["off"]) else t.find(q)
        return {"kind": "reading", "category": "logic", "u": c["unit"], "off": off, "quote": q}
    return {"kind": "reading", "category": c["category"], "u": c["unit"], "off": c["off"], "quote": c["quote"]}


def adjudicate(d, items):
    """二次読解の判定を、独立した反証の試みの結果で上書きする (adjudicated.json。区分と引用で照合)"""
    adj = json.loads((d / "adjudicated.json").read_text())["items"] if (d / "adjudicated.json").exists() else []
    used = set()
    for c in items:
        for i, a in enumerate(adj):
            if c.get("unit") == a["unit"] and (c.get("quote") == a["quote"] or c.get("raw") == a["quote"]):
                c["verdict"], c["adjudicated"] = a["verdict"], a["reason"]
                used.add(i)
    for i in sorted(set(range(len(adj))) - used):
        # 再実行で候補が出なくなった項目は、上書きするものが無いだけなので止めずに知らせる
        print("adjudicated.json の項目に当たる候補が今回は無い:", adj[i]["unit"], adj[i]["quote"], file=sys.stderr)
    return items


def main():
    fam = F.arg_family()
    d = F.out_dir(fam)
    units = json.loads((d / "units.json").read_text())
    ver = json.loads((d / "verified.json").read_text())
    adjudicate(d, ver["items"])
    out = []
    for c in ver["items"]:
        if c["verdict"] not in KEEP:
            continue
        cat = c.get("v_category") if c.get("v_category") in CATS else c["category"]
        if c["verdict"] == "spent_provision" and (c["check"] == "broken_ref" or c.get("category") == "reference"):
            cat = "reference"
        ev = evidence(c, units)
        if ev["kind"] == "reading":
            ev["category"] = cat
        u = units[c["unit"]] if c.get("unit") is not None else None
        out.append({"id": c["id"], "law": c["law"], "title": F.titles()[c["law"]],
                    "where": label(u) if u else c.get("art", ""), "unit_id": u["id"] if u else None,
                    "category": cat, "type": norm_type(c, cat),
                    "severity": c.get("v_severity") or c.get("severity"), "spent": c["verdict"] == "spent_provision",
                    "summary": c.get("reason") or "", "fix": c.get("fix") or "",
                    "source": "mech:" + c["check"] if c["check"] != "reading" else "reading:" + c.get("model", ""),
                    "verifier": c["verifier"], "first_reading": c.get("explanation") or "", "evidence": ev})
    # 同じ区分の同じ誤りを、機械チェックと読解の両方が見つけたときは 1 件にまとめる (機械チェックの証拠を優先)
    merged, by_key = [], {}
    for f in sorted(out, key=lambda f: (not f["source"].startswith("mech:"), f["id"])):
        k = (f["unit_id"], f["spent"])
        if k in by_key:
            by_key[k].setdefault("also", []).append(f["id"])
            continue
        by_key[k] = f
        merged.append(f)
    out = sorted(merged, key=lambda f: f["id"])
    (d / "faults.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    real = [f for f in out if not f["spent"]]
    print(f"確定した誤り {len(real)} (strong {sum(f['severity'] == 'strong' for f in real)})  役目を終えた規定の不整合 {len(out) - len(real)}")
    for f in out:
        print(" ", f["id"], f["category"], f["type"], f["severity"], "spent" if f["spent"] else "", f["title"][:20], f["where"], "|", f["summary"][:120])


if __name__ == "__main__":
    main()
