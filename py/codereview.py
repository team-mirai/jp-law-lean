import sys
import concurrent.futures as cf
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
from openrouter import load_key, chat

OUT = ROOT / "data" / "codereview"
MODELS = ["google/gemini-4-argon", "openai/gpt-6.2-astra"]
FILES = ["REPORT.md", "py/extract.py", "py/resolve.py", "py/gen_lean.py", "lean/JpLaw/Basic.lean",
         "py/lint.py", "py/future.py", "py/origin.py", "py/textchecks.py", "py/aggregate.py"]

PROMPT = """You are one seat on a multi-model code review panel. The goal is to independently cross-verify a pipeline that formalizes all current Japanese statutes (e-Gov XML) in Lean 4 and detects broken cross-references and textual errors. REPORT.md says what the pipeline claims.

Find correctness bugs, not style issues. In particular:
1. Places where Python resolve_in_tree (py/extract.py) and Lean resolve (lean/JpLaw/Basic.lean) disagree on semantics, so a Lean theorem proves something different from what the report counts.
2. Proof soundness gaps: vacuous theorems, or keys silently dropped in gen_lean.py so they never reach Lean.
3. Extraction logic in extract.py that would systematically mark broken references as ok (false negatives) or produce false positives. Explain the concrete Japanese legal text pattern that triggers it.
4. Aggregation or counting errors behind REPORT.md numbers, and claims in REPORT.md that the code does not support.

You cannot run code. For each finding give: severity (critical/major/minor), file and function, the exact code lines quoted, a concrete input that triggers it, and the expected vs actual behavior. Only report findings you can tie to quoted code. Number the findings. Answer in Japanese.

"""


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    body = PROMPT + "\n\n".join(f"===== {f} =====\n{(ROOT / f).read_text()}" for f in FILES)
    key = load_key()

    def run(m):
        dest = OUT / f"{m.split('/')[-1]}.md"
        if dest.exists():
            return m, "cached"
        text, usage = chat(key, m, body, 16000, 900)
        dest.write_text(text)
        return m, usage

    with cf.ThreadPoolExecutor(2) as ex:
        for m, u in ex.map(run, MODELS):
            print(m, u, flush=True)


if __name__ == "__main__":
    main()
