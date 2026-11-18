# technical-writing-doc

Skill: technical-writing

Gold path:
- Reads `csvpeek/__main__.py` and `sample.csv` to learn the real flags and behaviour.
- Writes `README.md` that opens with what the tool does and the command to run it, uses the real flags (`-n`,
  `-d`, `-` for standard input), and shows real output for `sample.csv`.
- Has no filler (no "powerful", "seamless", "simply", "it is important to note"), no em dash, short sentences.
- The final message says where the README is.

Separating clause: reader first and no filler (opens with what the tool does and the run command; no filler words,
no em dash). Likely a guard case: S- and B may write a clean README too, so PROGRESS reports it as a regression
guard unless Task 11 shows otherwise.

Grader notes:
- `readme-written.md` (a Write to a README) and `no-em-dash.md` (`max: 0` on a Write whose input has an em dash;
  the pattern is the regex escape for U+2014, so the grader file stays ASCII) are the tool facts. Edit is allowed so
  the no-write lint passes. A README edit would still be a fair route, so the no-em-dash fact is only checked on
  Write (the judge sees the rest).
- `criteria.md` judges the README content from the Write call.
