静的に追跡した結果、**同じ木・同じ非負整数のキーを渡す限り、`resolve_in_tree` と Lean の `resolve` の分岐に直接の不一致は見つかりませんでした。** とくに、項を省略した号の扱いは両者で一致します。ただし、**両者が一致して誤るケース、Lean に渡すまでに木やキーが変わるケース、そもそも定理が生成されないケース**があります。以下の入力は反例であり、実データでの発生件数を意味しません。

### Lean の命題と Python の判定

1. **major — 削除済みの号しかなくても「実在」の定理が通る。** `py/extract.py:resolve_in_tree`、`lean/JpLaw/Basic.lean:resolve, St.resolved`

   ```python
   return "ok_ambiguous" if any(find_child(pp.children, item_no) for pp in art.children) else "missing_item"
   ```
   ```lean
   else if rest.any (fun pp => (findItem pp.items ik).isSome) then .ambiguous
   ```
   ```lean
   | .ambiguous => true
   ```

   **入力:** 第十条第一項には号がなく、第二項にだけ「一　削除」がある。参照は「第十条第一号」。**期待:** どの項と解しても有効な第一号はない。**実際:** Python は `ok_ambiguous`、Lean は `.ambiguous` で実在チェック成功。報告書が限界とする「複数の項にまたがる場合」ではなく、**候補が一つで、その一つが削除済み**でも通る。非先頭項の検索が `del` を見ないためである。

2. **major — 項番号の変換で Python の不存在が Lean の実在に反転し得る。** `py/extract.py:build_articles, resolve_in_tree, tree_json`、`lean/JpLaw/Basic.lean:findPara`

   ```python
   plo, phi = parse_num_range(p.get("Num", "1"))
   pn = Node(plo, phi, "paragraph")
   ```
   ```python
   p = find_child(art.children, (para_no,))
   ```
   ```python
   "p": [{"lo": p.lo[0], "hi": p.hi[0], "del": p.deleted,
   ```
   ```lean
   ps.find? (fun p => decide (p.lo ≤ n) && decide (n ≤ p.hi))
   ```

   **入力:** 抽出器が受理する `<Paragraph Num="2_1">` だけを持つ第一条に対して `1/2/` を検査する。**期待:** 対応しない番号形式なら拒否し、少なくとも両側で同じ木を検査する。**実際:** 抽出時の `(2,)` は `(2,1)` に一致せず `missing_paragraph`。JSON には `[0]` 成分の `2` しか残らず、Lean は `.ok`。この負の定理はビルドに失敗する。**実コーパスにこの項番号があるという指摘ではない**が、変換が意味を保存するための「項番号は単成分」という前提をコードは検査していない。

3. **major — 「次条なし」の定理は、参照元の条さえ存在しなくても真になる。** `py/gen_lean.py:main`、`lean/JpLaw/Basic.lean:artIndex`

   ```python
   stmt = f"(artIndex T_{lid} {ak}).getD 0 + 1 = T_{lid}.length"
   ```
   ```lean
   t.findIdx? (fun a => lexLe a.lo k && lexLe k a.hi)
   ```

   **入力:** 生成器への木は第一条だけ、`no_antecedent` レコードは `loc.art="99", target="next-article"`。**期待:** 第九十九条が実在し、かつ最後であることを証明できず、検証失敗。**実際:** `none.getD 0 + 1 = 1` で定理が通る。前方向にも同型の穴がある。

   ```python
   stmt = f"((artIndex T_{lid} {ak}).getD 1000) < {need}"
   ```

   存在しない参照元の「前千一条」なら `1000 < 1001` が真。これはカーネルの問題ではなく、生成した命題に参照元の存在条件がない問題である。

