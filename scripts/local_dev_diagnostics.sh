#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"
GAME_PORT="${CO_ZA_SZPONT_PORT:-8080}"
HTTP_PORT="${CO_ZA_SZPONT_HTTP_PORT:-8000}"
failures=0

usage() {
	cat <<'EOF'
Usage: ./scripts/local_dev_diagnostics.sh

Check local Godot, project, export, test, and port prerequisites without
installing, starting, deleting, or modifying developer state.

Environment:
  GODOT_BIN              Godot 4.8 executable path
  CO_ZA_SZPONT_PORT      WebSocket port to inspect (default: 8080)
  CO_ZA_SZPONT_HTTP_PORT HTTP port to inspect (default: 8000)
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

pass() { printf 'PASS %-12s %s\n' "$1" "$2"; }
warn() { printf 'WARN %-12s %s\n' "$1" "$2"; }
fail() {
	printf 'FAIL %-12s %s\n' "$1" "$2"
	failures=$((failures + 1))
}

check_file() {
	local label="$1"
	local path="$2"
	if [[ -f "$path" ]]; then
		pass "$label" "$path"
	else
		fail "$label" "missing: $path"
	fi
}

check_executable() {
	local label="$1"
	local path="$2"
	if [[ -x "$path" ]]; then
		pass "$label" "$path"
	else
		fail "$label" "not executable: $path"
	fi
}

check_file project "${PROJECT_ROOT}/project.godot"
check_file export_presets "${PROJECT_ROOT}/export_presets.cfg"
check_file test_script "${PROJECT_ROOT}/scripts/test.sh"
check_file export_script "${PROJECT_ROOT}/scripts/export_web.sh"
check_executable godot "${GODOT_BIN}"

if [[ -x "${GODOT_BIN}" ]]; then
	version="$("${GODOT_BIN}" --version 2>/dev/null || true)"
	if [[ "$version" == 4.8* ]]; then
		pass godot_version "$version"
	else
		fail godot_version "expected Godot 4.8, found: ${version:-unavailable}"
	fi
fi

templates_root="${GODOT_TEMPLATES_DIR:-${XDG_DATA_HOME:-${HOME}/.local/share}/godot/export_templates}"
if [[ -d "$templates_root" ]] && find "$templates_root" -type f \( -name '*web*template*' -o -name 'web*.zip' \) -print -quit 2>/dev/null | grep -q .; then
	pass export_templates "$templates_root"
else
	warn export_templates "not independently discoverable at ${templates_root}; release gate will verify export capability"
fi

check_port() {
	local label="$1"
	local port="$2"
	if ! [[ "$port" =~ ^[0-9]+$ ]] || ((port < 1 || port > 65535)); then
		fail "$label" "invalid port: $port"
		return
	fi
if python3 - "$port" <<'PY'
import socket
import sys

try:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
        sock.settimeout(0.2)
        raise SystemExit(0 if sock.connect_ex(("127.0.0.1", int(sys.argv[1]))) == 0 else 1)
except PermissionError:
    raise SystemExit(2)
PY
	then
		warn "$label" "127.0.0.1:${port} is already listening"
	else
		probe_status=$?
		if ((probe_status == 1)); then
			pass "$label" "127.0.0.1:${port} is available"
		else
			warn "$label" "could not inspect 127.0.0.1:${port} in this environment"
		fi
	fi
}

check_port websocket_port "$GAME_PORT"
check_port http_port "$HTTP_PORT"

if ((failures > 0)); then
	echo "Local diagnostics found ${failures} blocking issue(s)." >&2
	exit 1
fi
echo "Local diagnostics passed; warnings are non-blocking."
