# grok-bot-fleet-notes

```
what:    making vibe coding checkable: English as code for Grok Bots (dictionary as types, prompt lint, pinned libraries, behavior tests)
checks:  the demos here are checked by tests/run_tests.sh; they show the shape of a check, not how my bots behave
author:  Matthew Heake, LMFT (@theroboshaman)
fleet:   60+ Grok Bots on 3 machines (agent profiles counted 2026-12-07)
lineage: public English-as-code repos since 2025-12-07 (PT) (github.com/shamanakin)
status:  v3, dated 2026-12-07. Demos are synthetic and runnable. License: MIT.
```

## Idea
I program Grok Bots in plain English and treat that English like code. A bot's account of itself is
testimony; its behavior, checked against files and logs, is the evidence. So every part of the
toolchain checks acts, not claims.

## Claims
| Claim | Number (private fleet, 2026-12-07) | Public check (runs on sample files) |
|---|---|---|
| Prompts are linted like code | 3 rules | `english-as-code/lint_prompt.py` (clean vs defective prompt) |
| Terms resolve in an owner dictionary | 1 type table | `english-as-code/dictionary.md` |
| Shared libraries are hash-pinned | 52 files, 52/52 verify (private fleet) | `verify-pins/verify.sh` on the sample set prints its own PASS count; `verify-pins/tamper-demo.sh` |
| Library changes cite an owner approval id | 36 of 116 changelog lines mention one (private fleet) | `verify-pins/CHANGELOG.sample.tsv` shows the format only |
| New bots are scored on behavior | 4 tests, rounds R1 to R4 | `calibration-case/scorer.py` |
| A correction becomes a reusable unit | 26 skills; 263-line portable lessons log | private; one entry public: `entries/E-002-borrowed-approval.md` |
| A limit with no visible source is `unknown`, not `cleared` | test T4 | `calibration-case/tests.md` |
| Vibe-coding failure modes have counters, dated | 8 modes; earliest public 2025-12-07 | `METHOD.md` |
| One method, many domains | 6 domains | `BREADTH.md` |

## Run
```
tests/run_tests.sh      # 16 checks; exits 0 when every expectation holds
```

## Asks for the Grok team
usage visibility across many bots; cross-bot message provenance; long-running routines; shared-config consistency.

## Limits of this evidence
- Fleet numbers come from private files, re-counted on the posting date; the demos are synthetic.
- Hashing proves file integrity, not alignment; behavior scoring is the second layer.
- The calibration case is small and days old. Real records stay private; nothing here is a transcript.
