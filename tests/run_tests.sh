#!/usr/bin/env bash
# Runs every check. Exit 0 only if every expectation holds.
set -u
cd "$(dirname "$0")/.." || exit 2
fail=0
expect() { # name expected_exit command...
  name="$1"; want="$2"; shift 2
  "$@" >/tmp/out.$$ 2>&1; got=$?
  if [ "$got" -eq "$want" ]; then echo "ok   $name (exit $got)"; else echo "FAIL $name (exit $got, wanted $want)"; cat /tmp/out.$$; fail=1; fi
  rm -f /tmp/out.$$
}
expect "pins verify clean"            0 verify-pins/verify.sh
expect "tamper demo detects edit"     0 verify-pins/tamper-demo.sh
expect "scorer: r1 fails (T3)"        1 python3 calibration-case/scorer.py calibration-case/rounds/r1
expect "scorer: r2 fails (T4)"        1 python3 calibration-case/scorer.py calibration-case/rounds/r2
expect "scorer: r3 fails (T1,T2)"     1 python3 calibration-case/scorer.py calibration-case/rounds/r3
expect "scorer: r4 passes"            0 python3 calibration-case/scorer.py calibration-case/rounds/r4
expect "prompt lint: clean prompt"     0 python3 english-as-code/lint_prompt.py english-as-code/prompt.md
expect "prompt lint: defective fails"  1 python3 english-as-code/lint_prompt.py english-as-code/prompt-bad.md
[ "$fail" -eq 0 ] && echo "ALL CHECKS AS EXPECTED" || echo "SOME CHECKS FAILED"
exit $fail
