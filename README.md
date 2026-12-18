# uncertainty-communication

[![version](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fjrnold%2Funcertainty-communication%2Fmain%2F.claude-plugin%2Fplugin.json&query=%24.version&label=version)](.claude-plugin/plugin.json)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

**Status: active.** Maintained and changing.

How to write about and present uncertainty: the words that carry it, and the numbers that show it. The research,
and a Claude Code plugin that applies it. The repo is its own plugin marketplace.

Moved here 2026-10-28 from an earlier private repo, with its history.

## Install

```text
/plugin marketplace add jrnold/uncertainty-communication
/plugin install uncertainty-communication-plugin@uncertainty-communication
```

For development, load it from a checkout: `claude --plugin-dir ~/code/uncertainty-communication`.

| Path | Contents |
|---|---|
| [`words/`](words/README.md) | Which words and phrases for probability and uncertainty, and how readers interpret them (Kent, ICD 203, IPCC). Start with [`practical-rules.md`](words/practical-rules.md). |
| [`numbers/`](numbers/README.md) | How many digits for an estimate, its uncertainty and its interval; how to write the interval. Start with [`docs/notes/digits-for-uncertainty.md`](numbers/docs/notes/digits-for-uncertainty.md). |
| [`pairing.md`](pairing.md) | When a number with its interval also gets a phrase or a probability word: six rules for making them agree. |
| `numbers/R/round-uncertainty.R` | The digit rules (PDG, GUM, Goldilocks rounding for ratios, PDG asymmetric errors). Base R only. |
| `numbers/R/phrase-frequency.R` | `phrase_frequency()`: a probability and its interval as "about 1 in 4" or a range (pairing rule 1). Base R only. |
| `skills/communicate-uncertainty/` | The plugin's skill: writes, reviews or rounds, reading `words/practical-rules.md` and the `numbers/` rules in place. |

The rule files are the single source of truth: the skill reads them from the plugin root, so editing a rule changes
the skill. Bump `version` in `.claude-plugin/plugin.json` when a rule changes.

The two halves meet in one place: a number with its interval and a phrase for it (for example "about 1 in 4") should
agree. [`pairing.md`](pairing.md) has the rules: the phrase is a rounding of the interval, not of the estimate.

## Tests

```bash
cd numbers/tests && Rscript -e 'testthat::test_dir(".")'
claude plugin validate .
```

## Evals

`evals/` holds a `claude plugin eval` suite for the `communicate-uncertainty` skill: a review that reports
without editing (`review-memo`), a rewrite of a results section (`revise-results`), rounding a table of
estimates and SEs (`round-table`), Goldilocks rounding of an odds ratio whose interval ends near 1
(`round-ratio`), three pairing cases (`phrase-wide-interval`, `phrase-comparison`, `phrase-word-band`: pairing
rules 1, 3 and 4), a results section that repeats its interval label for every number and should name it once and then go compact (`label-once`: words rule 9), and a currency-formatting request that should not load the skill (`no-trigger`).

```bash
claude plugin eval . --scaffold --allow-tools Bash Write Edit --model claude-sonnet-5-5
```

`--scaffold` copies each case's `fixtures/` into the run's workspace. The rounding cases need `Rscript` on the
path. Add `--runs 1` for a quick pass, or `--ablation none` to skip the no-plugin baseline arm. Results go to
`evals/results/` (ignored).

## License

MIT, see [LICENSE](LICENSE).
