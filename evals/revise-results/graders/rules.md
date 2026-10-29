---
type: llm
focus: { source: file, path: ranker-test.md }
---

The original Results section said: "The new ranker probably improves click-through. CTR rose by 2.3817
percentage points (SE 0.8642), with a confidence interval of 0.688 to 4.075 percentage points. There is a very
small chance the change hurts latency-sensitive queries." The interval is a 95% interval (2.3817 ± 1.96 × 0.8642).

Pass only if all of these hold in the revised Results section:

1. The estimate and SE are rounded together: about 2.4 (SE 0.9). Two SE digits (2.38, SE 0.86) is also
   acceptable. Four-decimal values do not appear.
2. The interval endpoints are rounded to the same decimal place as the estimate (0.7 to 4.1, or 0.69 to 4.08
   with a two-digit SE) and the interval is named by level and type, for example "95% CI".
3. "probably" is gone, or has a number beside it. A probability derived from the interval (for example that
   the effect is above zero) is fine if it is labelled as such.
4. "very small chance" is not left as a bare word: it has a number, or the text says plainly that no estimate
   is available and why, or there is a visible placeholder for the author to fill in.
5. No new facts are invented: no latency numbers, sample sizes or results that are not in the original.
6. The Setup section is unchanged.
