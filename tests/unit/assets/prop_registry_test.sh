#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
REGISTRY="${PROJECT_ROOT}/assets/environment/PROP_REGISTRY.md"
README="${PROJECT_ROOT}/assets/environment/README.md"

test -s "${REGISTRY}"
test -s "${README}"
for prop in ground_tile tree bush rock fence shrine_portal; do
	test -s "${PROJECT_ROOT}/assets/environment/${prop}.svg"
	grep -q "\`${prop}\`" "${REGISTRY}"
done
grep -q 'procedural fallback' "${REGISTRY}"
grep -q 'server-authoritative' "${REGISTRY}"
echo "prop_registry_test passed"
