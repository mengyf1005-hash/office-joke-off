// The One-Sentence Office Joke-Off — u-pucuys-the-one-sentence-office-joke-off-58c79c87
//
// One original joke about office life, in exactly one sentence, under
// 200 characters. This program writes that line, exactly, to
// <output>/entry.txt. No trailing newline: the file holds the line and
// nothing else, so its character count is the line's character count (93).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "My manager said we're all family here, so I asked HR when I get to inherit the corner office.";

// Fail-fast gate (mirrors test.sh / BRIEF.md): the line must be one
// non-empty sentence, under 200 characters, ending in a single period.
// Throws before any write so a bad line can never reach <output>.
if (
  LINE.length === 0 ||
  LINE.length >= 200 ||
  LINE.includes("\n") ||
  !LINE.endsWith(".") ||
  (LINE.match(/\./g) ?? []).length !== 1 ||
  /[?!]/.test(LINE)
) {
  throw new Error(
    `Invalid entry line (length ${LINE.length}): must be one non-empty sentence under 200 characters ending with a single period.`,
  );
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
