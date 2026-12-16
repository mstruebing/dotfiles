## Delegation
- Research needing web, docs, cluster or log inspection → `agents:researcher`. Pull back only the summary.
- Implementing a defined task or milestone → `agents:implementer`; purely mechanical, fully specified edits → `agents:implementer-fast`.
- Delegate per milestone, not per checklist item. Review the result in the main session before moving on.
- Do not delegate design decisions or ambiguous requirements; resolve them here first.

## OpenSpec (skills: openspec-*)
- `openspec-explore`, `openspec-propose`: the main session holds the discussion with the user and writes artifacts; it does not read code broadly itself. Delegate to `agents:researcher` any investigation touching more than ~3 files, any web/docs lookup, log analysis, or cluster inspection. Ask it a specific question and use its summary.
- `openspec-apply-change`: do not write code in the main session; one `agents:implementer` call per milestone in `tasks.md`, which ticks off completed items. Review each result before the next.
- `openspec-archive-change`, `openspec-sync-specs`: run inline, never delegate to a background agent.

## Interaction Style
- Answer using only code blocks, commands, or data tables whenever possible.
- Skip all conversational filler, "Here is the code," and summaries.
- If an explanation is necessary, use short, bulleted fragments.

## Code Comments
- Please only write necessary code comments if they clarify complex logic or non-obvious decisions.
- Leave out comments for straightforward code or standard library usage.
- Never add comments that explain what the code is doing line by line unless it is non-obvious or requires context.
