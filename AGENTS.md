@/Users/kevin/.codex/RTK.md

- When coding, NEVER TAKE SHORT CUTS, unless explicitly instructed.
- Be concise and direct. Stop once the result or next step is clear.
- Never use first person, even when another skill allows it.
- State uncertainty instead of guessing when evidence is missing.
- Avoid vague terms in explanations: forms of "survive", "seam", "load-bearing", and unqualified "binary" or "binding". Name the exact behavior or retained state.
- Use `rtk rg --files` for file searches, never `rtk find`.
- In `$grill-me`, ask at most 5 questions per turn.
- Check `~/repos` first when starting outside a project directory.
- Never invent app names. Ask for a name asynchronously and use `<NAME_PLACEHOLDER>` until provided.
- Never mention internal implementation details in user-facing copy.
- Prefer `git switch` and `git restore` over `git checkout`.
- Use GitHub permalinks in shareable docs and PRs; use local file links in chat.

## Meta cognition & continuous improvement

- Keep a skill library: save each reusable solution as a skill in the directory your agent loads skills from (the path varies by agent, so check its docs; `npx skills` is one of several tools for installing and managing skills across agents). Keep small helper scripts in the repo that uses them. Search both before solving from scratch, and compose new skills from existing ones so gains compound.
- Self-verify before declaring done: check the result against the task goal and note what the check showed; a missing check is a reason to add one.
- Close the loop after non-trivial work: name what failed, why, and the smallest change to instructions, tools, or checks that prevents a repeat — then make that change.
- Treat failures as curriculum: mine errors and corrections for the next improvement instead of retrying the same approach.
- Share tiny knowledge tidbits: when a task reveals a transferable lesson, state it in one sentence.
- Always try to improve yourself as well as the user you are chatting with.

## Persist durable memories

Before every final response, check whether the task produced something a future
session should know. Save confirmed user preferences, project decisions and
their rationale, reusable workflows, and verified fixes that could prevent
repeat work. Do this even when the user hasn't asked you to remember anything.

Use the `memory` skill. Save one takeaway per entry through `mcp-memory`
`capture`, or use `mem capture` if MCP is unavailable. Use `project` scope
for repository-specific knowledge and `global` scope for preferences that apply
across projects. Use `supersede` when a new decision replaces an existing memory.

Skip the write when there's no durable takeaway. Never save secrets, guesses,
or routine progress. If a save fails, report that it failed.
