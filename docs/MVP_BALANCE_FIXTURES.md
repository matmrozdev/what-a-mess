# MVP combat and reward balance fixtures

This document defines deterministic planning fixtures for a two-hour (`7,200` second) MVP run. It is a testable baseline, not a promise that every player will experience the same kill count.

## Shared assumptions

- A run is `120` one-minute waves.
- The planning fixture assumes `2` regular enemy kills per player per wave.
- The regular enemy baseline is the existing catalog `normal` variant: `35 HP`.
- The base kill reward is the existing `25 XP` value.
- Team scaling continues to use the authoritative formulas already in `ScalingRules`.
- The fixture is for planning and regression tests; it does not grant rewards or change spawn behavior.

## Deterministic reference values

| Players | Regular enemy HP | XP per kill | Planned kills | Planned XP |
|---:|---:|---:|---:|---:|
| 1 | 35.00 | 25 | 240 | 6,000 |
| 2 | 40.25 | 14 | 480 | 6,720 |
| 3 | 45.50 | 10 | 720 | 7,200 |
| 4 | 50.75 | 8 | 960 | 7,680 |

The four-player projection is intentionally not a target for competitive progression. It records the current XP-per-kill compensation for the larger spawn budget and provides a stable fixture for balance discussions.

## Ownership and limitations

`shared/features/scaling/balance_fixtures.gd` computes these values from existing shared rules. The client cannot submit or override fixture values. Changing combat, enemy, or reward balance requires updating the formulas and this table together with the regression test.
