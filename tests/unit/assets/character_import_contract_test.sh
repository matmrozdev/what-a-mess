#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
CONTRACT="${PROJECT_ROOT}/assets/characters/IMPORT_CONTRACT.md"
README="${PROJECT_ROOT}/assets/characters/README.md"

test -s "${CONTRACT}"
test -s "${README}"
for species in fox boar deer badger; do
	test -s "${PROJECT_ROOT}/assets/characters/${species}.svg"
	grep -q "\`${species}\`" "${CONTRACT}"
done
for state in idle walk attack hurt downed dead; do
	grep -q "\`${state}\`" "${CONTRACT}"
done
grep -q 'procedural fallback' "${CONTRACT}"
echo "character_import_contract_test passed"
