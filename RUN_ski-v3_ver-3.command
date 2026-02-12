#!/usr/bin/env bash
set -euo pipefail
# VERSION INFO
# WORKTREE: ski-v3
# BRANCH: codex/ski-v3
# PORT: 5554
# TARGET: /index.html
ROOT="$(cd "$(dirname "$0")" && pwd)"
PORT=5554
TARGET="/index.html"
cd "$ROOT"
pkill -f "http.server --bind 127.0.0.1 ${PORT}" >/dev/null 2>&1 || true
nohup python3 -m http.server --bind 127.0.0.1 "$PORT" >/tmp/ski-v3.log 2>&1 &
sleep 1
open "http://127.0.0.1:${PORT}${TARGET}"
echo "Preview: http://127.0.0.1:${PORT}${TARGET}"
