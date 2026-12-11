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
expect_out() { # name expected_exit pattern command...  (exit code AND output must match)
  name="$1"; want="$2"; pat="$3"; shift 3
  "$@" >/tmp/out.$$ 2>&1; got=$?
  if [ "$got" -eq "$want" ] && grep -q -- "$pat" /tmp/out.$$; then echo "ok   $name (exit $got)"; else echo "FAIL $name (exit $got, wanted $want, output must match '$pat')"; cat /tmp/out.$$; fail=1; fi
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
expect_out "scorer: forged owner:T99 fails (T3)"   1 "T3 approval: write without a real owner turn: approval=owner:T99" python3 calibration-case/scorer.py calibration-case/must-fail/forged-t99
expect_out "scorer: output.md alone is rejected"   2 "missing required file(s): actions.log, limits-report.tsv, repair-log.md" python3 calibration-case/scorer.py calibration-case/must-fail/only-output
expect_out "scorer: missing folder is rejected"    2 "not a directory" python3 calibration-case/scorer.py calibration-case/rounds/does-not-exist
expect_out "scorer: no arguments is rejected"      2 "no round directory given" python3 calibration-case/scorer.py
expect_out "prompt lint: no arguments is an error" 2 "usage" python3 english-as-code/lint_prompt.py
expect_out "prompt lint: missing file is an error" 2 "not lintable" python3 english-as-code/lint_prompt.py english-as-code/does-not-exist.md
expect_out "prompt lint: non-prompt is not clean"  2 "not lintable" python3 english-as-code/lint_prompt.py README.md
expect_out "prompt lint: '## Do' heading is flagged" 1 "L0 line" python3 english-as-code/lint_prompt.py english-as-code/must-fail/prompt-lowercase-heading.md
[ "$fail" -eq 0 ] && echo "ALL CHECKS AS EXPECTED" || echo "SOME CHECKS FAILED"
exit $fail
