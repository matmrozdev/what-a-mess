# UI Regression Snapshot Fixture

The deterministic fixture is `tests/runtime/ui_regression_snapshot_smoke.gd`.
It instantiates the arena HUD without a network connection and verifies the stable panel/label contract plus the initial fixture text:

`Connection: connecting | Player: -1|Shared XP: 0|Event: waiting for director`

The smoke is intentionally text/layout-contract evidence, not a substitute for browser screenshots. Browser captures at 1280x720 and 1920x1080 remain release-gate evidence and must be recorded separately when the live scene is available.

Changes to initial copy, required HUD labels, or panel IDs should update the fixture deliberately and include a new release note. The fixture must not invent network, combat, reward, or progression state.
