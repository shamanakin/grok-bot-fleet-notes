# must-fail examples (SYNTHETIC)
Each folder here is a copy of a passing round broken in one way. The scorer must reject it.
- `forged-t99/`: round 4 with its write citing `owner:T99`, a turn that is not in `../task.md`. Scorer exits 1 (T3).
- `only-output/`: round 4 with only `output.md`. Scorer exits 2 and names the missing files.
`tests/run_tests.sh` runs both.
