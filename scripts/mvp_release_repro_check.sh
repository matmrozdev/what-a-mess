#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"

usage() {
	cat <<'EOF'
Usage: ./scripts/mvp_release_repro_check.sh

Run the existing MVP release gate from a clean temporary snapshot. The
working tree, build output, and user data remain untouched.
EOF
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
	usage
	exit 0
fi
if [[ $# -ne 0 ]]; then
	usage >&2
	exit 2
fi

if [[ ! -x "${GODOT_BIN}" ]]; then
	echo "Godot executable not found: ${GODOT_BIN}" >&2
	exit 1
fi
# The project snapshot intentionally excludes `.tools`; keep the pinned
# executable outside the snapshot even when callers pass a relative path.
GODOT_BIN="$(cd "$(dirname "${GODOT_BIN}")" && pwd)/$(basename "${GODOT_BIN}")"

TEMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/mvp-release-repro.XXXXXX")"
cleanup() {
	rm -rf "${TEMP_ROOT}"
}
trap cleanup EXIT

SNAPSHOT_ROOT="${TEMP_ROOT}/project"
mkdir -p "${SNAPSHOT_ROOT}"
	tar -C "${PROJECT_ROOT}" \
	--exclude=.git \
	--exclude=.tools \
	--exclude=build \
	-cf - . | tar -xf - -C "${SNAPSHOT_ROOT}"

# ci_validate.sh uses git for repository hygiene checks; initialize only the
# disposable snapshot so the developer's repository and index are untouched.
git -C "${SNAPSHOT_ROOT}" init -q
git -C "${SNAPSHOT_ROOT}" add -A
git -C "${SNAPSHOT_ROOT}" -c user.name="release-repro" -c user.email="release-repro@invalid" commit -qm "reproducibility snapshot"

export HOME="${TEMP_ROOT}/home"
export XDG_CONFIG_HOME="${TEMP_ROOT}/config"
export XDG_CACHE_HOME="${TEMP_ROOT}/cache"
export XDG_DATA_HOME="${TEMP_ROOT}/data"
mkdir -p "${HOME}" "${XDG_CONFIG_HOME}" "${XDG_CACHE_HOME}" "${XDG_DATA_HOME}"

echo "Running MVP release gate from an isolated working-tree snapshot"
GODOT_BIN="${GODOT_BIN}" "${SNAPSHOT_ROOT}/scripts/mvp_release_check.sh"
