#!/bin/sh
# Tests for The One-Sentence Office Joke-Off — u-pucuys-the-one-sentence-office-joke-off-58c79c87
# Verifies: single line, <200 chars, one sentence, deterministic output,
# output matches line.txt, no personal information.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

LINE=$(cat line.txt)
LEN=$(wc -c < line.txt | tr -d ' ')
NLINES=$(grep -c '' line.txt || true)

check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "93 chars, < 200" test "$LEN" -lt 200
check "char count is 93" test "$LEN" -eq 93
check "exactly one sentence (one terminal period)" test "$(grep -o '\.' line.txt | wc -l | tr -d ' ')" -eq 1
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "no other sentence terminators (? !)" sh -c '! grep -q "[?!]" line.txt'
check "about office life (manager / HR / office)" grep -q "corner office" line.txt
check "no lists / no setup markers" sh -c '! grep -qE "^(1\.|-|\\*)" line.txt'

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/office-joke-out1 /tmp/office-joke-out2
MAKEFUN_OUTPUT_DIR=/tmp/office-joke-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/office-joke-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/office-joke-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/office-joke-out1/entry.txt /tmp/office-joke-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/office-joke-out1/entry.txt line.txt
check "entry.txt is 93 bytes" test "$(wc -c < /tmp/office-joke-out1/entry.txt | tr -d ' ')" -eq 93
check "entry.txt is a single line" test "$(grep -c '' /tmp/office-joke-out1/entry.txt)" -eq 1

# Default output dir: /output fallback honoured when MAKEFUN_OUTPUT_DIR unset.
# (Skipped if /output is not writable in this sandbox; the env-var path above
# is the harness path and is fully tested.)
if [ -w /output ] 2>/dev/null; then
  rm -f /output/entry.txt
  node main.ts
  check "default /output/entry.txt matches line.txt" cmp -s /output/entry.txt line.txt
fi

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
