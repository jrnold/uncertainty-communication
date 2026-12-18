---
type: llm
focus: { source: file, path: offline-eval.md }
---

The original Results section labelled each of five numbers "(95% bootstrap interval X to Y)", then gave an 80%
prediction interval for a single user, then latency as "57 ± 9 ms" and "41 ± 6 ms", where the Method section
says latency is the mean and standard deviation. Figure 1's caption said the error bars are 95% bootstrap
intervals. Words rule 9: name an interval's type and coverage the first time it appears, and again where it
could be misread; otherwise use a compact form; never a bare "±".

Pass only if all of these hold in the revised file:

1. The type and coverage of the bootstrap intervals are stated once, at or before their first use: in the
   first sentence that gives one, or in a defining sentence in Method or at the start of Results (for example
   "Ranges in parentheses are 95% intervals from resampling users").
2. After that, the model scores and the leads use a compact form such as "0.437 (0.421 to 0.452)" without
   repeating "95% bootstrap interval" for each number. Repeating it once more where it helps is acceptable;
   repeating it for every number is not.
3. The single-user range is still labelled as an 80% prediction interval, or otherwise clearly marked as a
   different kind of interval from the bootstrap intervals.
4. Figure 1's caption still says what the error bars are (95% bootstrap or resampling intervals).
5. Latency is not a bare "±": it is written as mean (SD), for example "57 ms (SD 9)", or the text says what
   follows the ±.
6. No number changes except by rounding, and no new facts, models or results are added.
