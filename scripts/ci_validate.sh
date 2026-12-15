#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"

usage() {
	cat <<'EOF'
Usage: ./scripts/ci_validate.sh [--static|--godot]

--static  Run checks that do not need the Godot executable.
--godot   Run static checks, the Godot test runner, and the Web export.
EOF
}

check_static() {
	cd "${PROJECT_ROOT}"
	test -f project.godot
	test -f README.md
	test -f docs/AGENTS.md 2>/dev/null || test -f AGENTS.md
	test -f docs/TASK_STATUS.md
	test -f docs/AGENT_TASK_BOARD.md
	git diff --check
	tracked_bad_files="$(git ls-files | grep -E '(^|/)(\.env($|\.)|.*\.(pem|key|uid)$)' || true)"
	if [[ -n "${tracked_bad_files}" ]]; then
		echo "Generated or secret files are tracked in the repository" >&2
		echo "${tracked_bad_files}" >&2
		return 1
	fi
	for script in scripts/*.sh; do
		bash -n "${script}"
	done
	bash tests/unit/tooling/local_dev_diagnostics_test.sh
	bash tests/unit/tooling/test_script_user_dir_test.sh
}

check_godot() {
	if [[ ! -x "${GODOT_BIN}" ]]; then
		echo "Godot executable not found: ${GODOT_BIN}" >&2
		return 1
	fi
	GODOT_BIN="${GODOT_BIN}" "${PROJECT_ROOT}/scripts/test.sh"
	GODOT_BIN="${GODOT_BIN}" "${PROJECT_ROOT}/scripts/export_web.sh"
}

mode="--godot"
if [[ $# -gt 1 ]]; then
	usage >&2
	exit 2
elif [[ $# -eq 1 ]]; then
	mode="$1"
fi

case "${mode}" in
	--static)
		check_static
		;;
	--godot)
		check_static
		check_godot
		;;
	-h|--help)
		usage
		;;
	*)
		usage >&2
		exit 2
		;;
esac
