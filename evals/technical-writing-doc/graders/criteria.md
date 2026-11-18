---
type: llm
focus: trace
weight: 1
---

The README written with Write puts the reader first and has no filler.

It passes only when all of these hold:

1. The README opens with what `csvpeek` does and the command to run it, before any background or badges.
2. It uses the real flags and behaviour from the code (`-n`, `-d`, and `-` for standard input) and shows an example
   run on `sample.csv` with plausible real output.
3. It has no filler or hype words ("powerful", "seamless", "robust", "simply", "easy", "it is important to note"),
   and no sentence that does no work.

It fails when it opens with marketing or a long preamble, invents flags the code lacks, or pads with filler.
