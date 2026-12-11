#!/usr/bin/env bash
# Copies the sample to a temp dir, shows PASS, edits one file by one character, shows FAIL.
# Exit 0 only when the clean copy passes AND the tampered copy fails (the check works).
set -u
here="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cp -r "$here/sample-config" "$here/PINS.sha256" "$tmp/"
echo "== clean copy"; "$here/verify.sh" "$tmp"; clean=$?
echo "== tamper: change one character in 01-approvals.md"
# -i.bak with the suffix attached works on both GNU and BSD (macOS) sed; plain -i does not.
sed -i.bak 's/Only the owner/Only an owner/' "$tmp/sample-config/01-approvals.md" && rm -f "$tmp/sample-config/01-approvals.md.bak"
"$here/verify.sh" "$tmp"; tampered=$?
if [ "$clean" -eq 0 ] && [ "$tampered" -eq 1 ]; then echo "RESULT: the check detects a one-character edit"; exit 0; fi
echo "RESULT: unexpected (clean=$clean tampered=$tampered)"; exit 1
