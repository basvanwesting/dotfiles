---
filed: 2026-10-01
kind: knowledge
project: engage
model: claude-opus-5-5
---

# Validate at the Boundary, Trust Inside

Requiredness and defaults belong at data entry (changeset, form, API, import). Once guaranteed there, runtime assumes presence: no `|| default`, no `nil` branch, no `[]` struct default, no `:if={@x.field}` guard. Fallbacks create an untested second definition, hide broken boundaries, and mislead readers. When making a field mandatory, delete every runtime fallback, enforce struct keys, remove optional types, and fill fixtures/storybooks explicitly.
Tell: a `|| 0`, `|| []`, `if x, do:`, `:if={@item.field}` or `nil ->` clause in runtime/view code for a field the boundary validates; a struct default that exists only so test or storybook literals compile; a "nil = …" sentence in a doc comment for data that can't be nil.

Example failure: TimelineProgram, after the AssetPoolItem changeset made the sing-window edges, artist and letter lists required: the runtime kept `lyrics_start_at || 0`, `Card` kept `[]` defaults and `artist: String.t() | nil`, and six views kept `:if={@card.artist}`. The fix was `@enforce_keys` on `Card`, deleting the fallbacks and guards, and spelling the fields out in the storybook and test cards.
