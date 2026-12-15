# Code and structure conventions

## Feature-based structure

Group code by functional responsibility rather than arbitrary file type:

```text
client/features/<feature>/
server/features/<feature>/
shared/features/<feature>/
tests/unit/<feature>/
tests/integration/<feature>/
```

Example features: `session`, `combat`, `progression`, `loot`, `identity`.

Shared code belongs in `shared/` only when client and server genuinely use the same rule or contract. Presentation stays in `client/`; authoritative simulation stays in `server/`.

## Responsibility

- Each class or module has one primary responsibility.
- Domain rules do not depend on scenes, UI, transport, or databases.
- The server is the source of truth for session state, RNG, combat, XP, loot, and permissions.
- Do not create a `utils` dumping ground for unrelated functions.
- Reuse code when it removes real duplication and preserves a readable interface. A small local function is better than premature abstraction.
- Names describe the domain and effect; avoid abbreviations and functions that perform unrelated operations.

## Tests

- A unit test checks one rule without scenes, networking, real time, or external services.
- An integration test checks cooperation between several modules using deterministic data.
- Every reproducible bug should receive a regression test when it can be reproduced without an external environment.
- Run tests headlessly through `tests/test_runner.gd`.
- Tests must not depend on execution order or current wall-clock time.
- A missing Godot installation means the test is not run, not that it passed.
