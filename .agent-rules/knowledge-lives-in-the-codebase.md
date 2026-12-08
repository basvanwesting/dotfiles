---
filed: 2026-10-15
kind: knowledge
project: dqs
model: claude-opus-5-5
---

# Knowledge Lives in the Codebase; Rules Are an Inbox

Global rules hold cross-repo lessons. Keep project knowledge at the narrowest scope covering every affected site: class doc, domain AGENTS.md or root AGENTS.md. Use a separate decisions doc only when the root exceeds about 300 lines including imports. Put a decision for unwritten code at its extension point. Name anything not auto-loaded by class in a one-line pointer from an auto-loaded file.

Local rules (`.claude/rules`) are an inbox. Generalize each into the codebase or delete it. Check the root's size before moving a block there. Generator-written AGENTS.md blocks are an inbox too: move project decisions into the codebase, date framework patches by model so they expire with it. Commit CLAUDE.md as a symlink to its sibling AGENTS.md so Claude Code reads the same file as the other harnesses.

Record the trade-off, external fact and premise that would reopen a decision. Delete facts the code states and verify facts before moving them. Nested AGENTS.md files hold decisions only. Write the reason for the choice so a future reader can decide a case the author never saw. Knowledge is a trade-off capable experts could decide differently or an external fact a new senior colleague needs. A patch covers what that colleague would already do and names the model that missed it. See `/my-learn` for their lifecycle.
Tell: a doc restating what the code shows (names, counts, enums, state machines); a nested AGENTS.md holding facts; a fact moved out of AGENTS.md with no pointer left behind; an imperative without its reason; a capability patch without a model; a local rule that survived a sweep.

Example failure: CU, 2026-10: the nested instruction files were the most stale. One counted 28 crates where 22 exist and listed one that does not; others named a class and a file that do not exist.
