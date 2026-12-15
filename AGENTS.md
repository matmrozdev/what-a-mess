# Agent collaboration rules

## Task registry and documentation hygiene

- `docs/AGENT_TASK_BOARD.md` is the single source of truth for task IDs, status, ownership, scope, and handoff. Never create a second task board, sprint backlog, or duplicate ID list.
- Before creating a task, search the board and the existing task collections (`docs/MVP_CLOSURE_TASKS.md`, `docs/VISUAL_POLISH_TASKS.md`, `docs/ASSET_TASKS.md`, and `docs/EXPANDED_TASK_QUEUE.md`). Extend an existing task or add one row to the board and the relevant collection.
- Before creating a documentation file, search for an existing collection that owns the subject. Prefer extending an existing Markdown collection over adding another backlog file.
- If two tasks overlap, merge them and keep the older/stable ID; record the merged scope in the board rather than leaving aliases in separate documents.
- A task collection may explain scope and acceptance criteria, but its status must never diverge from the board.

This repository is worked on by multiple agents. Before changing code, every agent must read this file and `docs/AGENT_TASK_BOARD.md`.

## Task ownership

1. Select one task from `docs/AGENT_TASK_BOARD.md` whose status is `READY`.
2. Change its status to `CLAIMED`, add the agent name/thread and the claim date, and list the exact files or directories in scope.
3. Do not start a task whose status is already `CLAIMED` or `IN_PROGRESS` unless the listed owner explicitly releases it.
4. Keep the task status current: use `IN_PROGRESS` while implementing, then `DONE` only after tests pass and the commit is created.
5. If a task becomes blocked, record the reason and leave the implementation untouched for another agent to continue.

## File ownership and safety

- Inspect `git status --short` before editing. Existing changes belong to another agent unless clearly claimed by the current task.
- Never use destructive commands such as `git reset --hard`, `git checkout --`, or broad deletion to remove another agent's work.
- Do not overwrite, reformat, or revert files outside the claimed scope.
- Prefer feature-based directories and reuse existing shared rules/services when this keeps the code readable. Avoid speculative abstractions.
- Keep server authority in server/shared code; do not trust client payloads for damage, rewards, progression, inventory, or player state.

## Cross-cutting MVP quality gate

- Treat stable desktop-browser performance as a P0 requirement for every gameplay, UI, and asset task, not as optional polish.
- Preserve responsive input and frame pacing at a 60 FPS target; investigate any sustained drop below 45 FPS in the representative four-player scenario.
- Bound per-frame work, spawned presentation nodes, particles, floating text, tweens, messages, and AI updates. Reuse existing presenters/services where that keeps the hot path clear.
- Any change that adds visual or simulation load must include a focused budget/test note and must not hide performance regressions behind disabled diagnostics.

## Runtime character and enemy presentation rule

- Every player and enemy visual used in the playable arena must provide a readable idle state, directional movement/facing, a walking cycle, and an attack or action animation appropriate to its role.
- Movement rotates the visual toward the actual movement direction; standing still preserves the last facing and must not auto-track a target unless the design explicitly requires it.
- Placeholder geometry may remain as a safe fallback, but approved runtime assets must be detailed enough to read as intentional game art at the gameplay camera distance and must not silently replace working animation/state behavior.

## Completion protocol

- Add unit and integration tests for new logic and run the full test runner.
- Update `docs/TASK_STATUS.md` for the affected task.
- Add one concise English entry to `releases.md` describing the complete task/PR.
- Create one focused local commit. Push only when the task owner or project lead requests it.
- Before committing, inspect the staged diff and ensure files from other agents are not staged.
- If a concurrent change touches a required documentation file, preserve it and merge the new information carefully instead of replacing the file.

## Communication

Use the task board as the shared hand-off channel. A commit message must identify the task. Release notes and task status must state limitations when runtime or browser verification is unavailable.
