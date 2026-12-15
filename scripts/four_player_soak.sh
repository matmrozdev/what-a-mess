#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RUN_LIVE_SMOKES="${RUN_LIVE_SMOKES:-0}"

echo "== Four-player bounded soak =="
echo "Budget fixture: 4 players, 120 enemies, 256 replay entries, 64 server updates"
"${PROJECT_ROOT}/scripts/test.sh"

GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"
"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://tests/runtime/four_player_soak_smoke.gd

if [[ "${RUN_LIVE_SMOKES}" == "1" ]]; then
	"${PROJECT_ROOT}/scripts/smoke_two_clients.sh"
	"${PROJECT_ROOT}/scripts/smoke_combat.sh"
else
	echo "Live two-client soak skipped (set RUN_LIVE_SMOKES=1 to opt in)."
fi

echo "Four-player bounded soak passed"
