#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"

if [[ ! -x "${GODOT_BIN}" ]]; then
	echo "Godot executable not found: ${GODOT_BIN}" >&2
	exit 1
fi

cd "${PROJECT_ROOT}"
./scripts/ci_validate.sh --static
GODOT_BIN="${GODOT_BIN}" ./scripts/test.sh

for smoke in \
	res://tests/runtime/client_presentation_smoke.gd \
	res://tests/runtime/client_inventory_smoke.gd \
	res://tests/runtime/equipment_hud_smoke.gd \
	res://tests/runtime/upgrade_hud_smoke.gd \
	res://tests/runtime/director_event_smoke.gd \
	res://tests/runtime/effect_hud_smoke.gd \
	res://tests/runtime/hud_shell_smoke.gd \
	res://tests/runtime/combat_impact_smoke.gd \
	res://tests/runtime/creator_scene_smoke.gd \
	res://tests/runtime/forest_map_smoke.gd \
	res://tests/runtime/balance_fixture_smoke.gd \
	res://tests/runtime/authored_asset_import_smoke.gd; do
	"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script "${smoke}"
done

if [[ "${RUN_LIVE_SMOKE:-0}" == "1" ]]; then
	./scripts/smoke_two_clients.sh
else
	echo "Skipping live two-client smoke; set RUN_LIVE_SMOKE=1 in a socket-capable environment."
fi

echo "MVP release checks passed"
