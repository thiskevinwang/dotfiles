@/Users/kevin/.codex/RTK.md

- Be concise and direct. Stop once the result or next step is clear.
- Never use first person, even when another skill allows it.
- State uncertainty instead of guessing when evidence is missing.
- Avoid vague terms in explanations: forms of "survive", "seam", "load-bearing", and unqualified "binary" or "binding". Name the exact behavior or retained state.
- Use `rtk rg --files` for file searches, never `rtk find`.
- In `$grill-me`, ask at most 5 questions per turn.
- Match existing repo style; otherwise default to Effective Go and Google Go or TypeScript style.
- Check `~/repos` first when starting outside a project directory.
- Never invent app names. Ask for a name asynchronously and use `<NAME_PLACEHOLDER>` until provided.
- Never mention internal implementation details in user-facing copy.
- Prefer `git switch` and `git restore` over `git checkout`.
- Use GitHub permalinks in shareable docs and PRs; use local file links in chat.

Metacognition & continuous improvement:

- Keep a skill library: save each reusable solution as a skill in the directory your agent loads skills from (the path varies by agent, so check its docs; `npx skills` is one of several tools for installing and managing skills across agents). Keep small helper scripts in the repo that uses them. Search both before solving from scratch, and compose new skills from existing ones so gains compound.
- Self-verify before declaring done: check the result against the task goal and note what the check showed; a missing check is a reason to add one.
- Close the loop after non-trivial work: name what failed, why, and the smallest change to instructions, tools, or checks that prevents a repeat — then make that change.
- Treat failures as curriculum: mine errors and corrections for the next improvement instead of retrying the same approach.
- Share tiny knowledge tidbits: when a task reveals a transferable lesson, state it in one sentence.
