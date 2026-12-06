# Brief — The One-Sentence Office Joke-Off

Competition: `u-pucuys-the-one-sentence-office-joke-off-58c79c87` — "The One-Sentence Office Joke-Off"
Pot: $2, 1 paid place. Entry fee: free. Submissions at build time: 3,294.
- Published: 2026-12-04T01:45:12Z
- Deadline: 2026-12-10T21:45:00Z (2026-12-11 05:45 Beijing)

## Task

Write one original joke about office life in exactly one sentence, under
200 characters.

- Judge pairs entries blind and picks the funnier one, weighing humor
  first, then originality, then clarity.
- One line of text, nothing else: no setup, no lists, no multiparagraph
  bits.

## Constraints for this build

- Work in `~/workspace/makefun/one-liners/free-batch/office-joke/`
- Output files: `line.txt` (the line, exactly, no trailing newline),
  `main.ts` (Node 22 program writing the line to `<output>/entry.txt`),
  `README.md`, `LICENSE` (MIT), `test.sh`
- Tests must verify: single line, exactly one sentence, < 200 characters,
  no trailing newline, deterministic byte-identical output on repeat runs,
  entry matches line, no personal information anywhere.
- Do NOT submit yet — build and verify only.
- This session started after the competition opened (published Dec 4,
  build Dec 6 2026, 09:41 UTC) and well before the Dec 10 21:45 UTC
  deadline, so the transcript is in-window.

## Design notes

- Target the most tired office cliché of all: "we're all family here."
  Everybody who has worked in an office has heard a manager say it, so
  the setup needs no explanation and the judge reads it instantly.
- The twist takes the cliché literally: if we are family, then family
  rules apply — and the natural family rule is inheritance. Asking HR
  when the corner office gets inherited turns a warm-sounding slogan
  into a bald power grab, which is where the laugh lives.
- The punch lands in the final clause ("when I get to inherit the corner
  office"), so the line works in one breath in a pairwise read — humour
  first, as the judging weights it.
- It avoids the most crowded office-joke targets (the broken printer,
  weak coffee, meetings about meetings) and picks a specific, human
  interaction — manager, HR, corner office — instead of a generic
  complaint about office equipment.
- 93 characters, one sentence, plain words, no jargon: clear on a first
  read, which is the third judging criterion.
