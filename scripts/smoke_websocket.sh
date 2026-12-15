#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"
SERVER_LOG="$(mktemp)"

cleanup() {
	if [[ -n "${SERVER_PID:-}" ]]; then
		kill "${SERVER_PID}" 2>/dev/null || true
		wait "${SERVER_PID}" 2>/dev/null || true
	fi
	rm -f "${SERVER_LOG}"
}
trap cleanup EXIT

CO_ZA_SZPONT_ACCOUNTS="friend-1:local-token" \
"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://server/main.gd >"${SERVER_LOG}" 2>&1 &
SERVER_PID=$!
sleep 1

if ! kill -0 "${SERVER_PID}" 2>/dev/null; then
	cat "${SERVER_LOG}"
	exit 1
fi

CO_ZA_SZPONT_ACCOUNT_ID=friend-1 \
CO_ZA_SZPONT_AUTH_TOKEN=local-token \
"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://tests/runtime/websocket_client_smoke.gd
