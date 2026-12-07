# verify-pins

Synthetic sample of the pin mechanism. The files in `sample-config/` are invented for this demo.

```
./verify.sh          # PASS: 5 of 5 pinned files verify
./tamper-demo.sh     # shows PASS, edits one character, shows FAIL
```

`PINS.sha256` is a plain `sha256sum` list. `CHANGELOG.sample.tsv` shows the log format:
date, file, change, owner approval id, sha256. A change without an owner-authored approval id is
a defect. In the real fleet a separate reviewer role re-pins after a change; other roles stage
drafts and never edit pinned files.
