#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"

if [[ ! -x "${GODOT_BIN}" ]]; then
	echo "Godot executable not found: ${GODOT_BIN}" >&2
	exit 1
fi

DIAGNOSTIC_LOG="$(mktemp "${TMPDIR:-/tmp}/what-a-mess-static.XXXXXX")"
cleanup() {
	rm -f "${DIAGNOSTIC_LOG}"
}
trap cleanup EXIT

set +e
"${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --editor --quit 2> >(tee "${DIAGNOSTIC_LOG}" >&2)
status=$?
set -e
if [[ ${status} -ne 0 ]]; then
	echo "Godot static diagnostics exited with status ${status}" >&2
	exit "${status}"
fi

if grep -Eq 'SCRIPT ERROR|Parse Error|Failed to load script|Cannot load script' "${DIAGNOSTIC_LOG}"; then
	echo "Godot static diagnostics reported an error" >&2
	exit 1
fi

echo "Godot static diagnostics passed"
