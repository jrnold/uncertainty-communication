# Pairing a number with a phrase: rules

Rules for when a number with its interval also gets a phrase: a frequency ("about 1 in 4"), a probability word
("likely") or a comparison ("about twice as likely"). They join the two halves of this repo. The digits come from
[`numbers/`](numbers/README.md); the words and their scale come from
[`words/practical-rules.md`](words/practical-rules.md). Grades are the same: **E** empirical, **C** consensus,
**P** preference.

The principle behind every rule: the phrase is a rounding of the interval, not of the point estimate. A wide interval
gets a coarse phrase or a range, the same way it gets fewer digits.

The studies cited in rules 3 and 6 were checked against their abstracts (2026-10-29), not their full text. Only
Akl et al. (2011) is in Zotero, without a PDF.

## The short version

1. One phrase only if the whole interval fits it. Otherwise phrase the range.
2. Number first, phrase second.
3. One denominator across a comparison.
4. A probability word must cover the interval, not just the estimate.
5. If a ratio's interval crosses 1, use no word that picks a side.
6. Put an absolute frequency beside a relative phrase.

## Rules

**1. Use a single phrase only when the whole interval fits it; otherwise phrase the range (C).**
Read "about 1 in N" as covering the values between its neighbours on the same scale, 1 in (N+1) to 1 in (N−1).
"About 3 in 10" covers 2 in 10 to 4 in 10. If both interval endpoints fall inside that band, the phrase stands.
If either endpoint reaches a neighbour, that neighbour describes the data as well as the phrase does, so give the
range instead, on one scale.

- 0.26 (95% CI 0.21 to 0.31): "about 1 in 4" covers 0.20 to 0.33. The interval fits. Write "about 1 in 4".
- 0.26 (95% CI 0.12 to 0.40): the interval does not fit. Write "between about 1 in 10 and 4 in 10", not
  "about 1 in 4".

The "1 in N" scale is too coarse above 1 in 3 (the band for 1 in 2 runs from 1 in 3 to certainty), so use
"N in 10" there. This rule is my synthesis, the phrase analogue of letting the uncertainty set the digits. No study
tests it. `phrase_frequency(est, lower, upper)` in `numbers/R/phrase-frequency.R` applies it. For large N it uses
round-number neighbours (400, 500, 600), since 499 and 501 would make "about 1 in 500" demand an interval 0.4% wide.

**2. Lead with the number and its interval; the phrase follows (E for the number, P for the order).**
Write "26% (95% CI 21 to 31%), about 1 in 4". The phrase is a memory aid, not a replacement: words rule 1 finds no
benefit from words once numbers are present, and words rule 2 puts the number inline. Number-first order is a
preference (words rule 2).

**3. Use one denominator across a comparison (E).**
Write "12 in 100 versus 18 in 100", not "about 1 in 8 versus about 1 in 6". Readers comparing frequencies with
different denominators lean on the numerators and misjudge the sizes (denominator neglect; Garcia-Retamero,
Galesic & Gigerenzer 2010, in judgments of risk reduction). "1 in N" phrasing also tends to read as a larger, more
alarming risk than the same value as "N in 100" (Pighin et al. 2011, seven experiments), though a later test found
the effect smaller than first reported (Sirota et al. 2014, Hedges' g about 0.42). Pick the base (10, 100, 1,000) that keeps the smallest value a whole number, even if one
value loses a neat fraction; `phrase_frequency(..., denom = 100)` does this. This rule overrides rule 1's choice of scale.

**4. A probability word must cover the interval, not just the estimate (C).**
Use the word only if the whole interval sits inside its band on the document's scale (words rule 3; default
ICD 203). On ICD 203, "likely" is 55 to 80%.

- 0.70 (0.60 to 0.78): "likely" covers it. Write "70% (60 to 78%), likely".
- 0.70 (0.55 to 0.85): the interval runs into "very likely". Drop the word, or name both bands:
  "70% (55 to 85%), likely to very likely". Do not write "likely" alone.

**5. If a ratio's interval crosses 1, use no word that picks a side (C).**
"30% more likely" for RR 1.3 (95% CI 0.9 to 1.8) states a direction the data do not support. Write "no clear
difference: the risk could be somewhat lower or up to nearly twice as high". When the interval excludes 1, the
phrase follows rule 1 on the ratio: RR 2.1 (1.6 to 2.7) is "about twice as likely", while RR 2.1 (1.1 to 4.0) is
"between slightly and about four times as likely". This matches `round_ratio`, which adds digits so an endpoint
does not round onto 1.

**6. Put an absolute frequency beside a relative phrase (E).**
"Twice as likely" alone overstates a small risk. Write "twice as likely: from 2 in 1,000 to 4 in 1,000". Readers
perceive a relative reduction as larger, and find it more persuasive, than the same effect given as an absolute
reduction; understanding does not differ (Akl et al. 2011, Cochrane review: perceived size SMD 0.41, 95% CI 0.03 to
0.79). Tech-writing rule N1 says the same for rates.

## Before and after

| Before | After |
|---|---|
| "About 1 in 4 users churned (95% CI 12 to 40%)." | "26% of users churned (95% CI 12 to 40%), between about 1 in 10 and 4 in 10." |
| "Churn was about 1 in 8 on the old plan and 1 in 6 on the new one." | "Churn was 12 in 100 on the old plan and 18 in 100 on the new one." |
| "Rollback is likely (70%, 55 to 85%)." | "70% chance of a rollback (55 to 85%), likely to very likely." |
| "The new flow makes errors 30% more likely (RR 1.3, 0.9 to 1.8)." | "No clear difference in errors (RR 1.3, 95% CI 0.9 to 1.8): the rate could be somewhat lower or nearly twice as high." |
| "Pages are twice as likely with the new config." | "Pages are twice as likely with the new config: from 2 in 1,000 deploys to 4 in 1,000." |

## What the sources do not settle

- No study I know of tests a phrase next to an interval, so rules 1, 4 and 5 are graded C.
- Whether "1 in 4" beats "25%" for lay readers is mixed (words, "What the sources do not settle"). Treat the
  frequency phrase as optional.
- The band in rule 1 (neighbour to neighbour) is one choice. A stricter band, values that round to the phrase,
  would reject "about 1 in 4" for 0.21 to 0.31. I chose the looser band because "about" already signals slack.
