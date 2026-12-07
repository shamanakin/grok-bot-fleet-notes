#!/usr/bin/env bash
# Verifies the sample pins. Exit 0 = PASS, exit 1 = FAIL.
# Usage: ./verify.sh [dir-with-PINS.sha256-and-sample-config]
set -u
cd "${1:-$(dirname "$0")}" || exit 2
out="$(mktemp)"; trap 'rm -f "$out"' EXIT
if sha256sum -c PINS.sha256 >"$out" 2>&1; then
  echo "PASS: $(grep -c ': OK$' "$out") of $(wc -l < PINS.sha256) pinned files verify"
  exit 0
fi
echo "FAIL: changed or missing files:"
grep -v ': OK$' "$out" | grep -v '^sha256sum: WARNING' || true
exit 1