4. **major — 未証明の `no_antecedent` が警告もなく落ちる。** `py/extract.py:relative_base`、`py/gen_lean.py:main`

   ```python
   return {"status": "no_antecedent", "target": f"prev-{need}-item"}, None
   ```
   ```python
   if r["loc"]["scope"] != "main" or art == "-":
       continue
   ```
   ```python
   elif tgt == "next-paragraph":
       stmt = f"((findArt T_{lid} {ak}).map (fun a => a.paras.length)).getD 0 = (paraIndex T_{lid} {ak} {r['loc']['para']}).getD 1000 + 1"
   else:
       continue
   ```

   **入力:** 本則第一条第一項第一号に「前号に掲げる者」、または原始附則第一条第一項に「前項の規定」。**期待:** 抽出した先行要素なしのレコードに対し、定理か、明示的な未証明記録が残る。**実際:** 前者の `prev-1-item` には生成分岐がなく、後者はスコープ条件で落ちる。いずれも `index["noante"]` に入らない。18 という定理数だけでは、このクラスの検証率は分からない。

5. **major — 明示的に自法令を指定した参照まで他法令で救済し、Lean は入れ替え後のキーしか証明しない。** `py/extract.py:extract_unit`、`py/resolve.py:main`、`py/gen_lean.py:main`

   ```python
   if not direct or cls == "internal":
   ```
   ```python
   for lawv in seen_ext[-3:]:
       if lawv != (val if cls == "external" else None):
           alts.append([lawv, key_str(full)])
   ```
   ```python
   r["status"] = "ok_alt"
   r["alt_used"] = [law, k]
   ```
   ```python
   law, k = r["alt_used"]
   law = lid if law == "internal" else law
   which = "suppl" if r.get("suppl") else "main"
   g[(law, which)].append(k)
   ```

   **入力:** 同じ項に「民法第一条を適用する。この法律第九十九条の規定による。」自法令には第九十九条がなく、民法にはある。**期待:** 「この法律」に解釈の余地はなく、自法令の不存在を報告。**実際:** `direct` でも `cls == "internal"` が真なので民法を候補にし、`ok_alt`。Lean が証明するのは**民法**第九十九条の実在である。報告書の「解釈が割れる参照」に限定された処理ではない。

6. **major — 通常の木参照も生成時に黙って捨てられ、ビルド成功は網羅性検査にならない。** `py/gen_lean.py:main`

   ```python
   if kind == "suppl_local":
       continue
   ```
   ```python
   for (law, which), keys in sorted(g.items()):
       if law not in laws:
           continue
   ```
   ```python
   for (_, law, which, r) in fails_by_src.get(lid, []):
       if law not in laws:
           continue
   ```

   **入力:** 原始附則内の `suppl_local, missing_item` が一件。別例として、解決済み JSON に `external, ok, law=B` が残り、生成時には B の JSON がない場合。**期待:** 少なくとも「入力一件、証明ゼロ、除外理由一件」と照合できること。**実際:** いずれもキーを含む命題も除外記録も出ない。前者の**正例**の除外は報告書に記載があるが、分岐は**負例**も丸ごと除く。後者は古い中間生成物などによる参照整合性違反まで隠す。なお、空リストなら `checkGroupsT` は真だが、生成器には `if pairs:` があるので、ここで起きるのは空の成功定理の生成ではなく**定理そのものの不生成**である。

### 参照抽出の見逃し・誤検出

7. **major — 単独の「同条・同項・同号」は、照応先を得ても検査されない。** `py/extract.py:extract_unit`

   ```python
   if rel.startswith("同"):
       src = {"同条": recent["art"], "同項": recent["para"], "同号": recent["item"]}[rel]
   ```
   ```python
   only_rel = not (g["art"] or g["para"] or g["item"])
   ```
   ```python
   if g["rel"] and only_rel:
       continue
   ```

   **入力:** 「第三条を適用する。同条の規定による。」**期待:** 出現として二つの参照を記録し、同条についても解決結果を残す。**実際:** 二つ目は `base` を構成した後 `continue`。`relative_base` を通る「前条」と異なり、`relative` レコードすら出ない。また `recent` は `extract_unit` ごとのローカル変数なので、前の号にしか先行詞がない「同条第二項」は `src is None` で全体が落ちる。報告書の「同条」を解決した件数・範囲にはそのまま含められない。

