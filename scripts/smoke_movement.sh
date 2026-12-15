#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"
SERVER_LOG="$(mktemp)"
OBSERVER_LOG="$(mktemp)"
MOVER_LOG="$(mktemp)"

cleanup() {
	for process_id in "${MOVER_PID:-}" "${OBSERVER_PID:-}" "${SERVER_PID:-}"; do
		if [[ -n "${process_id}" ]]; then
			kill "${process_id}" 2>/dev/null || true
			wait "${process_id}" 2>/dev/null || true
		fi
	done
	rm -f "${SERVER_LOG}" "${OBSERVER_LOG}" "${MOVER_LOG}"
}
trap cleanup EXIT

"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://server/main.gd >"${SERVER_LOG}" 2>&1 &
SERVER_PID=$!
sleep 1

CO_ZA_SZPONT_EXPECT_PLAYER_ID=2 \
CO_ZA_SZPONT_SEND_MOVEMENT=0 \
CO_ZA_SZPONT_CLIENT_NAME=observer \
"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://tests/runtime/websocket_movement_client.gd >"${OBSERVER_LOG}" 2>&1 &
OBSERVER_PID=$!
sleep 0.5

CO_ZA_SZPONT_EXPECT_PLAYER_ID=2 \
CO_ZA_SZPONT_SEND_MOVEMENT=1 \
CO_ZA_SZPONT_MOVEMENT_X=1000 \
CO_ZA_SZPONT_EXPECT_MAX_X=0.5 \
CO_ZA_SZPONT_CLIENT_NAME=mover \
"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://tests/runtime/websocket_movement_client.gd >"${MOVER_LOG}" 2>&1 &
MOVER_PID=$!

set +e
wait "${MOVER_PID}"
mover_status=$?
wait "${OBSERVER_PID}"
observer_status=$?
set -e

cat "${MOVER_LOG}" "${OBSERVER_LOG}"
if [[ "${mover_status}" -ne 0 || "${observer_status}" -ne 0 ]]; then
	cat "${SERVER_LOG}"
	exit 1
fi

echo "WebSocket movement synchronization accepted"
