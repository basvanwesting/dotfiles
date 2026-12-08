---
filed: 2026-10-12
kind: knowledge
learned: 2026-10-12
project: engage
model: claude-opus-5-5
---

# Don't Compensate for Human Races

Simultaneous edits by two people are possible in every form. Guarding one instance (row lock, version column, merge logic) buys nothing noticeable and marks unguarded siblings as bugs, breeding endless machinery. Use plain read-change-write for human-speed edits; guard only process races (late background writes, concurrent unique-key inserts, stale timers).
Tell: a lock, transaction or version check whose stated reason is "two tabs", "two operators" or "two admins"; a review finding that says "lost update" where both writers are people clicking.

Example failure: engage, moving presenter-screen edits from a GenServer onto a `pin_leases` row. A fresh-eyes review flagged that two group pages on one PIN could drop each other's added screen, and I added `SELECT … FOR UPDATE` in a transaction around three edit functions. The owner: "Human race conditionals always exist, we are not compensating for that." The right response was to rebut the finding in the commit body and keep the read-change-write.
