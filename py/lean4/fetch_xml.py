"""確定のある法令の XML を、基準日の版を指定して e-Gov 法令 API v2 から取得する。

一括ダウンロード (all_xml.zip) は日々更新されるので、後日取ると版が変わる。API は版 ID
(`<法令ID>_<施行日>_<改正法令ID>`) を指定して取れるので、`data/current.txt` に記録した基準日 (2026-12-08) の版と
同じものが手に入る。`law_file/xml/<版ID>` は一括ダウンロードと同じ形の XML を返すので、そのまま
一括ダウンロードと同じ配置 (`data/xml/<版ID>/<版ID>.xml`) に書く。既にあるファイルは取り直さない。
(`law_data/<版ID>` の応答の `<law_full_text>` から取り出しても区分の文言は同じになることを 2 法令で確かめたが、
`law_data` は一部の版 ID (346AC… など) で 404 を返したので `law_file` を使う)

使い方: python3 py/lean4/fetch_xml.py [法令ID ...]   (省略時は data/full/final.json の法令と、その参照先の法令)
"""
import json
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
XML = ROOT / "data" / "xml"
API = "https://laws.e-gov.go.jp/api/2/law_file/xml/{rev}"


def revisions():
    out = {}
    for line in (ROOT / "data" / "current.txt").read_text().split():
        rev = line.split("/")[0]
        out[rev.split("_")[0]] = rev
    return out


def needed():
    final = json.loads((ROOT / "data" / "full" / "final.json").read_text())
    laws = {x["law"] for x in final}
    for x in final:
        t = x.get("target")
        if isinstance(t, list) and t and isinstance(t[0], str) and len(t[0]) == 15:
            laws.add(t[0])
    return laws


def fetch(rev):
    dest = XML / rev / f"{rev}.xml"
    if dest.exists():
        return rev, "cached"
    for attempt in range(5):
        try:
            req = urllib.request.Request(API.format(rev=rev), headers={"User-Agent": "jp-law-lean"})
            body = urllib.request.urlopen(req, timeout=120).read()
            if b"<Law " not in body[:2000] or b"</Law>" not in body[-200:]:
                raise ValueError("not a law XML")
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(body)
            return rev, "ok"
        except Exception as e:  # noqa: BLE001
            err = e
            time.sleep(2 * (attempt + 1))
    return rev, f"error {err}"


def main():
    revs = revisions()
    laws = sys.argv[1:] or sorted(needed())
    todo = [revs[l] for l in laws if l in revs]
    missing = [l for l in laws if l not in revs]
    print(f"laws {len(laws)}  with revision {len(todo)}  unknown {missing[:5]}", flush=True)
    bad = []
    with ThreadPoolExecutor(4) as ex:
        for i, (rev, st) in enumerate(ex.map(fetch, todo)):
            if st.startswith("error"):
                bad.append((rev, st))
            if i % 200 == 0:
                print(i, rev, st, flush=True)
    print(f"done {len(todo) - len(bad)}  failed {len(bad)} {bad[:5]}")
    if bad:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
