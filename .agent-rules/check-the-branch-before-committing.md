---
filed: 2026-11-20
kind: patch
learned: 2026-10-17
project: engage
---

# Check the Branch Before Committing

HEAD is the user's working state. During an incident it may point at production or a hotfix. Check the branch as part of the commit loop. Asking where a detached or misdirected commit belongs costs less than moving the user off the checkout they chose. Never switch, cherry-pick or reset their checkout to repair a stray commit unasked.
Tell: a commit with no `git status` or `git branch --show-current` before it in the session; "HEAD detached at" in a status the agent read past; a `git switch`, `checkout` or `cherry-pick` the user did not ask for.

Example failure: engage, 2026-10-17, mid-incident. The user sat on a detached HEAD at prod's commit; the agent committed a plan doc there unnoticed, then "restored" it by cherry-picking onto `main`, which moved the user off that checkout. Right: ask where the commit belongs first, and suggest a named branch (`git switch -c hotfix/prod <prod commit>`) over a detached HEAD.
