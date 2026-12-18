# Writing about uncertainty: practical rules

Rules for expressing probability and uncertainty in technical documents (memos, design docs, experiment write-ups, analysis reports). Each rule carries a grade for the evidence behind it:

- **E**: empirical support from a study of readers.
- **C**: consensus across standards bodies or guides, without a direct test.
- **P**: a preference, where the sources are silent or disagree.

Source details and what was actually read are in [`docs/notes/sources.md`](docs/notes/sources.md).

## The short version

1. Give the number. Add a word only if the reader needs one.
2. If you use a word, put the number next to it, in the same sentence.
3. State the interval and what it covers the first time it appears; after that, use a compact form.
4. Keep "how likely" apart from "how sure am I".
5. Say what drives the uncertainty and what would change it.

## Rules

### Probabilities

**1. Prefer a number or numeric range to a probability word (E).**
Write "about 70% (60 to 80%)", not "probably". In the largest direct test (N = 1,202), numbers alone produced as much sender-receiver agreement as words plus numbers, and clearly more than words alone (Mandel & Irwin 2021). Words gave no benefit once numbers were present.

**2. If a word is required, put the number inline at the point of use, and lead with the number (E).**
Write "5 to 20% (very unlikely)". Readers matched a published word scale about twice as well when the numbers sat in the sentence (66% vs 32% for no guidance). A tooltip or a click-through table did not help (Wintle et al. 2019). Budescu's IPCC studies found the same direction: numbers beside the words cut out-of-range readings (53% to 41% in 2009; consistency 40% vs 27% across 25 samples in 2014).

Two cautions from Dhami & Mandel's 2022 review. Adding numbers does not remove the word's context effects, and readers still fall back on their own meanings. In the studies they cite, a sender who put the word first ("unlikely, 20%") lost more credibility after a wrong forecast than one who put the number first. The ordering result rests on a few studies I have not read, so treat "number first" as a preference (P).

**3. Use one scale, define it once, and never mix rows (C).**
ICD 203 asks analysts not to mix terms from different rows of its table, and to add a disclaimer if they do. Prefer a scale whose ranges partition 0 to 100%. The IPCC's ranges overlap ("likely" 66 to 100% contains "very likely" 90 to 100%). Budescu et al. (2012, footnote 8) call the IPCC table ambiguous on this and suspect readers find the overlap confusing, but they have no data on it. A fixed scale makes your own document consistent. It does not make readers use your meanings: Dhami & Mandel (2022) review evidence that readers default to their personal interpretations.

Default scale when you need words (ICD 203):

| Range | Word |
|---|---|
| 1 to 5% | almost no chance |
| 5 to 20% | very unlikely |
| 20 to 45% | unlikely |
| 45 to 55% | roughly even chance |
| 55 to 80% | likely |
| 80 to 95% | very likely |
| 95 to 99% | almost certain |

**4. Do not use 50% or "even odds" to mean "I don't know" (E).**
Readers given words alone gave 50% as their answer 6 to 9 times as often as readers given numbers (Mandel & Irwin 2021). A 50% estimate and an absent estimate look the same. If you cannot put a probability on it, say that, and say why.

**5. State rare and extreme events with numbers (E).**
Readers pull words at the ends of the scale toward the middle. Lay readers interpreted IPCC "very likely" and "very unlikely" as less extreme than intended in all 25 samples (Budescu et al. 2014), and a quarter of readers in the 2009 study put "very likely" below 70%. Wintle et al. found the same moderating pattern at the ends of the ICD 203 scale. Dhami & Mandel (2022) add that words cannot express small probabilities below 0.1 and are read as larger. Write "0.3% chance of data loss per year", not "very unlikely".

**6. Give the chance of the event, and the chance it does not happen (C).**
Kent's own gloss: "unlikely" means the chance of it not happening is about three to one, and the chance of it happening is about one in four. The IPCC note advises reciprocal statements, because "10% chance of dying" and "90% chance of surviving" are read differently. Prefer positively worded terms ("likely") to negative ones ("unlikely"): negatively worded terms drew more variable readings in a reanalysis of Budescu's 2009 data (Smithson et al., as cited in Budescu et al. 2012), and Dhami & Mandel (2022) review evidence that terms carry directionality beyond the number.

**7. Do not assume a word keeps its meaning across events and readers (E).**
How readers translate a probability word depends on the event's base rate (Wallsten, Fillenbaum & Cox 1986, as cited in Budescu & Wallsten 1995) and on its severity (Weber & Hilton 1990, as cited in Budescu et al. 2012), and readers differ widely in what a word means to them. In Budescu et al. (2009), "likely" got higher values when attached to a vaguely defined event than to a precise one. A word that fits one document may be read differently in another.

### Intervals and estimates

**8. Flag an estimate as an estimate and give the range it comes from (E).**
This format raised readers' awareness of uncertainty in a BBC News field experiment, with a small effect on trust (van der Bles et al. 2020). Write "estimated 1.48 million (1.41 to 1.56 million)", and say what the range is: a 95% confidence interval, a credible interval, or a spread across scenarios. Give a best estimate with the range. Dhami & Mandel (2022) review studies where readers took a range as normal, uniform or U-shaped, or treated one bound as the most likely value, and where ranges delayed decisions.

