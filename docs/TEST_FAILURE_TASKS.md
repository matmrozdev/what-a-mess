# Test failure and diagnostic cleanup queue

The full runner currently exits successfully, but it prints diagnostics that must be cleaned up before calling the MVP test gate quiet and trustworthy. These are separate tasks so agents can fix them without changing gameplay behavior.

## T01-LOOT-TEST-CONSTRUCTOR

Fix the `Nonexistent function 'new' in base 'GDScript'` diagnostic emitted by `tests/integration/loot/inventory_service_integration_test.gd` and `tests/integration/loot/inventory_ttl_cleanup_integration_test.gd`.

Scope: the two loot integration tests, the inventory service script/class declaration, and test registration only if required. Preserve pickup, TTL, ownership, capacity, and idempotency behavior.

Acceptance:

- Both loot integration tests instantiate the service through a valid, explicit script/class boundary.
- The full runner has no constructor error and still reports both tests as passing.
- Add a focused regression assertion for service construction.
- Do not hide the error by weakening the test runner or suppressing stderr.

## T01-EXPECTED-JSON-DIAGNOSTIC

Make intentionally corrupted persistence input fail deterministically without emitting an unstructured `Parse JSON failed` error during a passing test.

Scope: persistence service error handling and persistence integration test only. Keep invalid snapshots rejected and keep valid snapshot round-trips unchanged.

Acceptance:

- Invalid JSON returns the existing safe fallback/error result.
- The test asserts the failure contract without polluting normal test output, or uses a structured diagnostic path.
- Valid persistence and movement restore tests continue to pass.

## T01-GODOT-USER-LOG-DIR

Make the local test command provide a writable Godot user-data/log directory in supported local and CI environments.

Scope: `scripts/test.sh`, CI/release documentation, and tooling tests. Do not modify global user directories or silently ignore unrelated filesystem failures.

Acceptance:

- The runner no longer prints `Failed to open user://logs/godot.log` when invoked through the repository scripts.
- The solution uses an isolated, writable project-local or temporary user-data path and cleans it safely.
- Direct Godot invocation behavior is documented as separate from the wrapper behavior.

## T01-OBJECTDB-LEAK

Ensure standalone Node3D-based presentation tests free their temporary nodes before the test runner exits.

Scope: visual contract and other focused tests that instantiate scene nodes without attaching them to a tree. Do not mask leaks by disabling verbose diagnostics.

Acceptance: the full runner reports zero leaked ObjectDB instances and no `get_path` errors, while presentation assertions remain unchanged.
