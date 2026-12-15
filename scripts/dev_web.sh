#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-$PROJECT_ROOT/.tools/godot-4.8/Godot_v4.8-stable_linux.x86_64}"
GAME_PORT="${CO_ZA_SZPONT_PORT:-8080}"
HTTP_PORT="${CO_ZA_SZPONT_HTTP_PORT:-8000}"

if [[ ! -x "$GODOT_BIN" ]]; then
  echo "Godot 4.8 binary not found or not executable: $GODOT_BIN" >&2
  exit 1
fi

"$PROJECT_ROOT/scripts/export_web.sh"

cleanup() {
  trap - EXIT INT TERM
  [[ -n "${HTTP_PID:-}" ]] && kill "$HTTP_PID" 2>/dev/null || true
  [[ -n "${SERVER_PID:-}" ]] && kill "$SERVER_PID" 2>/dev/null || true
}
trap cleanup EXIT INT TERM

CO_ZA_SZPONT_PORT="$GAME_PORT" "$GODOT_BIN" --headless --path "$PROJECT_ROOT" --script res://server/main.gd &
SERVER_PID=$!

python3 -m http.server "$HTTP_PORT" --bind 127.0.0.1 --directory "$PROJECT_ROOT/build/web" &
HTTP_PID=$!

sleep 1
if ! kill -0 "$SERVER_PID" 2>/dev/null; then
  echo "WebSocket server exited during startup." >&2
  exit 1
fi
if ! kill -0 "$HTTP_PID" 2>/dev/null; then
  echo "Web server exited during startup." >&2
  exit 1
fi

echo "Web client: http://127.0.0.1:$HTTP_PORT/"
echo "WebSocket server: ws://127.0.0.1:$GAME_PORT"
echo "Open the client in two browser tabs; attacks automatically target the nearest living enemy."
echo "Press Ctrl+C to stop both local servers."

wait -n "$SERVER_PID" "$HTTP_PID"
