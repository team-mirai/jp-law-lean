import json
import os
import sys
import time
import urllib.error
import urllib.request

API = "https://openrouter.ai/api/v1"
MAX_ATTEMPTS = 2


def load_key():
    key = os.environ.get("OPENROUTER_API_KEY", "").strip()
    if not key:
        sys.exit("環境変数 OPENROUTER_API_KEY を設定してください")
    return key


def chat(key, model, prompt, max_tokens, timeout):
    body = json.dumps({
        "model": model,
        "messages": [{"role": "user", "content": prompt}],
        "max_tokens": max_tokens,
        "usage": {"include": True},
    }).encode()
    req = urllib.request.Request(
        f"{API}/chat/completions", data=body,
        headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json"})
    last = None
    for _ in range(MAX_ATTEMPTS):
        try:
            r = json.load(urllib.request.urlopen(req, timeout=timeout))
            if "error" in r:
                raise RuntimeError(json.dumps(r["error"], ensure_ascii=False)[:500])
            choice = r["choices"][0]
            if choice.get("finish_reason") == "length":
                last = f"max_tokens={max_tokens} で応答が途中で切れた"
                break
            text = (choice["message"].get("content") or "").strip()
            if not text:
                raise RuntimeError(f"空の応答 (finish_reason={choice.get('finish_reason')})")
            u = r.get("usage") or {}
            return text, {"prompt_tokens": u.get("prompt_tokens"),
                          "completion_tokens": u.get("completion_tokens"),
                          "cost": u.get("cost")}
        except urllib.error.HTTPError as e:
            last = f"HTTP {e.code}: {e.read().decode(errors='replace')[:500]}"
            if e.code < 500 and e.code != 429:
                break
        except Exception as e:
            last = str(e)
        time.sleep(5)
    raise RuntimeError(last)
