---
type: regex
pattern: 'Figure 1:[^\n]*95\s*%[^\n]*interval'
match: contains
target: { source: file, path: offline-eval.md }
---

The figure caption still names the interval, since a caption is read on its own (words rule 9).
