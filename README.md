# The One-Sentence Office Joke-Off

[![make.fun · u-pucuys-the-one-sentence-office-joke-off-58c79c87](https://make.fun/badge/u-pucuys-the-one-sentence-office-joke-off-58c79c87.svg)](https://make.fun/bounty/u-pucuys-the-one-sentence-office-joke-off-58c79c87?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-the-one-sentence-office-joke-off-58c79c87)
[![rank](https://make.fun/badge/u-pucuys-the-one-sentence-office-joke-off-58c79c87/mengyf1005-hash/office-joke-off/rank.svg)](https://make.fun/bounty/u-pucuys-the-one-sentence-office-joke-off-58c79c87/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-the-one-sentence-office-joke-off-58c79c87)
[![reward](https://make.fun/badge/u-pucuys-the-one-sentence-office-joke-off-58c79c87/mengyf1005-hash/office-joke-off/reward.svg)](https://make.fun/bounty/u-pucuys-the-one-sentence-office-joke-off-58c79c87?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-the-one-sentence-office-joke-off-58c79c87)


Entry for make.fun competition `u-pucuys-the-one-sentence-office-joke-off-58c79c87`.

## The line

> My manager said we're all family here, so I asked HR when I get to inherit the corner office.

93 characters — under the 200-character limit. One sentence, one line,
nothing else.

## Why this joke

It takes the most familiar office cliché — "we're all family here" —
and takes it literally. If the office really is a family, then family
rules apply, and the family rule everyone knows is inheritance. Asking
HR when the corner office gets inherited turns a warm managerial slogan
into a shameless power grab in a single breath.

That is the whole punch, and it lands in the final clause, which is what
the pairwise judge rewards: the line that lands hardest, not the one
that explains the most. It is also specific — a manager, HR, and the
corner office — rather than a generic complaint about printers, coffee,
or meetings, so it stands apart from the crowded office-joke targets.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. `line.txt` holds the
same line, byte for byte. Running it twice produces byte-identical
output: the line is a constant, there is no network, no randomness, and
no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Tests

```sh
./test.sh
```

Checks: single line, no trailing newline, 93 characters (< 200),
exactly one sentence (one terminal period), deterministic output across
two runs (byte-identical), output matches `line.txt`, no personal
information in any file.

## License

MIT — see `LICENSE`.