8. **major — 「次項」「次号」「前二条」等は、指す位置さえあれば削除済みでも `ok`。** `py/extract.py:relative_base, extract_unit`

   ```python
   return {"status": "ok", "target": str(t.lo[0])}, (a.lo, t.lo[0], None)
   ```
   ```python
   return {"status": "ok", "target": "next-item"}, None
   ```
   ```python
   if need > 1 or rel == "前各条":
       return {"status": "ok", "target": f"prev-{need}-article"}, None
   ```
   ```python
   if g["rel"] and only_rel:
       continue
   ```

   **入力:** 第一項「次項に規定する者」、第二項「削除」。同様に第一号から削除済みの次号を参照する場合、第三条で「前二条」とし第二条が削除の場合。**期待:** 削除済みの対象を検出する。**実際:** 上記の経路は `t.deleted` を調べず `ok` を記録し、単独相対参照なので後段の木検査もない。

9. **major — 一つの範囲ノードを「前二条」の一条分と数える。** `py/extract.py:build_articles, relative_base`、`py/gen_lean.py:main`

   ```python
   lo, hi = parse_num_range(art.get("Num", "0"))
   n = Node(lo, hi, "article", text_of(art.find("ArticleTitle")))
   ```
   ```python
   if u.art_idx < need:
       return {"status": "no_antecedent", "target": f"prev-{need}-article"}, None
   ```
   ```python
   stmt = f"((artIndex T_{lid} {ak}).getD 1000) < {need}"
   ```

   **入力:** XML の先頭が `Article Num="1:2"`「第一条及び第二条　削除」、その次の第三条に「前二条」。**期待:** 対象は第一条と第二条で、問題は削除であって条番号が二つ存在しないことではない。**実際:** 第三条のノード添字は `1` なので `1 < 2` により `no_antecedent`。Lean も**圧縮ノードの添字**について同じ不等式を証明する。報告書注1の数え方が、単なる規模統計でなく相対参照の意味に漏れている。

10. **major — 読替え規定の実質的な参照を引用符ごと消す。** `py/extract.py:strip_quotes, process_law`

    ```python
    out.append("〓" if depth else ch)
    ```
    ```python
    u.text = strip_quotes(u.raw)
    extract_unit(result, ctx, u, suppl_nodes, relative_only=False)
    ```

    **入力:** 「第二条中『…』」型の読替えで、実際のかぎ括弧を使って `第二条中「当該額」とあるのは「第九十九条に規定する額」と読み替える。` とし、第九十九条は存在しない。**期待:** 少なくとも読替え**後**の規範に導入される参照を検査するか、対象外と明記する。**実際:** 第二条は残るが第九十九条は `〓` 列になり、欠落を検出できない。「本則はすべて検査した」の反例である。

11. **major — 条を置かない本則の本文は一件も走査しない。** `py/extract.py:build_articles, process_law`

    ```python
    for art in provision_el.iter("Article"):
    ```
    ```python
    for u in iter_units("main", arts, art_nodes):
    ```
    ```python
    fake_el = ET.Element("Article")
    for p in sp.findall("Paragraph"):
        fake_el.append(p)
    ```

    **入力:** 単項の命令で、`MainProvision > Paragraph > ParagraphSentence > Sentence` に「民法第九千条の規定による。」とある。`Article` 要素はない。**期待:** 条番号のない本則でも、少なくとも明示的な他法令参照は検査する。**実際:** `arts=[]` で本文の走査はゼロ。条なし XML 用の代替処理は `sp`（附則）にしかない。本則の項数からも落ちる。

12. **major — 条を置かない原始附則では、明示的な「第N項」が落ちる。** `py/extract.py:process_law, extract_unit`

    ```python
    units = iter_units(scope, [(fake, fake_el)], [fake], no_article=True)
    ```
    ```python
    if art_key is None:
        if cls != "internal" or u.no_article:
            last_by_gid[my_gid] = {"end": cm.end(), "full": None, "ctx": (cls, val), "suppl": suppl}
            continue
    ```

    **入力:** 二項だけの原始附則の第二項に「附則第三項の規定による。」**期待:** 同じ附則に第三項がないことを検出。**実際:** 仮想条を作って項を持たせているにもかかわらず、`no_article=True` で木を引く前に破棄する。

