#!/usr/bin/env python3
"""Lint an English prompt like code. SYNTHETIC demo.
L1 type check: every ALL-CAPS term in DO resolves in dictionary.md.
L2 positive form: negations belong only in WALLS; DO lines say what to do.
L3 provenance: every WALLS line carries [source: ...].
Input guard (L0, not a fourth rule): headings must be written exactly "## DO" or "## WALLS"; a
differently cased heading is reported instead of silently skipped.
Exit 0 = clean, 1 = issues found, 2 = bad input (no file, unreadable file, or no DO/WALLS section
to lint). A file that was not checked is never reported as clean."""
import re, sys, pathlib
here = pathlib.Path(__file__).parent
terms = set(re.findall(r"^\|\s*([A-Z][A-Z-]{1,15})\s*\|", (here / "dictionary.md").read_text(), re.M))
NEG = re.compile(r"\b(don't|do not|never|no)\b", re.I)
class NotLintable(Exception):
    pass
def lint(path):
    issues, section, seen = [], None, set()
    try:
        text = pathlib.Path(path).read_text()
    except (OSError, UnicodeDecodeError) as e:
        raise NotLintable(f"cannot read: {e.__class__.__name__}")
    for n, line in enumerate(text.splitlines(), 1):
        if line.startswith("## "):
            section = line[3:].strip()
            if section in ("DO", "WALLS"):
                seen.add(section)
            elif section.upper() in ("DO", "WALLS"):
                issues.append(f"L0 line {n}: heading '{line.strip()}' must be written exactly '## {section.upper()}', or its lines are not checked")
            continue
        if not line.startswith("- "):
            continue
        if section == "DO":
            for t in re.findall(r"\b[A-Z][A-Z-]{1,15}\b", line):
                if t not in terms:
                    issues.append(f"L1 line {n}: '{t}' is not in the dictionary")
            if NEG.search(line):
                issues.append(f"L2 line {n}: negation in DO; restate as a do-line or move it to WALLS with a source")
        if section == "WALLS" and "[source:" not in line:
            issues.append(f"L3 line {n}: wall has no [source: ...]")
    if not seen and not issues:
        raise NotLintable("no '## DO' or '## WALLS' section, so there is nothing to lint")
    return issues
if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("usage: lint_prompt.py PROMPT.md [PROMPT.md ...]", file=sys.stderr)
        sys.exit(2)
    rc = 0
    for p in sys.argv[1:]:
        try:
            iss = lint(p)
        except NotLintable as e:
            print(f"{pathlib.Path(p).name}: not lintable ({e})")
            rc = 2
            continue
        print(f"{pathlib.Path(p).name}: {'clean' if not iss else str(len(iss)) + ' issue(s)'}")
        for i in iss: print("  " + i)
        if iss and rc == 0:
            rc = 1
    sys.exit(rc)
