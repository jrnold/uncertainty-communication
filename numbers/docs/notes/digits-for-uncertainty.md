# How many digits to display to represent uncertainty

Research notes, 2026-10-26. Status key: **[read]** = I read the primary source text; **[secondary]** = only seen
quoted or summarized elsewhere; **[blocked]** = could not retrieve.

## Bottom line

Nearly every source converges on one idea: **let the uncertainty set the digits.** Differences are in how
many digits of the uncertainty itself to keep and in how strictly to apply the rule.

1. **Uncertainty (SE, SD, U):** keep one or two significant digits. Metrology says "at most two"; Cole
   says one or two; Ehrenberg says two effective digits for almost everything.
2. **Estimate:** round it to the same decimal place as the last digit kept in the uncertainty (GUM, NIST
   GLP 9, PDG). Astier and Wolak give a statistical version of this.
3. **Use significant digits, not fixed decimal places.** Fixed decimals (APA two places, Cochrane two
   places for ratios, "always three" in economics tables) fail when magnitudes differ. Cole and Datawrapper
   both make this point.
4. **For display to readers (as opposed to lab reports), go coarser.** Two significant digits in the
   estimate is usually enough, and one is often defensible when the interval is wide. Support is indirect:
   reader studies of point estimates (Witteman, Nguyen) plus style-guide and methodologist convergence. No
   study varies digits next to an interval.
5. **Round only at the end.** Keep guard digits through calculations (GUM 7.2.6, GLP 9, Ehrenberg).

## Sources

### GUM (JCGM 100:2008), section 7.2.6 [read]

> The numerical values of the estimate y and its standard uncertainty uc(y) or expanded uncertainty U
> should not be given with an excessive number of digits. It usually suffices to quote uc(y) and U [...] to
> at most two significant digits, although in some cases it may be necessary to retain additional digits to
> avoid round-off errors in subsequent calculations.

Also: uncertainties may be rounded *up* (10.47 mΩ to 11 mΩ) but "common sense should prevail" (28.05 kHz
rounds down to 28 kHz). Estimates are rounded to be consistent with their uncertainties: y = 10.05762 Ω
with uc = 27 mΩ gives 10.058 Ω. Correlation coefficients near ±1 get three-digit accuracy.

### NIST [partly read]

