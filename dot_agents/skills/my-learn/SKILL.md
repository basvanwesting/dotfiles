---
name: my-learn
description: File a lesson from this session as a user-level rule in the chezmoi dotfiles (.agent-rules/, rendered into ~/.agents/AGENTS.md for every harness) (pull, write, apply, commit, push), or move a rule through probation, restore or retirement. Use after a review remark that generalises beyond the instance.
disable-model-invocation: true
---

# Learn

The rendered `~/.agents/AGENTS.md` has a hard ceiling of 22,000 bytes (`global_agent_instructions_max_bytes` in `.chezmoidata.toml`). Before committing a rule that will be loaded, render the candidate instruction file with `chezmoi execute-template --file ~/.local/share/chezmoi/dot_agents/AGENTS.md.tmpl | wc -c` and require the count to be at most that value. This applies when adding a rule and when restoring one from probation. If it exceeds the ceiling, stop before committing and report the count; do not raise the ceiling to fit the rule.

Turn a review remark into one rule file. Rules are considerations the agent weighs in every project, not gates; they record a mistake an agent made and how to recognise it. A rule is a hypothesis with a date: the fresh-eyes review in the commit loop judges freely, and every loaded rule narrows that. So a rule is the last resort, and it leaves through probation (unloaded, restored if the failure recurs) before it is retired.

## 1. Draft

Source: the remark and the instance in this conversation, or the argument given. Check the rules first (`ls .agent-rules/ .agent-rules-probation/`, grep key terms):
- A probation rule matches the remark's failure: restore it (section 3), don't draft a new one.
- A loaded rule already covers it: propose sharpening that file instead of adding a sibling.

Then ask whether a check in the project can carry it. If so, propose that instead of a rule, and stop: a rule is only hoped for, a check is enforced, costs no context and holds for humans too. In order of preference: a generator or schema, so the wrong shape can't be made; then a lint rule, test or verifier script whose failure message names the fix. Only when the check can tell the mistake from an intentional idiom, and the failure belongs to that project or its stack. It is a project artefact, built in that repo's commit loop, not a harness hook.

Otherwise write the rule in this shape, nothing more:

```markdown
---
filed: <today, ISO date>
kind: <knowledge | patch: would a senior colleague, new to the codebase, need to be told? yes = knowledge>
learned: <ISO date of the incident, if different from today>
project: <repo name the incident happened in>
model: <model id of the session that made the mistake, if known>
---

# <Imperative title, e.g. "Name Siblings at the Same Level">

<Principle: one paragraph. What to do and why the wrong version is wrong.>
Tell: <how the mistake shows up in a diff, a name, a message; the thing a future agent can check for in its own work>.

Example failure: <the instance, concrete: names, numbers, what was asked, what the right fix was>.
```

- Only `paths` is read from the frontmatter by Claude Code; the other fields are for review tooling and are stripped before loading.
- `kind:` per `knowledge-lives-in-the-codebase`: a patch needs `model:`, and goes to probation at the next model release.
- State the reason, not only the instruction: a reason carries to cases the incident didn't show.
- Principle, tell, one example. No compliance instructions, no lists of situations: a long rule matches more than the failure it came from and starts hampering.
- Filename: kebab-case slug of the title, `.agent-rules/<slug>.md`.

Show the full file. Wait for approval.

## 2. Write through chezmoi

Source is `~/.local/share/chezmoi`. A rule has no target file of its own: `dot_agents/AGENTS.md.tmpl` renders every file of `.agent-rules/` into the Rules section of `~/.agents/AGENTS.md`, which each harness's global instruction file links to, so a rule loads in every harness and a moved or deleted one unloads on every machine at its next apply. The target is never edited directly. (The dot keeps chezmoi from writing the directories themselves into the home directory.)

1. `git -C ~/.local/share/chezmoi pull --rebase`. On conflict: stop, report, do not resolve (other agents on other machines push here too).
2. Write the file under `.agent-rules/`.
3. Before committing, render the candidate instruction file as described above and confirm its byte count is within the ceiling. Then `chezmoi apply ~/.agents/AGENTS.md`, `chezmoi diff ~/.agents/AGENTS.md` must be empty and the rule's title must be in the target (`rg -F '### <title>' ~/.agents/AGENTS.md`).
4. Commit only that file: summary `Add rule: <lowercased title>` (~60 chars), blank line, 3–6 line body with the lesson and the incident in one sentence each, then the trailer `Reviewed-by: owner (draft approved)`: the user's approval of the text is its review, and `dotpush` refuses a commit without a `Reviewed-by` trailer.
5. `printf 'y\n' | dotpush`. It shows the outgoing commits, checks the trailer and the tailnet identifiers, then pushes; on a refusal, stop and report its output. Besides the `board` tool's board-data sync, this is the one place an agent pushes, and it goes over SSH with the user's key, so the 1Password prompt is the user's approval of the push: the text was approved in step 1, and an unpushed rule is what turns the next machine's pull into a rebase. Other machines pick the rule up when the user runs `dotpull`, which shows the incoming commits and applies them only after the user approves. Never run `chezmoi update` there: the target `~/.agents/AGENTS.md` only changes on apply, and that apply is the user's review. On the server (ser8) there is no SSH key: the push only works in a session with a forwarded agent. When it fails there, leave the commit, do not look for another way to push, and report that the user has to push it.

Report the commit hash and the rule's title as it stands in `~/.agents/AGENTS.md`.

## 3. Probation, restore, retire

`/my-memory-review` lists candidates; act only when asked. At every model release, every `kind: patch` rule goes to probation regardless of age (one commit per rule); recurrence is noticed by the fresh-eyes review or the user and restores it. Each step: same pull, the move below, `chezmoi apply ~/.agents/AGENTS.md`, `chezmoi diff ~/.agents/AGENTS.md` empty, check the rule's title is in the target or gone from it as the step says, commit only that rule with the trailer `Reviewed-by: owner (requested)`, `printf 'y\n' | dotpush`.

- **Probation**: `git mv .agent-rules/<slug>.md .agent-rules-probation/`, add `probation: <today>` to the frontmatter. It leaves the rendered Rules section, so no harness loads it. Commit `Probation rule: <title>`, body: why the review should catch it unaided.
- **Restore**: when a review remark matches a probation rule's tell. Move it back to `.agent-rules/`, replace `probation:` with `restored: <today>`, and check the rendered byte count before committing. Commit `Restore rule: <title>`, body: the recurrence (project, what slipped). No new probation for it before the next model release.
- **Retire**: a probation rule two months or more on probation with no matching remark: `git rm`. Commit `Retire rule: <title>`, body: no recurrence since <probation date>, or superseded by <rule>. A loaded rule is never retired directly; it goes through probation first.
