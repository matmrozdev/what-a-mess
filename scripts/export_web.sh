#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-${PROJECT_ROOT}/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"

mkdir -p "${PROJECT_ROOT}/build/web"
exec "${GODOT_BIN}" --headless --path "${PROJECT_ROOT}" --export-release Web build/web/index.html
