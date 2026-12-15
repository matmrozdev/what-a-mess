#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
TEST_SCRIPT="${PROJECT_ROOT}/scripts/test.sh"

bash -n "${TEST_SCRIPT}"
grep -q 'mktemp -d' "${TEST_SCRIPT}"
grep -q 'XDG_DATA_HOME' "${TEST_SCRIPT}"
grep -q 'trap cleanup EXIT' "${TEST_SCRIPT}"
echo "test_script_user_dir_test passed"
