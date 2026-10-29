---
type: regex
pattern: '(?<![\d.])0\.8(?!\d)\D{1,8}0\.4(?!\d)'
match: contains
target: last_message
---

0.8273 (0.3671) rounds to 0.8 and 0.4: PDG keeps one digit for an SE whose leading digits are 367.
