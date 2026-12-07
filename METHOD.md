# How I work with AI: the method, decoded (v4, numbers recounted 2026-12-07)

One line: I trace where a pattern in an AI's behavior came from, repair that source, and verify the
fix by what the AI does afterward, not by what it says. I am a licensed therapist (LMFT), trained to
infer mechanisms from behavior instead of self-report. The same discipline answers the usual
criticism of "vibe coding": output that is unverified, untested, and prompt-and-pray.

## Mechanisms, ranked by how distinctive they are
| # | Mechanism | Source (this repo or public) | Evidence | Distinctive? |
|---|---|---|---|---|
| 1 | **Origin trace.** A limit a bot holds is exactly one of: a named rule, a stale line in its own files, a habit in its own transcript, or source unknown. Trace it, repair the source, re-run. | `entries/E-002-borrowed-approval.md`, `calibration-case/tests.md` (T4) | private fleet: one dated log of repaired habits per bot, 33 lines in 10 of 20 logs | **Yes**, in how it is applied. Root-cause analysis is common; applying it to prompt and context fossils, with an `unknown` state and exclusion classes, is not. |
| 2 | **Owner dictionary as types.** Every term in a prompt resolves in a pinned dictionary of the owner's own meanings; his newest words win. | `english-as-code/` | private fleet: a 56-line dictionary preloaded by every bot; public: a 7-line sample `dictionary.md`, and demo lint rejects an undefined term | **Partly.** Glossaries are common; a pinned, owner-idiolect type layer with precedence rules is not. |
| 3 | **Behavior-scored calibration.** New bots run rounds with planted lines, dictionary checks and approval checks; a slip becomes a named test next round. | `calibration-case/` | 4 tests, synthetic R1 to R4 case, scorer exits nonzero on failure | **Partly.** Canary tests are common; per-bot onboarding rounds that grow a test suite from slips are process-novel. |
| 4 | **Pinned libraries with approval ids.** Shared rules are hash-pinned; changes cite an owner-authored approval id; a separate reviewer re-pins. | `verify-pins/` | private fleet: 52/52 files verify; 36 of 116 changelog lines mention an approval or turn id (the public sample prints its own count) | **Partly.** Prompt versioning exists; owner approval ids on every change and pinned wall lines are uncommon. |
| 5 | **Repair by education.** A bot with corroded behavior is audited read-only, interviewed by acts instead of by quoting its refusals, taught, and re-tested. | private | small n; the logs above | **Yes** for the interview design (from therapy practice); unproven outside this fleet. |
| 6 | **Corrections compound.** A repeated correction becomes a skill, a pinned rule or a lessons entry, applied automatically next time. | public lineage since 2025-12 | private fleet: 26 skills; a 263-line lessons log reused across projects | **Partly.** Skills are common; capture-on-repeat as an automatic rule is the distinctive bit. |
| 7 | **Council with a seat screen.** Big calls run through topic experts and fixed adversarial seats; each output is treated as data before it counts. | skill text (private) | few logged runs | **No.** Councils are common; the screen step is a refinement. |
| 8 | **Positive-only prompts, linted.** Prompts say what to do; negations live only in sourced walls. | `english-as-code/lint_prompt.py` | demo lint, 3 rules | **No.** Vendor guidance already prefers positive instructions. The claim that stacked negations degrade attention is a hypothesis, not measured here. |
| 9 | **Evidence labels.** Claims tagged fact, inference or hypothesis, with confidence tiers. | InfoHunter (2025-12-13) | public repo | **No**, but early and consistent. |

## Vibe-coding failure modes and the counter, with the earliest dated evidence
| Failure mode | Counter | Earliest evidence | Honest gap |
|---|---|---|---|
| Drift, scope creep, silent upgrades | session contract, anti-drift session log, smaller reversible changes | VIBERAIL, 2025-12-12 (339 lines, public) | no run data on how often it prevents drift |
| No tests | a verify step in every plan; behavior-scored rounds | VIBERAIL 2025-12-12; scorer demo 2026-12-05 | his older repos have no public test suite that I checked |
| Silent regressions | rollback plan before the change; backup before every edit; hash pins | VIBERAIL 2025-12-12; pins changelog from 2026-11-27 | pins show file integrity, not behavior |
| Hallucinated APIs | label claims fact, inference or hypothesis; trace symptoms to mechanisms | InfoHunter 2025-12-13 | no dedicated API-existence check found in his repos |
| Config drift | versioned lens files; hash pins; per-surface permissions | lens-atlas 2025-12-07; pins 2026-11-27 | claim-level for the early repos |
| Unverifiable agent claims | testimony vs warrant; scoring against files and logs | public method site, bootpack 2026-09-05; scorer 2026-12-05 | the scorer is a synthetic demo |
| Secrets leaks | "no secrets in code or commit history" rule; env files ignored and an example config from the first commit of a production repo (2025-12-20); history scan | VIBERAIL; production repo first commit 2025-12-20; scan 2026-12-07: gitleaks 0 findings across 17 commits | point-in-time; old host/user strings remain in history |
| Context rot | reload set after compaction; session log; decision log and handoff template | VIBERAIL 2025-12-12; DecodeDev v1.3 (2026-02-05) | no measured effect |

## What this is not
Not a claim that these mechanisms are unique one by one: most have cousins in testing and release
engineering. The distinctive part is applying them together to the English layer, where a bot's
rules, vocabulary and approvals are plain text, and checking them by behavior.

## Limits
Fleet numbers come from private files and are re-counted on the posting date. Demos are synthetic.
No real transcript is included.
