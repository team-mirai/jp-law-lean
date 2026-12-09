import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

API = "https://openrouter.ai/api/v1"
MAX_ATTEMPTS = 2


def env_files():
    """リポジトリ直下と、worktree の場合は本体のチェックアウト直下の .env.local"""
    root = Path(__file__).resolve().parent.parent
    yield root / ".env.local"
    try:
        common = subprocess.run(["git", "-C", str(root), "rev-parse", "--path-format=absolute", "--git-common-dir"],
                                capture_output=True, text=True, check=True).stdout.strip()
        yield Path(common).parent / ".env.local"
    except (OSError, subprocess.CalledProcessError):
        pass


def load_key():
    key = os.environ.get("OPENROUTER_API_KEY", "").strip()
    for f in ([] if key else env_files()):
        if f.is_file():
            for line in f.read_text().splitlines():
                k, _, v = line.partition("=")
                if k.strip() == "OPENROUTER_API_KEY" and v.strip():
                    key = v.strip().strip('"').strip("'")
                    break
        if key:
            break
    if not key:
        sys.exit("OPENROUTER_API_KEY を環境変数か .env.local に設定してください")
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
