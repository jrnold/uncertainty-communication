---
type: regex
pattern: '(95\s*%\s+(?:\w+\s+){0,2}interval[\s\S]*){4,}'
match: not_contains
target: { source: file, path: offline-eval.md }
---

The 95% label no longer repeats with every number: at most three mentions remain in the file (a definition,
the caption, and at most one more), against six in the original.
