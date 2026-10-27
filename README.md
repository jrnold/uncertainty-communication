# uncertainty-communication

How to write about and present uncertainty: the words that carry it, and the numbers that show it.

| Folder | Question | Start with |
|---|---|---|
| [`words/`](words/README.md) | Which words and phrases for probability and uncertainty, and how readers interpret them (Kent, ICD 203, IPCC) | [`practical-rules.md`](words/practical-rules.md) |
| [`numbers/`](numbers/README.md) | How many digits for an estimate, its uncertainty and its interval; how to write the interval | [`docs/notes/digits-for-uncertainty.md`](numbers/docs/notes/digits-for-uncertainty.md) |

`numbers/R/round-uncertainty.R` implements the digit rules (PDG, GUM, Goldilocks rounding for ratios). Run its tests from
`numbers/tests/`. Research notes live in each folder's `docs/notes/`.

The two halves meet in one place: a number with its interval and a phrase for it (for example "about 1 in 4") should
agree. Joint guidance on pairing them is not written yet.