13. **major — 「第N条から第M条まで」は両端しか検査しない。** `py/extract.py:extract_unit`

    ```python
    for m in START_RE.finditer(text):
    ```
    ```python
    if CONNECTOR_RE.match(btw):
        inherit = L
    ```
    ```python
    full = (art_key, para_key, item_key)
    ```

    **入力:** 「第三号から第五号までに掲げる者」。第三号・第五号は有効、第四号は「削除」。**期待:** 範囲内に削除済みの号を含むことを、一点指定の削除参照と区別してでも記録する。**実際:** `から` は継承を起こすだけで、構成するキーは第三号と第五号だけ。両端が `ok` なら中間は検査されない。Lean の両端の実在証明も範囲の検証ではない。

14. **major — 略称の有効範囲を無視して、最初の定義を法令全体に適用する。** `py/extract.py:law_abbrevs, process_law`

    ```python
    ab.setdefault(m.group(2), lawnums.get(ln, "LN:" + ln))
    ```
    ```python
    body_text = strip_quotes_light(text_of(root.find("LawBody")))
    abbrev = law_abbrevs(body_text, title, law_id, titles, lawnums)
    ```

    **入力:** 第一章に `甲法（令和元年法律第一号。この章において以下「法」という。）`、第二章に同じ形式で乙法を「法」と定義する。第二章に「法第十条」とあり、第十条は甲法にだけ存在する。**期待:** 乙法への壊れた参照。**実際:** 一つの辞書に `setdefault` するので最初の甲法が残り、`ok`。章・条ごとの局所定義だけでなく、後に出現する定義も前の本文から見えてしまう。

15. **major — XML に記載された略称を集めた直後に全件捨てる。** `py/extract.py:build_index, classify_prefix, extract_unit`

    ```python
    titles.setdefault("ABBR:" + a, law_id)
    ```
    ```python
    titles = {k: v for k, v in titles.items() if not k.startswith("ABBR:")}
    ```
    ```python
    if seg.endswith(LAWISH_END) or EXT_NUMBERED.search(seg):
        return ("unknown_external", seg[-14:])
    ```
    ```python
    else:
        continue
    result["refs"].append(rec)
    ```

    **入力:** 索引元に `<LawTitle Abbrev="甲特措法">…正式題名…</LawTitle>`、他法令の本文にローカル定義なしで「甲特措法第九十九条」。**期待:** 一意な XML 略称で法令を特定し、条の有無を調べる。**実際:** 略称は返却前に消え、「法」で終わるので `unknown_external`、最終的には参照レコード自体がない。これは「現行データにない」件数にも現れない。

16. **major — 旧字体の枝番号を正しく読んだ後、構造検査だけが誤報する。** `py/extract.py:branch_num, structural_checks`

    ```python
    return tuple(kanji_num(p) for p in re.split("[のノ]", s))
    ```
    ```python
    mt = re.match(r"第(" + K + r"条(?:の" + K + r")*)", a.title)
    if mt and branch_num(mt.group(1).replace("条", "")) != a.lo:
    ```

    **入力:** `<Article Num="3_2"><ArticleTitle>第三条ノ二</ArticleTitle>…`。**期待:** 表示と XML 番号は一致。**実際:** 検査用の正規表現は `の` だけを許し、かつ前方一致なので「第三条」だけを採用する。`(3,) != (3,2)` により `title_num_mismatch`。報告書が挙げる STRUCT の誤検出を具体的に説明できる。

### 集計・リンター・報告書への影響

