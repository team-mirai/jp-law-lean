"""確定した不整合が、e-Gov への反映の遅れで生じたものかを、参照先の過去の版と比べて見分ける。

    python3 py/survey/lag.py [--offline]

参照元の現行版が施行された日 (data/current.txt の版の日付) の時点で、参照先の条項の本文が今と同じなら、
不整合は参照元の最後の改正の時点ですでにあった。参照元を改正した人が直す機会があったので、反映の遅れではない
(not_lag)。参照先の本文がその日より後に変わっていれば、参照元の追従の改正がまだ e-Gov に載っていないだけかも
しれない (lag)。参照元に未施行の改正が e-Gov に登録されていれば、それも lag とする。

対象は、区分が引く他法令のうち、現行版が参照元より新しいものを 1 つでも持つ確定の不整合 (種類を問わない)。
過去の本文は e-Gov API v2 (law_data の asof) から取り、比べた本文を data/survey/lag_cache.json に残す。
--offline では残した本文だけを使う。結果は data/survey/lag.json。
"""
import argparse
import base64
import json
import re
import sys
import time
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pilot"))
import family as F  # noqa: E402
F.FILL_TITLES = False  # 期間 1 の依頼文を変えない (py/pilot/family.py)
from read import refs_by_unit  # noqa: E402

D = F.DATA / "survey"
API = "https://laws.e-gov.go.jp/api/2"
# e-Gov API が過去の版を返す最も古い日。参照元の現行版がこれより古いときは、この日の版と比べる
# (参照先がこの日から変わっていなければ、不整合はこの日より前からある)
EARLIEST = "2017-04-01"


def get_json(url):
    last = None
    for i in range(4):
        try:
            with urllib.request.urlopen(url, timeout=120) as r:
                return json.load(r)
        except Exception as e:  # noqa: BLE001
            last = e
            time.sleep(3 * (i + 1))
    raise RuntimeError(f"{url}: {last}")


def provision_text(root, key):
    """本則の 条/項/号 の本文 (空白を除く)。項・号を省いた鍵は条・項の全体。無ければ None"""
    a, p, i = (key.split("/") + ["", ""])[:3]
    main = root.find(".//MainProvision")
    if main is None:
        return None
    art = next((x for x in main.iter("Article") if x.get("Num") == a), None)
    if art is None:
        return None
    el = art
    if p:
        el = next((x for x in art.findall("Paragraph") if x.get("Num") == p), None)
        if el is None:
            return None
        if i:
            el = next((x for x in el.findall("Item") if x.get("Num") == i), None)
            if el is None:
                return None
    return re.sub(r"\s", "", "".join(el.itertext()))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--offline", action="store_true")
    a = ap.parse_args()
    units = json.loads((D / "units.json").read_text())
    rbu = refs_by_unit(units, "survey")
    ver = {line.split("_")[0]: line.split("_")[1] for line in (F.DATA / "current.txt").read_text().split()}
    items = [x for x in json.loads((D / "confirmed.json").read_text())["items"] if x["confirmed"]]
    cache_path = D / "lag_cache.json"
    cache = json.loads(cache_path.read_text()) if cache_path.exists() else {"text": {}, "pending": {}}
    docs = {}

    def doc(lid, asof):
        if (lid, asof) not in docs:
            if asof == "now":
                docs[(lid, asof)] = ET.parse(F.current_paths()[lid]).getroot()
            else:
                j = get_json(f"{API}/law_data/{lid}?asof={asof}&law_full_text_format=xml")
                docs[(lid, asof)] = ET.fromstring(base64.b64decode(j["law_full_text"]))
        return docs[(lid, asof)]

    def text(lid, asof, key):
        """取り寄せられなければ "?" (比べられないので、反映の遅れの疑いありに倒す)"""
        ck = f"{lid}|{asof}|{key}"
        if ck not in cache["text"]:
            if a.offline:
                sys.exit(f"--offline だが本文が残っていない: {ck}")
            try:
                cache["text"][ck] = provision_text(doc(lid, asof), key)
            except RuntimeError as e:
                print("取り寄せられない", ck, str(e)[-60:])
                cache["text"][ck] = "?"
        return cache["text"][ck]

    def pending(lid):
        if lid not in cache["pending"]:
            if a.offline:
                sys.exit(f"--offline だが改正履歴が残っていない: {lid}")
            revs = get_json(f"{API}/law_revisions/{lid}").get("revisions", [])
            cache["pending"][lid] = [r.get("amendment_law_num") for r in revs
                                     if r.get("current_revision_status") == "UnEnforced"]
        return cache["pending"][lid]

    out = {}
    for x in items:
        src = x["law"]
        targets = sorted({(t, k) for t, k in rbu.get(x["unit"], []) if t != src and ver.get(t, "") > ver[src]})
        if not targets:
            continue
        v = ver[src]
        asof = max(f"{v[:4]}-{v[4:6]}-{v[6:]}", EARLIEST)
        checks = []
        for t, k in targets:
            now, then = text(t, "now", k), text(t, asof, k)
            checks.append({"law": t, "key": k, "asof": asof, "same": now not in (None, "?") and now == then,
                           "now_missing": now is None, "then_missing": then is None})
        pend = pending(src)
        changed = [c for c in checks if not c["same"]]
        out[x["id"]] = {"law": src, "source_version": v, "targets": checks, "pending_amendments": pend,
                        "lag": bool(changed or pend),
                        "why": ("参照元に未施行の改正が登録されている" if pend else
                                "参照先の本文が、参照元の現行版の施行日より後に変わった" if changed else
                                "参照先の本文は、参照元の現行版の施行日から変わっていない")}
        cache_path.write_text(json.dumps(cache, ensure_ascii=False, indent=0))
    (D / "lag.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    n = sum(v["lag"] for v in out.values())
    print(f"調べた {len(out)} 件  反映の遅れの疑い {n}  疑いなし {len(out) - n}")
    from collections import Counter
    print(Counter((v["law"], v["lag"]) for v in out.values()))


if __name__ == "__main__":
    main()
