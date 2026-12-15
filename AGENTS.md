# Agent collaboration rules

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

## Completion protocol

- Add unit and integration tests for new logic and run the full test runner.
- Update `docs/TASK_STATUS.md` for the affected task.
- Add one concise English entry to `releases.md` describing the complete task/PR.
- Create one focused local commit. Push only when the task owner or project lead requests it.
- Before committing, inspect the staged diff and ensure files from other agents are not staged.
- If a concurrent change touches a required documentation file, preserve it and merge the new information carefully instead of replacing the file.

## Communication

Use the task board as the shared hand-off channel. A commit message must identify the task. Release notes and task status must state limitations when runtime or browser verification is unavailable.