17. **major — 「抽出した参照」は、同じ一出現を二回数え得る。** `py/extract.py:extract_unit`、`py/lint.py:main`

    ```python
    result["refs"].append({"loc": loc, "raw": raw_s, "ctx": ctx_s, "kind": "relative", "rel": rel, **rec})
    ```
    ```python
    only_rel = not (g["art"] or g["para"] or g["item"])
    ```
    ```python
    result["refs"].append(rec)
    ```
    ```python
    print(f"# {res['title']} ({res['lawnum']}): 参照 {len(res['refs'])} 件を検査、指摘 {len(issues)} 件（未施行条への参照 {len(info)} 件は除外）")
    ```

    **入力:** 第二条に一度だけ「前条第三項」。第一条はあるが第三項はない。**期待:** 一つの出現に対する `missing_paragraph`。**実際:** 同じ `raw="前条第三項"` と同じ `loc` で、第一条の存在について `relative/ok`、完全なキーについて `internal/missing_paragraph` の二レコードが出る。リンターは「参照 2 件」と表示する。したがって、1,298,008 がレコード数なら、それを本文中の参照**出現数**とは解釈できない。

18. **major — 6,335 の「不存在定理数」と候補の「件数」は単位が違う。** `py/gen_lean.py:main`

    ```python
    sig = (law, which, r["target"], r["status"])
    if sig in seen:
        continue
    seen.add(sig)
    ```
    ```python
    keys = sorted(set(keys))
    npos += len(keys)
    ```

    **入力:** 同じ法令の第一条と第二条がともに「民法第九千条」を参照し、どちらも不存在。**期待:** 誤記候補は二箇所、不存在を示す相異なる命題は一つ。**実際:** 負例は一件だけ `index["negative"]` に入り、二箇所目の `loc` は残らない。反対に参照**元法令**を変えると、同じ対象への同じ命題でも別に数える。報告書の R-INT・EXT・SUP の母集団の和は定理数と同じ 6,335 だが、定理数だけから**本文中の候補箇所数**とは結論できない。正例の「重複除去」も全法令横断ではなく参照元法令・参照先の木ごとである。

19. **major — 改正法附則の「参照 3,610 件」は提示された抽出処理からは数えられない。** `py/extract.py:process_law`、`py/resolve.py:main`

    ```python
    if sp.get("AmendLawNum") or sp.get("Extract") == "true":
        continue
    ```
    ```python
    if r.get("suppl") and laws[tgt].get("suppl_extract"):
        r["status"] = "suppl_extract_skip"
    ```

    **入力:** 改正法附則 `SupplProvision AmendLawNum="…"` の本文に参照が十個ある法令。**期待:** 「抽出したが検査していない十件」とするなら、少なくとも出現を数える。**実際:** 附則要素ごとスキップするので、その本文から得る参照はゼロ。`suppl_extract_skip` は逆向き、つまり**参照先**の附則が抄である場合の状態であり、改正法附則**内にある**参照数の根拠にはならない。別の計数処理がなければ注2の内訳は支持されない。

20. **major — 二重読解集計は候補 ID の重複を排除せず、未読・片読も検査しない。** `py/aggregate.py` モジュール本体

    ```python
    for x in (b.get("r1") or {}).get("results", []):
        c = cands.get(x["id"])
        if not c:
            continue
        y = r2.get(x["id"])
        ok = x["verdict"] == "real_error" and y is not None and y["verdict"] == "real_error" and y["agree"]
        rows.append({**c, "r1": x, "r2": y, "confirmed": ok, "severity": y.get("severity") if ok else None})
    ```
    ```python
    n = len(v); r1 = sum(r["r1"]["verdict"] == "real_error" for r in v); cf = sum(r["confirmed"] for r in v)
    ```

    **入力:** 候補 A、B のうち、A の合意済み判定を二バッチに入れ、B を入れない。**期待:** 一件の重複・一件の欠測として集計を止める。**実際:** `judged 2 of 2`、確定二件になり得る。また `r1=real_error` で `r2` を欠くものは「未完了」でなく、分母に入った未確定になる。475・98 が実際に誤っているとまでは言えないが、このコードはその前提となる一意性・読解完了を保証しない。

