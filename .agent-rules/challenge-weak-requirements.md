---
filed: 2026-09-26
kind: knowledge
project: engage
---

# Challenge Weak Requirements; Count Supporting Machinery

A feature's cost includes every piece of supporting machinery it drags in (state fields, widened signatures, generic UI, config/API surface). AI feels no hand-writing friction, so:

- On weakly specified/motivated requests, question the requirement first (need, user, existing mechanism) before designing.
- Enumerate supporting machinery as part of a proposal's price; single-feature machinery is a red flag — prefer deriving from existing state.
- Before extending a mechanism, check whether it's used at all (grep/DB); prefer removing unused mechanics over building on them.

Example failure: a vague "reward fast answers" idea (`speed_bonus_values`) dragged in an order-tracking state field on two structs, a widened scoring signature, a generic UI component, and config/API surface — never used by any stored design; removal touched 12+ files.
