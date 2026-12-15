#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
DIAGNOSTICS="${PROJECT_ROOT}/scripts/local_dev_diagnostics.sh"

bash -n "${DIAGNOSTICS}"
help_output="$("${DIAGNOSTICS}" --help)"
grep -q "modifying developer state" <<<"${help_output}"
if GODOT_BIN="${PROJECT_ROOT}/does-not-exist" "${DIAGNOSTICS}" >/dev/null 2>&1; then
	echo "diagnostics unexpectedly passed with a missing Godot binary" >&2
	exit 1
fi
echo "local_dev_diagnostics_test passed"
