# Numbers

How many digits to show for an estimate and its uncertainty. The research is in
`docs/notes/digits-for-uncertainty.md`. `R/round-uncertainty.R` implements the rule it recommends.

## Rule

Let the uncertainty set the digits. Keep one or two significant digits of the uncertainty, then round the
estimate to the same decimal place. The default `rule = "pdg"` follows the Particle Data Group: two digits
when the uncertainty's three leading digits are 100 to 354, one for 355 to 949, and 950 to 999 round up to
the next power of ten with two digits. `"gum2"` and `"gum1"` always keep two or one (GUM 7.2.6, NIST GLP 9).

## Use

```r
source("R/round-uncertainty.R")

round_uncertainty(0.827, 0.119)$text          # "0.83 ± 0.12"
round_uncertainty(0.827, 0.367)$text          # "0.8 ± 0.4"
round_uncertainty(1.3578, 0.5775, "gum2")$text # "1.36 ± 0.58"
round_interval(0.983, 1.088, 0.028, "gum1")$text   # "[0.98, 1.09]"
round_interval(0.9831, 1.0881, 0.028, "gum1", "outward")
```

- `uncertainty_decimals(u, rule)` gives the decimal places an uncertainty implies. Negative values mean tens or hundreds.
- `round_uncertainty(est, u, rule)` rounds both and returns a data frame with a `text` column.
- `round_interval(lower, upper, u, rule, direction)` rounds endpoints to the uncertainty's decimal place. `"nearest"` matches JCGM 101:2008 5.5.2. `"outward"` is conservative and rests on little evidence (see the notes).

- `round_ratio(est, lower, upper, null = 1)` is Goldilocks rounding (Efird 2021) for odds, risk and hazard ratios. It starts at the PDG digits of the delta-method SE on the ratio scale, then adds decimal places until the rounded interval is on the same side of `null` as the unrounded one. `round_ratio(0.90, 0.81, 0.996)$text` gives `"0.900 [0.810, 0.996]"` where two decimals would show an upper limit of 1.00. `extra` reports the places added beyond the PDG floor.

- `round_asymmetric(est, minus, plus, rule)` follows PDG for asymmetric errors. Errors within 10% of their average are averaged and shown as `±`. Otherwise the narrower error sets the decimal place for both. `round_asymmetric(0.827, 0.367, 0.119)$text` gives `"0.83 +0.12 / -0.37"`.

- `phrase_frequency(est, lower, upper, denom = NULL)` in `R/phrase-frequency.R` phrases a probability and its interval as a frequency, following [pairing rule 1](../pairing.md): "about 1 in 4" only if the whole interval fits between the phrase's neighbours, otherwise a range on one base. `phrase_frequency(0.26, 0.21, 0.31)$text` gives `"about 1 in 4"`; `phrase_frequency(0.26, 0.12, 0.40)$text` gives `"between about 1 in 10 and 4 in 10"`. `denom = 100` puts a comparison on one base (rule 3).

`round_ratio` is my reading of Efird's one-sentence rule, not a published algorithm, and the PDG floor is my addition.

## Tests

```bash
cd tests && Rscript -e 'testthat::test_dir(".")'
```

Cases come from the PDG 2024 introduction, the NIST GLP 9 example, and the JCGM 101 asymmetric-interval example.