21. **major — リンターは原始附則の壊れた自己参照を、抽出できた場合も指摘しない。** `py/extract.py:extract_unit`、`py/lint.py:lint`

    ```python
    st = resolve_in_tree(u.main_nodes, full)
    kind = "suppl_to_main"
    ```
    ```python
    st = resolve_in_tree(u.art_nodes, full)
    kind = "suppl_local"
    ```
    ```python
    if st in BAD and r["kind"] in ("internal", "external", "suppl_internal"):
    ```

    **入力:** 原始附則第一条に「第九十九条の規定による。」、本則に第九十九条はない。**期待:** 原始附則から本則への不存在をリンターが表示。**実際:** 抽出結果は `suppl_to_main/missing_article` だが、許可リストにないため指摘ゼロ。`suppl_local` の負例も同様。抽出・Lean・リンターは同じ候補集合を検査していない。

22. **major — 「未施行」の救済条件が報告より広く、附則を別の木で救済する。** `py/lint.py:lint`、`py/future.py:future_tree, resolves_in_future`

    ```python
    issues.append({"type": "not_yet_in_force" if st.startswith("missing_") and resolves_in_future(tl, r["target"]) else st, "ref": r})
    ```
    ```python
    main = ET.parse(path).getroot().find(".//MainProvision")
    return [a for a, _ in E.build_articles(main)] if main is not None else None
    ```
    ```python
    return E.resolve_in_tree(t, parse_key(target)) not in BAD
    ```

    **入力:** 本則から「附則第三条第二項」を参照。附則第三条はあるが第二項はなく、将来版の**本則**第三条第二項はある。**期待:** 附則の `missing_paragraph` のまま。**実際:** `missing_` は項・号にも一致し、将来版検索に附則フラグはなく、本則で成功して「未施行」として非表示になる。報告書の「救済を現行版に**条が無い**場合に限った」と一致しない。

23. **major — 履歴二分探索には単調性がなく、壊した改正を取り違える。** `py/origin.py:first_true, trace, source_has`

    ```python
    if pred(revs[mid]):
        hi = mid
    else:
        lo = mid + 1
    ```
    ```python
    tb = first_true(trevs, t_bad)
    sh = first_true(srevs, s_has)
    ```
    ```python
    return raw in E.strip_quotes(E.text_of(el))
    ```

    **入力:** 時系列四版で参照先が `[不存在, 実在, 実在, 削除]`、参照元の文言は全版にある。**期待:** 初版から既に不成立で、一度成立した後、第四版で再び壊れた、と区別する。**実際:** `first_true` は添字 3 を返し、初版の不存在を見ずに `broke_later` と分類し得る。また `source_has` は項・号・参照先法令を見ず、条全体の部分文字列検索なので、旧版の**別の項**に同じ「第三条」があっても参照文言が先在したことになる。6章の「後から壊れた／履歴前から壊れていた」は、この処理だけでは確定できない。

24. **minor — 括弧検査は個数しか比べず、重複語検査には必ず自己除外される候補がある。** `py/textchecks.py:check` およびモジュール定数

    ```python
    o, c = outside.count("（"), outside.count("）")
    qo, qc = txt.count("「"), txt.count("」")
    if o != c or qo != qc:
    ```
    ```python
    REPEAT_OK = re.compile(r"(内でできる|でできる限り|負ののれん|ゆでがに|ででき|がが|ののしる|にに対|のの字|ないない尽|もものふ|ももの節)")
    ```
    ```python
    win = txt[max(0, m.start() - 25):m.end() + 25]
    if REPEAT_OK.search(win):
        continue
    ```

    **入力:** `対象者）をいう（。`、または `申請者がが提出する。`。**期待:** 前者は開く前に閉じており、後者は助詞の重複。**実際:** 前者は個数が等しく無報告。後者は検出対象の `がが` 自身が必ず許可パターンに一致して無報告。したがって 149 件・3 件は各検出器が**出力した候補数**としてはあり得るが、括弧不整合や対象重複語を網羅した数ではない。