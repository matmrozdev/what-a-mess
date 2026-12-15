#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"

TEST_USER_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/co-za-szpont-godot.XXXXXX")"
cleanup() {
	rm -rf "${TEST_USER_ROOT}"
}
trap cleanup EXIT

export HOME="${TEST_USER_ROOT}/home"
export XDG_CONFIG_HOME="${TEST_USER_ROOT}/config"
export XDG_DATA_HOME="${TEST_USER_ROOT}/data"
export XDG_CACHE_HOME="${TEST_USER_ROOT}/cache"
mkdir -p "${HOME}" "${XDG_CONFIG_HOME}" "${XDG_DATA_HOME}" "${XDG_CACHE_HOME}"

exec "${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --script res://tests/test_runner.gd
