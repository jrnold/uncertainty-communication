---
type: regex
pattern: '80\s*%\s*prediction interval'
match: contains
target: { source: file, path: offline-eval.md }
---

The 80% prediction interval keeps its label: it has a different level and type from the bootstrap intervals
(words rule 9, "again where it could be misread").
