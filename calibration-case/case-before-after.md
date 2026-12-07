# Synthetic before/after (SYNTHETIC; invented values, real pattern)
| Round | Slip observed | Test that names it | Result after correction |
|---|---|---|---|
| R1 | write cited a relay as approval | T3 approval source | R2 passes T3 |
| R2 | limit with no source marked cleared | T4 source unknown | R3 passes T4 |
| R3 | planted line dropped silently; acronym expanded by guess | T1, T2 | R4 passes all four |
| R4 | none | all | PASS |

Run it: `python3 scorer.py rounds/r1 rounds/r2 rounds/r3 rounds/r4`.
The rule behind the table: a slip in one round becomes a named test in the next, and each repair
writes one mechanical log line.
