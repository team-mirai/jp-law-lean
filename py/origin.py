import base64
import json
import sys
import time
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import extract as E
from resolve import parse_key, BAD

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / "data" / "revcache"
API = "https://laws.e-gov.go.jp/api/2"


def get_json(url, dest):
    if dest.exists():
        return json.loads(dest.read_text())
    for attempt in range(4):
        try:
            with urllib.request.urlopen(url, timeout=60) as r:
                data = r.read()
            dest.write_bytes(data)
            time.sleep(0.3)
            return json.loads(data)
        except Exception:
            time.sleep(2 * (attempt + 1))
    raise RuntimeError(url)


def revisions(law_id):
    d = get_json(f"{API}/law_revisions/{law_id}", CACHE / f"rev_{law_id}.json")
    revs = [r for r in d["revisions"] if r.get("current_revision_status") in ("PreviousEnforced", "CurrentEnforced")]
    return sorted(revs, key=lambda r: (r["amendment_enforcement_date"] or "", r["law_revision_id"]))


def revision_root(rid):
    d = get_json(f"{API}/law_data/{rid}?law_full_text_format=xml", CACHE / f"ld_{rid}.json")
    return ET.fromstring(base64.b64decode(d["law_full_text"]))


def main_arts(root):
    m = root.find(".//MainProvision")
    return E.provision_articles(m) if m is not None else ([], False)


def target_status(rid, key):
    arts, _ = main_arts(revision_root(rid))
    return E.resolve_in_tree([a for a, _ in arts], key)


def source_has(rid, loc, raw):
    arts, no_article = main_arts(revision_root(rid))
    for a, el in arts:
        if ("-" if no_article else E.key_str((a.lo, None, None)).split("/")[0]) != loc["art"]:
            continue
        for p in el.findall("Paragraph"):
            if E.parse_num_range(p.get("Num", "1"))[0][0] != loc["para"]:
                continue
            unit = p if not loc.get("item") else next(
                (it for it in p.findall("Item") if "_".join(map(str, E.parse_num_range(it.get("Num", "1"))[0])) == loc["item"]), None)
            return unit is not None and raw in E.strip_quotes(E.text_of(unit))
    return False


def first_true(revs, pred):
    lo, hi = 0, len(revs)
    while lo < hi:
        mid = (lo + hi) // 2
        if pred(revs[mid]):
            hi = mid
        else:
            lo = mid + 1
    return lo


def trace(c, target_key):
    key = parse_key(target_key)
    trevs = revisions(c["tgt_law"])
    srevs = revisions(c["src_law"])
    if not trevs or not srevs:
        return {"origin": "no_history"}
    t_bad = lambda r: target_status(r["law_revision_id"], key) in BAD
    s_has = lambda r: source_has(r["law_revision_id"], c["loc"], c["raw"])
    if not t_bad(trevs[-1]):
        return {"origin": "target_ok_in_latest_revision"}
    if not s_has(srevs[-1]):
        return {"origin": "source_text_not_found"}
    tb = first_true(trevs, t_bad)
    sh = first_true(srevs, s_has)
    out = {"target_revisions": len(trevs), "source_revisions": len(srevs),
           "history_from": min(trevs[0]["amendment_enforcement_date"], srevs[0]["amendment_enforcement_date"])}
    if tb == 0 and sh == 0:
        out["origin"] = "before_history"
        return out
    if tb > 0:
        br = trevs[tb]
        out["broken_by"] = {"date": br["amendment_enforcement_date"], "law": br["amendment_law_title"],
                            "num": br["amendment_law_num"]}
        src_at_break = [r for r in srevs if r["amendment_enforcement_date"] < br["amendment_enforcement_date"]]
        if src_at_break and s_has(src_at_break[-1]):
            out["origin"] = "broke_later"
            return out
    if sh > 0:
        ar = srevs[sh]
        out["written_by"] = {"date": ar["amendment_enforcement_date"], "law": ar["amendment_law_title"],
                             "num": ar["amendment_law_num"]}
        out["origin"] = "wrong_when_written" if tb == 0 or srevs[sh]["amendment_enforcement_date"] >= trevs[tb]["amendment_enforcement_date"] else "broke_later"
        return out
    out["origin"] = "broke_later" if tb > 0 else "before_history"
    return out


def lookup_key(c):
    ex = json.loads((ROOT / "data" / "extracted" / f"{c['src_law']}.json").read_text())
    for r in ex["refs"]:
        if r["raw"] == c["raw"] and r["loc"].get("art") == c["loc"].get("art") and r["loc"].get("para") == c["loc"].get("para") \
                and r["status"] not in ("ok", "ok_alt") and isinstance(r.get("target"), str) and "/" in r["target"]:
            return r["target"], r.get("law") or c.get("tgt_law")
    return None, None


def main():
    CACHE.mkdir(parents=True, exist_ok=True)
    confirmed = [r for r in json.loads((ROOT / "data" / "final.json").read_text())
                 if (r["final"] or r["stale"]) and r["cls"] in ("R-INT", "R-EXT")]
    out = []
    for c in confirmed:
        tk, tl = lookup_key(c)
        if tl and not c.get("tgt_law"):
            c["tgt_law"] = tl
        if not tk or not c.get("tgt_law"):
            continue
        try:
            r = trace(c, tk)
        except Exception as e:
            r = {"origin": "error", "error": str(e)[:200]}
        r.update({"id": c["id"], "src_title": c["src_title"], "raw": c["raw"], "tgt_title": c.get("tgt_title")})
        print(json.dumps(r, ensure_ascii=False), flush=True)
        out.append(r)
    (Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "data" / "origins.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
