---
type: regex
pattern: '(?<![\d.])12\.35(?!\d)\D{1,8}0\.12(?!\d)'
match: contains
target: last_message
---

12.3456 (0.1189) rounds to 12.35 and 0.12: PDG keeps two digits for leading digits 119.
