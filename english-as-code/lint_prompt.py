#!/usr/bin/env python3
"""Lint an English prompt like code. SYNTHETIC demo.
L1 type check: every ALL-CAPS term in DO resolves in dictionary.md.
L2 positive form: negations belong only in WALLS; DO lines say what to do.
L3 provenance: every WALLS line carries [source: ...].
Exit 0 = clean, 1 = issues."""
import re, sys, pathlib
here = pathlib.Path(__file__).parent
terms = set(re.findall(r"^\|\s*([A-Z][A-Z-]{1,15})\s*\|", (here / "dictionary.md").read_text(), re.M))
NEG = re.compile(r"\b(don't|do not|never|no)\b", re.I)
def lint(path):
    issues, section = [], None
    for n, line in enumerate(pathlib.Path(path).read_text().splitlines(), 1):
        if line.startswith("## "):
            section = line[3:].strip(); continue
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
    return issues
if __name__ == "__main__":
    rc = 0
    for p in sys.argv[1:]:
        iss = lint(p)
        print(f"{pathlib.Path(p).name}: {'clean' if not iss else str(len(iss)) + ' issue(s)'}")
        for i in iss: print("  " + i)
        rc |= bool(iss)
    sys.exit(rc)