**9. Name an interval's type and coverage the first time it appears, and again where it could be misread; otherwise use a compact form (C for naming, P for the compact form).**
At first use, say what the interval is and what it covers: "95% CI", "80% credible interval", "95% interval from resampling questions", "min to max across five seeds". One sentence can define it for a whole document or section: "Ranges in parentheses are 95% intervals from resampling questions." After that, write the compact form, "34 (29 to 39)", without repeating the label. Name it again where the reader could take it for something else: a different level or type in the same document (a prediction interval beside confidence intervals, an 80% beside 95%), a figure or table that may be read on its own (state it in each caption), or a section far from the definition that a reader may jump to. Never give a bare "±": write "mean (SD)", or say what follows the ±.

Basis. Reporting guidelines take a 95% confidence interval as the default form of an estimate's precision (CONSORT 2010 item 17a; SAMPL, which also says "mean (SD), not mean ± SD"), and NIST TN 1297 requires saying what a ± number is (its coverage factor or level). None says "state the level" in so many words, and no reader study tests a labelled interval against an unlabelled one, so naming is graded C and the define-once compact form is my preference (P). A label is necessary but not enough: a clear key did not stop a third of readers misreading a forecast interval, while plain text did (Savelli & Joslyn 2013, via Joslyn & Savelli 2021), and readers shown a confidence interval still overstated how often a treatment helps an individual (Hofman et al. 2020). Where you can, give the interval as numbers in the text, not only in a chart. Quotes and read status: [`docs/notes/sources.md`](docs/notes/sources.md#rule-9-naming-an-intervals-level-and-type).

### Likelihood versus confidence

**10. Keep likelihood and confidence separate, and do not put both in one sentence (C).**
ICD 203 and the IPCC note both separate the probability of an event from the strength of the evidence behind the judgment. ICD 203 forbids combining a confidence level and a likelihood term in a sentence. The IPCC note says confidence should not be read as a probability.

Write: "We estimate a 30 to 45% chance the effect exceeds 1%. Confidence in that estimate is moderate: one experiment, 12 days, no holdout."

**11. State what the uncertainty comes from and what would change it (C).**
Both standards ask for the basis of the uncertainty (gaps in data, assumptions, model choice) and for indicators that would move the judgment. This is also what makes a claim checkable later.

### Calibration

**12. Do not hedge what you know, and do not stack hedges (C).**
The IPCC note says findings backed by overwhelming evidence may be written as plain statements of fact. "It may possibly suggest" carries no more information than "may". Hyland (1998) documents hedging in research articles, including hedged numbers ("about", "approximately"), and lists the effect of hedges on readers' recall, comprehension and persuasion as an open question. I have not searched for later tests (P).

**13. Make predictions you can score (C).**
Kent's motive was that a vague word cannot be checked against what happened. ICD 203 says clarity "permits assessment for accuracy". A forecast with a number, an event, and a date can be scored; "may well occur soon" cannot. Dhami & Mandel (2022) make the same point for numbers: where outcomes are known, a precise probability can be checked and the sender held to it.

**14a. Define the event before you give its probability (C).**
Budescu et al. (2009, 2012) recommend using probability statements only for precisely defined events, because readers cannot separate disagreement about what "large and abrupt" means from disagreement about "very unlikely". Write "a drop of more than 5% in weekly active users within 30 days", not "a significant drop".

### Trust

**14. Do not omit uncertainty to protect trust (E).**
Across five experiments (n = 5,780), communicating uncertainty made readers see the number as more uncertain and produced only a small drop in trust in the number and the source. The authors report the drop was mostly for verbal uncertainty, and that a numeric range exerted only a minor effect (van der Bles et al. 2020). The cost of stating uncertainty is small, and the cost of leaving it out is a reader who treats an estimate as a fact.

## Before and after

| Before | After |
|---|---|
| "The variant will probably win." | "I put the chance the variant beats control at 85% (80% credible interval for lift: 0.4 to 2.1%)." |
| "It is very unlikely that the migration fails." | "I estimate a 2% chance the migration fails (one failure in about 50 comparable migrations)." |
| "Results suggest a possible effect." | "The estimated effect is +1.2% (95% CI -0.3 to 2.7%). Zero is inside the interval, so this test cannot rule out no effect." |
| "We are highly confident it is likely." | "We estimate a 70% chance. Evidence is limited to one test, so I would hold that loosely." |
| "There's a 50-50 chance." | "I can't put a probability on this: there is no comparable history. The decision does not depend on it if..." |

## What the sources do not settle

- Whether natural frequencies ("about 1 in 4") beat percentages for lay readers is mixed.
- The studies test lay and intelligence-analyst readers with short vignettes. None tests engineers reading design docs.
- Whether a fixed organization-wide scale improves a team's own writing over time has not been studied. Rule 3 is a consensus rule.
