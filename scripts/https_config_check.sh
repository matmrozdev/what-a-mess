#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE="development"

usage() {
	cat <<'EOF'
Usage: ./scripts/https_config_check.sh [--production]

Without arguments, verify deployment documentation and local configuration shape.
--production additionally requires HTTPS/WSS origins, account credentials, and
a persistence path in the environment. The command never writes or deletes data.
EOF
}

if [[ $# -gt 1 ]]; then
	usage >&2
	exit 2
elif [[ $# -eq 1 ]]; then
	case "$1" in
		--production) MODE="production" ;;
		-h|--help) usage; exit 0 ;;
		*) usage >&2; exit 2 ;;
	esac
fi

test -s "${PROJECT_ROOT}/docs/HTTPS_DEPLOYMENT.md"
test -s "${PROJECT_ROOT}/server/README.md"

require_prefix() {
	local name="$1"
	local prefix="$2"
	local value="${!name:-}"
	if [[ -z "${value}" || "${value}" != "${prefix}"* ]]; then
		echo "${name} must start with ${prefix}" >&2
		return 1
	fi
}

if [[ "${MODE}" == "production" ]]; then
	require_prefix CO_ZA_SZPONT_PUBLIC_ORIGIN "https://"
	require_prefix CO_ZA_SZPONT_WS_ORIGIN "wss://"
	if [[ -z "${CO_ZA_SZPONT_ACCOUNTS:-}" && -z "${CO_ZA_SZPONT_ACCOUNT_FILE:-}" ]]; then
		echo "CO_ZA_SZPONT_ACCOUNTS or CO_ZA_SZPONT_ACCOUNT_FILE is required" >&2
		exit 1
	fi
	if [[ -z "${CO_ZA_SZPONT_PERSISTENCE_PATH:-}" ]]; then
		echo "CO_ZA_SZPONT_PERSISTENCE_PATH is required" >&2
		exit 1
	fi
fi

echo "HTTPS/WSS ${MODE} configuration shape is valid"
