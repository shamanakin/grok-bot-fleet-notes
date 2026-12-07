# english-as-code

**SYNTHETIC.** A tiny version of the toolchain used on the real fleet.

| Software idea | English-as-code version | Here |
|---|---|---|
| types | owner's dictionary; every term in a prompt must resolve | `dictionary.md` |
| program | role prompt with WALLS (sourced limits) and DO lines | `prompt.md` |
| compiler warnings | prompt lint: undefined terms, negations outside WALLS, walls without a source | `lint_prompt.py` |
| tests | behavior scored against files and logs | `../calibration-case/scorer.py` (T2 checks dictionary use) |
| version control | hash pins + owner approval ids | `../verify-pins/` |

```
python3 lint_prompt.py prompt.md       # clean
python3 lint_prompt.py prompt-bad.md   # 3 kinds of issue: undefined term, negations in DO, unsourced wall
```
Principle: what a bot says about itself is testimony; what it does, checked against disk and logs, is the evidence.
