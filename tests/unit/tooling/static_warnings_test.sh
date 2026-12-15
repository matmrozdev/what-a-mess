#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
SCRIPT="${PROJECT_ROOT}/scripts/check_static_warnings.sh"

test -x "${SCRIPT}"
bash -n "${SCRIPT}"

if grep -q '2>/dev/null' "${SCRIPT}"; then
	echo "static diagnostics must not hide stderr" >&2
	exit 1
fi
if ! grep -q 'tee.*DIAGNOSTIC_LOG' "${SCRIPT}"; then
	echo "static diagnostics must preserve stderr while inspecting it" >&2
	exit 1
fi
if ! grep -Eq 'SCRIPT ERROR|Parse Error|Failed to load script|Cannot load script' "${SCRIPT}"; then
	echo "static diagnostics must fail on Godot errors" >&2
	exit 1
fi

echo "static_warnings_test passed"