- **TN 1297** (Taylor and Kuyatt, 1994) is the NIST policy built on the GUM. [Section 7, "Reporting
  Uncertainty"](https://www.nist.gov/physical-measurement-laboratory/nist-tn-1297-7-reporting-uncertainty)
  covers what to report (U with the coverage factor k, or uc, plus the components) and gives examples such
  as (100.021 47 ± 0.000 70) g, but a fetch of that page found **no stated rounding rule**. The scanned
  PDF's text layer is unusable, so a rule elsewhere in the document is not ruled out. Cite the GUM or
  GLP 9 for the digit rule, not TN 1297.
- **GLP 9, "Rounding Expanded Uncertainties and Calibration Values"** (Harris, NIST IR 6969-2019) [read]:
  1. Identify the first two significant digits of the expanded uncertainty.
  2. Round the uncertainty (Option A even/odd, B spreadsheet half-up, C always round up).
  3. Round the result to the same decimal place as the uncertainty's last digit.
  Example: correction 1.3578 mg, uncertainty 0.5775 mg gives 1.36 ± 0.58 mg. Do not round intermediates.
  Option C (round up) suits compliance checks against tolerances, since it never understates uncertainty.

### Particle Data Group rule [read]

[PDG Review of Particle Physics 2024, Introduction](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-rpp-intro.pdf), for Summary Table averages and limits (Listings print the published numbers). Look at the three leading digits of the uncertainty. 100 to 354: keep two significant digits. 355 to 949:
keep one. 950 to 999: round up to 1000 and keep two. Round the central value to the same place.
Examples: 0.827 ± 0.119 gives 0.83 ± 0.12; 0.827 ± 0.367 gives 0.8 ± 0.4. 

**Asymmetric errors** (same page): if the two errors differ by less than 10% of their average, use the
average as a symmetric error and round by that. Otherwise the **narrower** error sets the rounding for
both. Limits computed from calculations get the same rounding. When results come from one fit, PDG
sometimes keeps two digits for all of them. This answers part of open question 3 for physics practice.

### Cole (2015), "Too many digits" [read]

Arch Dis Child 100:608-9, [PMC4483789](https://pmc.ncbi.nlm.nih.gov/articles/PMC4483789/). The most useful
single table for applied work. Principle: two or three significant digits for effect sizes, one or two
for measures of variability.

| Statistic | Rule |
|---|---|
| Mean | Decimals enough for SD to two significant digits, or SE to one |
| Mean difference, regression coefficient | Decimals enough for SE to one or two significant digits |
| SD, SE | One or two significant digits |
| CI | Same as the effect size, perhaps one fewer digit |
| Risk ratio | **Rule of four:** two significant digits if the leading digit is 4 or more, else three |
| Correlation | One or two decimals; more near ±1 |
| Test statistic | At most one decimal and two significant digits |
| p value | One significant digit; never 0.000 |
| Percentage | Integers, or one decimal below 10% |

The rule of four gives three decimals for 0.040 to 0.399, two for 0.40 to 3.99, one for 4.0 to 39.9. Pure
significant-digit rules mislead near 1 (0.999 vs 1.01 differ tenfold in precision). A hazard ratio
of 0.03 (0.01 to 0.05) is so coarse that its reciprocal could be 29 to 40.
Cole cites EASE ("2 to 3 effective digits") approvingly and criticizes APA (two decimals) and Cochrane
(two decimals for ratios) as decimal-place rules.

### Ehrenberg (1977), "Rudiments of Numeracy" [read]

JRSS A 140(3):277-297. Rule 1 is to **round to two significant or effective digits** in tables of
results. The argument is cognitive, not statistical: short-term memory handles two-digit numbers, so
columns and averages can be compared and mentally divided (35/18 is about 2; 35.2/17.9 is not
tractable). Practical points:

- It applies to presentation and working tables, not data records; keep the precise data elsewhere.
- Keep a third digit for intermediate calculation, then round again to report.
- Exceptions: values with a small range relative to magnitude (106, 97, 93 should not become 110, 97, 93),
  compounding calculations, model deviations.
- Popularized as "quote all digits up to and including the first two *variable* digits" (secondary).

Ehrenberg's rule is about what the reader can use. The metrology rules are about what the measurement
supports. They agree on two digits for different reasons, which is worth saying in any write-up.

### Wainer (1997), "Improving Tabular Displays, With NAEP Tables as Examples and Inspirations" [read]

*Journal of Educational and Behavioral Statistics* 22(1): 1-30 (Zotero `5XM8759A`; PDF in Drive `zotmoov/`, not attached to the item). Wainer's Rule I: "Round-a lot!", for three reasons:

> Humans cannot understand more than two digits very easily. We can almost never justify more than two digits of accuracy statistically. We almost never care about accuracy of more than two digits.

- **Statistical argument.** The standard error of most statistics goes as 1/sqrt(n). To report a correlation as .25 you need a standard error under .005, which needs n of about 40,000. So "a sample size of the order of 200 squared" is needed before a third digit is justified. He calls it a rule of thumb with "pathological exceptions" (a Cauchy sample mean).
- **Examples.** A regression with eight reported digits (-.10729131 + 1.00716993 x ln FIAC) would need n near 4 x 10^6; the real n was the number of states, so one digit at most, giving DIAC = .9 FIAC, then "about as many dispositions as filings". A male life expectancy of 67.14 years: the hundredths digit is 4 days; "67 would have been enough".
- **Objection answered in footnote 3.** Colleagues say rounding early propagates error. Wainer: "tables are for communication, not archiving." Round, and footnote that unrounded details are available from the author.
- **Link to Ehrenberg.** He cites Ehrenberg (1977) for "rounding heavily". This is the same two-effective-digit standard as Ehrenberg, with a sampling-error justification instead of a memory one.
- **Limit.** The argument ties digits to the standard error of the estimate. It does not say how many digits to keep in the standard error itself, so it complements the GUM and PDG rules and does not replace them.

### Astier and Wolak, "Credible Numbers" / "An Equivalence Test Approach to Rounding Parameter Estimates" [read]

[SSRN 4716689](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=4716689) (blocked, 403, identified via
Crossref); text read from [NBER w32124](https://www.nber.org/papers/w32124) (revised September 2026).

- **Definition.** The digit of rank i is *distinct* at level α if the symmetric 1 − 2α confidence interval
  lies inside the interval of half-width 10^i centered on the estimate. Equivalently, SE(θ̂) < 10^i / z(1−α).
- **Rule.** Report digits up to the **first non-distinct digit**. This keeps one digit that is noisy but
  still informative.
- **Properties.** An estimate that is significantly different from zero always prints at least one
  non-zero digit. Fixed three decimals can print 0.000 (0.000) or 0.001 (0.001).
- **Standard errors.** In the `modelsummary` implementation, SEs are rounded two decimal ranks after their
  first non-zero digit regardless of precision, because their use value is magnitude, and coarse SEs hurt
  meta-analysis (Kranz and Pütz 2022).
- **Evidence.** In 90,000+ coefficient-SE pairs in the AER, 2000-2022: 58% of coefficients print three
  decimals and 23% print two. About one-third of printed digits are not statistically meaningful and only
  about 1% of coefficients would gain digits.
- **Caveats.** It relies on asymptotic normality. The authors say they do not test the "overconfidence"
  conjecture, so the paper shows excess digits, not that readers are misled by them. It is uncertainty
  from sampling only. Their own caveat: a precisely estimated digit may still be economically irrelevant.

Compared with GUM and Cole, this rule is more generous: the first non-distinct digit is kept, so it
typically yields about one digit beyond where the SE says digits are reliable.

### Vehtari, "How many iterations to run and how many digits to report" [read]

[Bayesian Workflow, section 11.6](https://users.aalto.fi/~ave/casestudies/Digits/digits.html).

- Assume relative errors under 1% are negligible, so **at most two significant digits** is usually enough.
  One digit can be enough, "even in final reporting".
- Choose digits from posterior SD, MAD or tail quantiles, then check that **Monte Carlo SE** is small
  enough for those digits. If not, report fewer digits or run more draws.
- Show significant digits, not decimals (`options(digits = 2)` is the wrong tool).
- Worked example: mean 2.0 with 90% interval [0.7, 3.2], or even "1 to 3 degrees per century".
- Scale: with posterior SD 1, about 100 independent draws support one digit and about 2000 support two.

The Monte Carlo error is a third source of imprecision, separate from posterior uncertainty and from
rounding. Digit choice should be driven by posterior width; MCSE only needs to be below it.

### Gelman, "The answer to the how-many-significant-digits problem ... the click-through solution" (2025-03-07) [read, via web archive]

[Post](https://statmodeling.stat.columbia.edu/2025/03/07/the-answer-to-the-how-many-significant-digits-problem-is-the-same-as-the-answer-to-the-what-to-graph-problem-the-click-through-solution/).

- Position: the last digit of "65.7%" (his 2012 Obama forecast post) is pure noise, and "14.66%" for 134/914
  is "kinda like saying that Steph Curry is 6 feet 2.133 inches tall".
- Counterargument he takes seriously: extra digits can expose fabricated or reverse-engineered numbers
  (Venezuelan vote counts; the GRIM test). Dean Eckles: reporting many digits is a costly signal, so
  maybe in tables, "though not abstracts and press releases".
- His rule of thumb for students: don't include a table full of numbers you don't want people to look at.
- Rounding to coarse categories (The Economist's "even odds", "3 in 5") avoids false precision but
  creates apparent jumps between categories.
- Resolution (the "click-through"): show the rounded summary by default and make full-precision data
  available on demand. Same structure as Ehrenberg's "precise data in an appendix".

## Asymmetric, ratio and non-normal uncertainty

Researched 2026-10-26 for JRN-383 (subagent; Efird, JCGM 101 5.5.2 and the SAP quotes spot-checked against the agent's
findings file; Efird's DOI against Crossref). Status per source in brackets.

**Ratios and log-scale quantities.**
- Efird (2021), "Goldilocks Rounding", *Cancer Informatics*, [doi:10.1177/1176935120985132](https://doi.org/10.1177/1176935120985132) [read in full]: relative effect estimates and their CIs "should not be rounded to a fixed number of decimal places but rather based on the number of significant digits necessary to determine the statistical significance of the result". For values below 1 digits are counted from unity. Source of the 0.996 caution: rounding an upper limit of 0.996 to two decimals "may obscure the statistical significance". Works on the ratio scale; says nothing on coverage.
- Cochrane Style Manual [read as web page]: odds ratios, risk ratios and SMDs "should usually be quoted to two decimal places", with judgment for very large or small values. No CI digit rule and no log-scale advice. The one outward-rounding rule is for number needed to treat ("all decimals being rounded up").
- Bland and Altman (1996) (Zotero `FMVGI6NU`) [abstract only; body blocked]: compute on the log scale, antilog the limits, then display the ratio. A companion page shows CI 0.92 to 1.56 shown as "8% to 56%". No source found says to round the log value.
- CONSORT 2010 E&E has no digit rule [full text searched]. SAMPL says only "round as much as is reasonable". STROBE not read beyond the EQUATOR landing page.

**Skewed posteriors.**
- bayestestR docs [read]: "applying transformations to the distribution will change the resulting HDI"; equal-tailed interval bounds map through transformations. No digit advice.
- Defaults [source read]: brms `print` and rstan `print` use 2 decimals; the brms docs say "significant digits" but the code uses `%.2f`. ArviZ 0.20 `summary` docstring: `round_to` "Defaults to 2" decimals. Both are fixed decimals, not significant digits.
- Nothing found from Kruschke or McElreath on digits (Kruschke's bookdown blocked); nothing beyond Vehtari (above).

**Rounding interval endpoints: outward or nearest.**
- JCGM 101:2008 section 5.5.2 [read in full]: coverage-interval endpoints are reported to the decimal place of the uncertainty. Example: y = 1.024, u = 0.028, interval [0.983, 1.088] becomes 1.02, 0.03, [0.98, 1.09]. That is **nearest** rounding, even though the interval is asymmetric. The GUM's "round up" idea applies to u, not to the endpoints.
- A clinical-trial statistical analysis plan (NCT05359861, SRF388-201 v4.0) [read in full] is the only explicit coverage rule found: "the lower limit will always be rounded down, and the upper limit will always be rounded up in order to preserve the claimed (exact or asymptotic) confidence level", with limits truncated at parameter bounds. One sponsor's SAP, not general guidance; a second SAP the search suggested did not contain the sentence.
- Patil and Kulkarni (2012), *REVSTAT* 10(2) [relevant passages read]: for Poisson CIs, rounding endpoints outward to integers "improved coverage probabilities to a very large extent". A discrete-data coverage result, not a display rule.
- Not found: statistics literature on rounding CI limits for display, or FDA, ICH or ICMJE rules on limits that straddle a null value. ASTM E29 (absolute versus rounding method for conformance) is paywalled; snippet only.

**Asymmetric errors beyond PDG.**
- Barlow, Brazzale and Volobouev, [arXiv:2411.15499](https://arxiv.org/abs/2411.15499) v3 [full text searched]: no digit rule, only incidental "2 significant figures" in table notes. Barlow (2004), physics/0406120 [abstract only].
- JCGM 101 is the only metrology rule found, and asymmetry does not change it.

**Net.** For ratios, count significant digits from unity and keep enough to show which side of 1 an endpoint falls on
(Efird); otherwise two decimals is the convention. Endpoints of asymmetric intervals are rounded to the digits of the
uncertainty, to nearest (JCGM 101), with outward rounding as an optional conservative choice that only a trial SAP
and discrete-data work support. Blocked or unread: Cole BMJ 2015 h1845 (403; already in the note from another route),
Blackstone 2016 (paywall), Bland and Altman body text, STROBE E&E, Cochrane Handbook chapters, JCGM 101 7.9.2.

## Software defaults

Researched 2026-10-26 for JRN-386. Two things I ran myself: base R and `scales` 1.4.0 behaviour, and `pdground` and `uncertainties`
existence and versions (RubyGems, PyPI). The rest was read from docs or source by a subagent and is **not re-verified
line by line**; versions are as the agent reported them. Details and quotes: scratchpad `jrn386_findings.md`
(not committed). Fact-checked 2026-10-26 by a second subagent against docs, source and local runs (statsmodels, pandas, arviz 0.23.4,
matplotlib, plotnine, `uncertainties`, `sigfig`, Vega 5.33 and Vega-Lite 5.23 were run; Stata was not available). No table value was wrong; corrections and the four former gaps are in the
bullets and in "Fact-check results" below. Version numbers with `.9000`-style suffixes are GitHub dev builds; CRAN has modelsummary 2.6.0, gt 1.4.0,
gtsummary 2.6.1, brms 2.23.0, posterior 1.7.0 (the brms 2.23.2 and posterior 1.7.1 I first recorded are not on CRAN, which has brms 2.23.0 and posterior 1.7.0; treat them as dev builds or errors).

**Fixed decimals, same for estimate and SE (the common default).**

| Tool | Default |
|---|---|
| modelsummary 2.6.0.8 | `fmt` default 3 decimals |
| stargazer 5.2.3 | 3 decimals (up to 2 more if a value rounds to zero) |
| texreg 1.40 | 2 decimals |
| gt 1.4.0.9000 `fmt_number` | 2 decimals |
| brms 2.23.2 `print` | `digits = 2`; docs say "significant digits" but the code is `sprintf("%.2f")` |
| rstanarm 2.32.2 | 1 decimal |
| bayestestR / insight | `digits = 2` |
| statsmodels 0.15.0 `summary()` | coefficients 4 decimals, SE, t, CI 3 decimals |
| pandas 3.1.0 | `display.precision = 6` |
| knitr `kable` | `digits = getOption('digits')`, passed to `round()`, then `format()` pads each column to a common decimal count (1.50000 and 22.12346) |
| arviz 0.23.x `az.summary` (the latest PyPI arviz, 1.3.0, has a different API) | docstring says 2, code rounds to 3 decimals |
| matplotlib, plotnine/mizani, d3 (Altair secondary) ticks | one shared decimal count per axis, trailing zeros kept |

**Significant digits, but per number or per column, not tied to the SE.**

- gtsummary 2.6.1.9011: `style_sigfig` 2 digits; `style_ratio` 2 below 1 and 3 above.
- posterior 1.7.1: stores full precision, rounds on print with pillar `sigfig = 3` per column (inferred from code, not run).
- Stata `esttab`: default `a3`, chosen per number: 3 significant decimals below 1 (0.00123456 shows as 0.00123), at least 4 digits above 1 (1.23456 shows as 1.235, 1234.56 as 1234.6). The SE uses the same rule independently, so estimate and SE do not share decimals; t is 2 decimals, p and R2 3. Plain `estout` defaults to `%9.0g`.
- `outreg2`: default `auto(3)`, three significant digits not counting the units digit (the help says 1.234 and 0.123 might be displayed, while 12.345 or 0.1234 will be trimmed), chosen per number with no tie to the SE; fixed decimals are opt-in via `dec(#)` or `bdec`, `sdec`.
- Opt-in only: gt `n_sigfig`, modelsummary `fmt_significant` (formats estimate, SE and CI together, row by row), Python `:.3g`.

**Estimate tied to the uncertainty (the GUM / PDG rule), found only in uncertainty-specific packages.**

- R `errors` 0.4.4: default 1 digit of uncertainty (`errors.digits`); `digits = "pdg"` gives the PDG rule.
- Python `uncertainties` 3.2.3: "If no precision is given, the rounding rules from the Particle Data Group are used"; `.2u` sets the uncertainty's digits. Run: `ufloat(0.8271, 0.1192)` prints `0.83+/-0.12` (PDG keeps two digits for leading digits 100 to 354) and `ufloat(12.2135, 0.03215)` prints `12.213+/-0.032`.
- R `metRology` 0.9-29-2 (source read, not run): `GUM(..., sig.digits.U = 2)` rounds the expanded uncertainty U to 2 significant digits and the value to the same decimal place; its `print` methods use R's default digits with no tie to the uncertainty.
- Python `sigfig` 1.4.0: `round(x, uncertainty=u)` keeps 1 digit of the uncertainty. The agent ran (12.2135, 0.03215) giving "12.21 ± 0.03" and (0.8271, 0.1192) giving "0.8 ± 0.1".
- `pdground` 0.1.4 is a **Ruby gem** (2018, J.P. Araque), not an R or Python package. It rounds the central value and uncertainty by the PDG rule. Not on CRAN.
- arviz-stats 1.3.3 `summary` (`round_to="auto"`): MCSE to 2 significant digits and the mean to the place of 2 x MCSE; not applied to the posterior sd.
- pint 0.26.2 wraps `uncertainties`; the formatting delegation was not fully traced.

**Fact-check results (2026-10-26).**
- Stata `regress`: `set cformat` sets the format of coefficients, SEs and confidence limits (`set pformat` p-values, `set sformat` test statistics). Unset, the format is the command default, an adaptive `%9.0g`-like format; the manual's example prints `-.0065671` and `.0011662` for the weight coefficient and SE and `40.08452` and `2.02011` for the constant, t to 2 decimals and p to 3. So decimals vary per cell and estimate and SE do not share them. Source: [R] set cformat (https://www.stata.com/manuals/rsetcformat.pdf). The exact digit rule is inferred from that example, not stated.
- Vega-Lite and Altair compile to Vega, whose axis `tickFormat` reimplements the d3 logic (`formatSpan` with `',f'` and `precisionFixed(tickStep)`): one decimal count per axis set by the tick step, trailing zeros kept, thousands separators. Rendered: [0, 0.25, 1.0] gives 0.0 to 1.0 in steps of 0.2; [0, 0.0003] gives 0.00000 to 0.00030; [0, 25000] gives 0 to 25,000 with commas. Log scales trim trailing zeros. Digits follow tick spacing, not uncertainty.
- Resolved 2026-10-26 (JRN-400, checked by running or reading source):
  - `pint` 0.26.2 delegates uncertainty formatting to `uncertainties`: a `pint` Quantity of `ufloat(12.2135, 0.03215)` prints `12.213+/-0.032 meter` and of `ufloat(0.8271, 0.1192)` prints `0.83+/-0.12 meter`, the PDG output.
  - `gtsummary` 2.6.1 `tbl_regression`: `estimate_fun` defaults to `label_style_sigfig()` (digits = 2) for untransformed coefficients and `label_style_ratio()` when `exponentiate = TRUE`; `pvalue_fun = label_style_pvalue(digits = 1)`. Source: `R/tbl_regression.R` line 95 and `R/label_style.R`. Digits are per number, not tied to the SE.
  - `posterior` printing via `tibble`/`pillar`: pillar 1.11.1 shows three significant digits (`tibble(x = c(1.23456789, 0.000123456))` prints `1.23` and `0.000123`).
- Not resolvable: the exact Stata `regress` default digit rule. The `set cformat` manual states only that the unset format is the "command-specific default" and gives maximum widths of 9, 5 and 8 characters (cformat, pformat, sformat), which a Statalist reply reads as total characters including sign and decimal point. No source states the default format itself. The manual's example outputs (`-.0065671`, `.0011662`, `40.08452`) suggest an adaptive fit to width 9, not fixed decimals, but that is inference. Stata is not installed here. Dropped.

**Other facts.** No R `sigfig` package on CRAN (`signif_pad` is in `table1`). `broom::tidy.lm` does not round.

**Net.** No regression-table tool (modelsummary, gtsummary, gt, esttab, texreg, stargazer) ties the estimate's digits to its
standard error by default. All use fixed decimals or a per-number significant-digit count, so the estimate and its SE can
disagree on precision. The tools that implement the GUM / PDG rule are the uncertainty-propagation packages (`errors`,
`uncertainties`, `sigfig`, `pdground`) and arviz-stats for MCSE. A rule built on this note would need either a small
helper in the house style or an option wrapper around those packages.

## Style guides

| Source | Rule | Status |
|---|---|---|
| EASE | Numbers in 2 to 3 effective digits | secondary (via Cole) |
| APA 6th | Two decimals generally; exact p to 2 or 3 places | secondary |
| APA 7th | Means and SDs on integer scales to one decimal; other means, SDs, correlations, proportions, t, F, chi-square to two decimals; exact p to two or three places, "p < .001" below that. "Round as much as possible while considering prospective use and statistical precision" ([Numbers and Statistics Guide](https://apastyle.apa.org/instructional-aids/numbers-statistics-guide.pdf)) | read (PDF text) |
| UK ONS Service Manual | Pick a level ("one decimal place or two significant figures") by intended use; "always use the lowest level possible for the intended user"; same rounding throughout; round compared numbers to two effective digits; rounding "must be balanced against the loss of precision". Says nothing about confidence intervals or margins of error ([Rounding](https://service-manual.ons.gov.uk/content/numbers/rounding)) | read via fetch summary |
| AP Stylebook (57th ed., Zotero `SH53NULF`) | "Decimalization should not exceed two places in textual material unless there are special circumstances"; use a zero before the decimal for amounts under 1 (entry "decimal units"). No entry on margin of error, significant digits or rounding found by text search. Poynter's gloss (not AP): percents to whole numbers or one decimal "only if this will not harm the accuracy"; with a 2-point margin of error a fraction of a percent is "meaningless" ([Krueger, 2016](https://www.poynter.org/educators-students/2016/some-guidelines-for-rounding-off-long-numbers/)) | read (epub text from Zotero) |
| Chicago Manual of Style, 18th ed. (Zotero `4T9CTAQ2`; not 17th) | No rule on decimal places or significant digits. Covers the zero before the decimal (9.21, omit for probabilities and correlations), aligning decimals in tables (3.73), and rounding: percentages can sum to 99 or 101, so give the actual total and explain it in a note (3.76) | read (PDF text search) |
| Schwabish (2020), "Ten Guidelines for Better Tables" | Rule 5, "Select the appropriate level of precision": five decimals is rarely necessary and "suggest[s] a level of precision not supported by the data"; but do not use too few digits, since whole-number GDP growth "masks important variation". No numeric rule. *Journal of Benefit-Cost Analysis* 11(2): 151-178 | read (PDF text; Zotero `699VV5XS`, PDF in Drive `zotmoov/`) |
| Urban Institute Data Visualization Style Guide | No rounding or digit rule. Only "All cell data should be decimal aligned" (tables) and a whole-number unit value for unit/waffle charts ([guide](https://urbaninstitute.github.io/graphics-styleguide/)) | read via fetch summary; absence confirmed only by that summary |
| AMA | p to two decimals | secondary |
| Cochrane Style Manual | OR, RR, SMD usually two decimals; use judgment for very large or small | secondary (search excerpt) |
| NEJM | p: 0.12, 0.012, 0.001, <0.001 | secondary (GraphPad table) |
| JMIR | Exact p, two decimals | secondary |
| The Economist, *Writing with Style: The Economist Guide* (Lane Greene, Pegasus Books, 2023; the current guide, local epub in iCloud Books) | "Be consistent in the number of significant figures you give... Often, giving two significant figures is enough." "Do not omit significant zeros. 8% is not the same as 8.0%" (8% means 7.51% to 8.49%, 8.0% means 7.95% to 8.049%). Numbers entry: "treat all numbers with respect. That usually means resisting the precision of more than one decimal place, and generally favouring rounding off"; do not compare a fraction with a decimal. Statistical significance section says "significant" does not mean "large", so give effect size. No rule on confidence intervals, margins of error or digits of an uncertainty. Round fractions ("a third", "doubled") preferred to percentages | read (epub text) |
| EU Data Visualisation Guide | Remove digits the data cannot support; change units rather than carry digits; one decimal is generally enough; drop trailing zeros on axis labels; too many digits on a value with a CI misleads, so de-emphasize or omit the central label; percentages in pie/stacked charts may not sum to 100, so add a note or a digit | read via fetch summary ([guide](https://data.europa.eu/apps/data-visualisation-guide/number-rounding)) |
| Eurostat | Round table to a common position set by smallest value at two significant digits | secondary |
| UK Ethnicity Facts and Figures | Whole numbers or 1 decimal by data quality; consistent across table, chart, text | secondary |
| Datawrapper | Supports rounding to significant digits for values spanning orders of magnitude | secondary |

Pattern: journal and agency guides specify **decimal places** because they are easy to enforce, and the
methodologists (Cole, Ehrenberg, Vehtari, Astier and Wolak) argue for **significant digits tied to
precision**. Checked 2026-10-26 for JRN-382: APA 7, ONS, AP, Chicago 18, Urban. The new guides repeat the pattern: APA 7 and ONS
are the only ones that tie digits to use or precision, and neither ties them to a stated uncertainty. AP's two-decimal cap is
a ceiling, not a link to precision, and AP has no entry on margin of error; the link is Poynter's advice. Chicago 18 has no digit rule at all. None says to keep one or two digits of
the uncertainty and round the estimate to match.

Economist: the 9th ed. (2005, Zotero `CH4BRRIJ`) has its PDF missing on disk, but the 2023 *Writing with Style* is the current guide and I read it from the local epub (row above). The older F1000Research quote ("resist more than one decimal place") matches the 2023 Numbers entry.
Dropped by decision (2026-10-26): the **FT Style Guide** and the **Times Style Guide** are out of scope, and Tufte (`WHQ8JDRK`) has nothing on this topic.

## Evidence on readers

Researched 2026-10-26 for JRN-384 (subagent; DOIs checked against Crossref and the Witteman and van der Bles numbers against the agent's findings file).
**Headline: no experiment found varies the digits of an estimate or its interval endpoints crossed with showing or not showing an interval.**
The evidence is on point estimates without intervals, so "go coarser for readers" (Bottom line 4) is **extrapolated from point-estimate studies plus
the convergence of style guides and methodologists**, not shown for estimate-plus-interval displays.

**Comprehension and recall (supports coarser).**
- Witteman, Zikmund-Fisher, Waters, Gavaruzzi and Fagerlin (2011), *J Med Internet Res* 13(3):e54, [doi:10.2196/jmir.1656](https://doi.org/10.2196/jmir.1656) [full text read]. Randomized, N = 3,422, mock kidney-cancer lifetime-risk calculator, a point estimate of about 2% shown with 0 to 3 decimals, no interval. Integers were rated most believable (P = .03, partial eta-squared .003) and recalled better (odds ratios 0.61 to 0.70 for any decimals). "Adding decimal places in risk calculators offers little to no benefit and some cost." The best direct evidence; effects are small and the setting is hypothetical.
- Nguyen, Hofman and Goldstein (2022), CHI '22, ["Round Numbers Can Sharpen Cognition"](https://doi.org/10.1145/3491102.3501852) (Zotero `WWINC6AG`; [PDF](https://www.cs.cmu.edu/~hn1/papers/CHI2022_RoundNumbers.pdf)) [full text read]. Preregistered randomized experiment, 1,300 MTurk workers recruited, final sample 1,047 (547 Precise, 500 Round) after excluding 253 (204 failed an attention check, 44 recalled the California population exactly, 5 invalid completion codes). Three news snippets with six focal numbers, shown precise (41,282) or rounded to one leading digit (40,000); participants later recalled each number and made estimates from them. A response counted as approximately correct within 10% of the precise value. Result: 49% approximately correct in the Precise condition vs 68% in the Round (95% CI of the difference -0.21 to -0.16), and about 20 points per individual recall task. Two preference surveys: people preferred more precision when rounding options were digits only ("2,500,000") than with modifier terms ("2.5 million"). Limits: large integers in news stories (thousands to millions), accuracy judged against the precise value; says nothing about decimals or intervals.
- Olsen (2013), *Judgment and Decision Making*, [doi:10.1017/s1930297500006021](https://doi.org/10.1017/s1930297500006021) [abstract only]: the rightmost digit of reported grades was almost fully ignored.
- Not experiments: Gelman, Pasarica and Dodhia (2002) (Zotero `T6LQDJEV`) and Koschat (2005) argue with redesigned tables. No experiment tests Ehrenberg's or Wainer's two-digit claim, and none applies Miller's 7 +/- 2 to displayed digits.

**Perceived confidence and credibility (mixed; the "extra digits buy credibility" worry is weakly supported).**
- Jerez-Fernandez, Angulo and Oppenheimer (2014), *Psychological Science* 25(2):633-635, [doi:10.1177/0956797613504301](https://doi.org/10.1177/0956797613504301) (Zotero `GAJYVQ4N`) [full text read]. Study 1: 187 undergraduates saw answers to 10 river and mountain length questions, ostensibly from another participant, either imprecise (rounded to hundreds, 2,600 miles) or precise (2,611). The answerer was rated more confident when precise (M = 6.26 vs 5.76 on an 8-point scale). Study 2: 163 MTurk participants; precise advice was weighted more and precise advisors chosen above chance (one-sample t(165) = 4.43, p < .0001, d = 0.69, as reported). Short report, quiz-style answers, no interval.
- Zhang and Schwarz (2013), *J Exp Soc Psychol* 49:944-946, [doi:10.1016/j.jesp.2013.04.002](https://doi.org/10.1016/j.jesp.2013.04.002) [full text read; three studies: N = 112; 2a N = 104, 95 analyzed; 2b N = 70]: precise anchors ($29.75 vs $30) pull estimates more, but only from a human communicator and only when the precision is relevant. Automated output showed no effect.
- Olsen (2018), *J Behav Public Admin* [full text read; n = 1,505, three experiments]: no convincing precision effect, [doi:10.30636/jbpa.11.19](https://doi.org/10.30636/jbpa.11.19). People mostly chose the forecast with the negative outlook; the weak preference for the round forecast held for growth (76%) and unemployment (79%) but also for the deficit in both conditions (55% and 58%), so it is not tied to optimism.
- Abstract-only or paywalled: Janiszewski and Uy (2008), Zhang and Schwarz (2012), Schultze and Loschelder (2020; weak monotone effect, no backfire from excess precision), Pena-Marin and Bhargave (2016; round numbers read as more stable and lasting), Pena-Marin and Yan (2020, [doi:10.1002/jcpy.1178](https://doi.org/10.1002/jcpy.1178); less precise values are easier to process, more precise read as more accurate), Wadhwa and Zhang (2019 issue, online 2018, [doi:10.1016/j.obhdp.2018.08.005](https://doi.org/10.1016/j.obhdp.2018.08.005); six experiments, round health numbers gave stronger preventive intentions), Lee et al. (2018, [doi:10.1016/j.obhdp.2018.03.001](https://doi.org/10.1016/j.obhdp.2018.03.001); six studies, N = 1,580: precise first offers make people less likely to enter a negotiation) and Mason et al. (2013; abstract withheld). Hayward and Fitza (2017) is an archival study of earnings guidance, not an experiment. Xie and Kronrod exists only as a conference abstract: do not cite.

**Showing uncertainty (digits not manipulated).**
- van der Bles, van der Linden, Freeman and Spiegelhalter (2020), *PNAS*, [PMC7149229](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7149229/) [doi:10.1073/pnas.1913678117](https://doi.org/10.1073/pnas.1913678117) (Zotero `JW8NHR6Q`) [full text read]. Four online experiments (n = 4,249) plus a BBC News field experiment (n = 1,531), a point estimate alone vs a range added. The digit count is the same in every condition (unemployment figures to thousands, tiger counts to units, e.g. "2,226 tigers" with a range of 1,945 to 2,491). "Communicating uncertainty numerically only exerted a minor effect on trust."
- Dries, Schneider, Oeberst, McDowell, Egharevba and Rebitschek (2026), "The impact of uncertainty communication on trust in its sources: a systematic review and meta-analysis", *R Soc Open Sci* 13(4), [doi:10.1098/rsos.251896](https://doi.org/10.1098/rsos.251896) (Zotero `SEJEM5YA`) [abstract and first 10 of 24 pages read]: a random-effects meta-analysis of 28 studies finds no overall effect of uncertainty communication on trust in the source (Hedges' g = 0.00, 95% CI -0.05 to 0.06; 23 of 28 studies null; the same in the 7 studies with clean control conditions). Probably the systematic review a search summary half-remembered (not the Scientific Reports algorithm-errors paper). It does not isolate digits.
- Hoekstra et al. (2014) on misinterpreting CIs: exists, not read, no digit manipulation. Teigen (2022) (abstract): interval width acts as a credibility cue.
- Searches for Hullman, Padilla, Kay, Kale, Fischhoff, Fagerlin, Zikmund-Fisher, Peters and Gigerenzer found no digit-count manipulation. Searches for false or spurious precision found only meta-analysis and journalism-ethics uses. The Padilla, Kay and Hullman chapter (`KT5B9Z9Z`) was searched for rounding words earlier and had no digit guidance.

**Reading of the evidence.** For point estimates there is modest direct support for fewer digits (Witteman, Nguyen). The credibility
benefit of extra digits shows up in lab advice and quiz settings, depends on a human and task-relevant source, and is null or reversed for official and risk
numbers (Olsen, Witteman). Whether extra digits next to an interval mislead readers is untested.

**Added after a fact-check (2026-10-26, subagent; DOIs checked against Crossref).**
- Closest hit to the gap: Buchanan and Piercey (2023), "Forecast Rounding, Forecast Uncertainty, Managers' Language, and Investors' Judgments", *J Financial Reporting* 8(2), [doi:10.2308/jfr-2020-002](https://doi.org/10.2308/jfr-2020-002) [abstract only]. Three experiments cross a rounded (10 percent) against an unrounded (9.73, 10.00 or 10.27 percent) sales-growth forecast with forecast uncertainty and find no replicable effects. Whether the uncertainty is a displayed interval or a verbal description is not known. The uncertainty is the forecast environment, not necessarily an interval shown beside the number. No accessible version exists (publisher PDF behind a bot check, no open-access or working-paper copy), so JRN-395 was skipped and the abstract is all that was read.
- Context, not reader experiments: Barnett (2018), *F1000Research* 7:1576, [doi:10.12688/f1000research.14488.3](https://doi.org/10.12688/f1000research.14488.3), audits decimals in 43,000 percents from 2017 abstracts (55% followed guidelines, 33% used too many places; percents tied to CIs excluded). Freese (2014), "Defending the Decimals", *Sociological Science*, [doi:10.15195/v1.a29](https://doi.org/10.15195/v1.a29), argues extra digits let readers recover p-values, a counterweight to "go coarser". Elliott (2026), "Spurious precision", *Optom Vis Sci*, [doi:10.1002/ovs2.70073](https://doi.org/10.1002/ovs2.70073), is apparently commentary (no abstract retrieved). Ferson et al. (2015), "Natural language of uncertainty: numeric hedge words", *Int J Approx Reasoning*, [doi:10.1016/j.ijar.2014.11.003](https://doi.org/10.1016/j.ijar.2014.11.003), unread.
- Author and topic searches (Hullman, Padilla, Kay, Joslyn, Zikmund-Fisher, Fagerlin, Peters, Gigerenzer, Spiegelhalter, Fischhoff, Budescu) on Crossref and OpenAlex found no digit-count manipulation next to an interval.
- Olsen (2013) full text is in Zotero, so it is not abstract-only; its abstract (N = 1,156) matches the note.
- Still unverified: Hoekstra 2014, Washburne 1927, Wainer 1993, Gelman, Pasarica and Dodhia 2002, Koschat 2005; full texts of Janiszewski and Uy 2008, Zhang and Schwarz 2012, Schultze and Loschelder 2020 and the other abstract-only papers (publisher PDFs were bot-blocked).

Attributions I could only find second-hand: Washburne (1927) on two-digit tables, and Wainer's 1993 Chance
column "Visual Revelations" (people can't process more than two digits easily; more are rarely
statistically justified; people seldom care beyond two). In the
[Round to two digits](https://www.edwardtufte.com/?p=311) thread Tufte replied that digits depend on the
data behind the calculation and that most social sciences are one- or two-digit sciences.

## Chart scales and units

Tick-label positions, "nice" numbers and tick-label precision were researched for JRN-385 and moved to the
data-visualization branch (`data-visualization/research_notes/Data visualization style guide research/tick_label_precision_and_nice_numbers.md`,
commit 8edcbfb8). The one finding that bears on this note: tick-label digits follow the **tick spacing** (one shared
decimal count per axis, trailing zeros kept), while the digits of an estimate follow its **uncertainty** and drop trailing
zeros. No tool found ties the two. Data labels carry the estimate, so the rules above apply to them.

## Comparison on one example

Estimate 2.0431, SE 0.3127 (illustrative numbers, not from a source):

| Rule | Output |
|---|---|
| GUM, two digits of U | 2.04 ± 0.31 |
| PDG (digits 312 fall in 100 to 354) | 2.04 ± 0.31 |
| Cole (SE to one or two digits) | 2.0 (SE 0.3) or 2.04 (SE 0.31) |
| Vehtari / Ehrenberg, two significant digits | 2.0 |
| Astier and Wolak | 2.0 (units digit is distinct since 0.31 < 1/z; tenths digit is not since 0.31 > 0.1/z; report to the first non-distinct rank, tenths; hand calculation with z of about 1.645, not run in `modelsummary`) |
| Fixed three decimals | 2.043 (0.313) |

The Astier and Wolak row is my own hand calculation from their definition. Verify against `modelsummary`.

## Open questions and next steps

Done 2026-10-26: Gelman, PDG, Ehrenberg, TN 1297 section 7, EU guide, first pass on reader evidence.

1. Still unread in full: Oppenheimer et al. 2014, van der Bles et al. (2019, 2020; both in Zotero, neither varies digits), the Economist Style Guide
   itself, and TN 1297's PDF (needs OCR). Wainer (1997) read 2026-10-26.
2. Style guides: none left to read. FT, Times and Tufte dropped. Economist read via the 2023 edition (see Style guides). JRN-382 covered APA 7, ONS, AP 57th, Chicago 18, Urban.
3. Asymmetric and non-normal uncertainty: researched 2026-10-26 (section above). Still open: no general guidance on
   coverage-preserving rounding for display; skewed-posterior digits beyond Vehtari.
4. Reader evidence: researched 2026-10-26 (section above); no experiment crosses digits with showing an interval. Jerez-Fernandez 2014 read. Buchanan and Piercey 2023 (closest design) has no accessible full text and was skipped. The gap stays open: a survey experiment on that design was considered and decided against (JRN-396 canceled).
5. Chart-specific guidance: tick-label precision moved to the data-visualization branch (see Chart scales and units). Still open: tying data-label digits to the plotted interval.
6. Rounding up to preserve conservatism vs nearest: see the asymmetric section; JCGM 101 uses nearest for endpoints.
7. Software: researched and fact-checked 2026-10-26 (section above). Nothing left open except the undocumented Stata `regress` default, which was dropped (JRN-400).
