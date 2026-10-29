---
type: regex
pattern: '(?<![\d.])1\.2(?!\d)\D{1,8}0\.4(?!\d)'
match: contains
target: last_message
---

1.2473 (0.41) rounds to 1.2 and 0.4: PDG keeps one digit for leading digits 410.
