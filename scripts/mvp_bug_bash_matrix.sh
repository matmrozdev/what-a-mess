#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RUN_LIVE_SMOKES="${RUN_LIVE_SMOKES:-0}"

echo "== MVP bug-bash matrix =="
echo "Project: ${PROJECT_ROOT}"
echo ""

echo "[1/2] Deterministic unit/integration suite"
"${PROJECT_ROOT}/scripts/test.sh"

if [[ "${RUN_LIVE_SMOKES}" != "1" ]]; then
	echo "[2/2] Live smoke scripts skipped (set RUN_LIVE_SMOKES=1 to run server/browser-dependent checks)."
	exit 0
fi

echo "[2/2] Live smoke scripts"
for smoke in \
	"${PROJECT_ROOT}/scripts/smoke_client_scene.sh" \
	"${PROJECT_ROOT}/scripts/smoke_two_clients.sh" \
	"${PROJECT_ROOT}/scripts/smoke_combat.sh" \
	"${PROJECT_ROOT}/scripts/smoke_movement.sh"; do
	if [[ ! -x "${smoke}" ]]; then
		echo "Missing executable smoke: ${smoke}" >&2
		exit 1
	fi
	echo "Running $(basename "${smoke}")"
	"${smoke}"
done

echo "MVP bug-bash matrix passed"
