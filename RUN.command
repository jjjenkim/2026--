#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
PORT=5543
cd "$ROOT"
pkill -f "http.server --bind 127.0.0.1 ${PORT}" >/dev/null 2>&1 || true
nohup python3 -m http.server --bind 127.0.0.1 "$PORT" >/tmp/ski_v3_preview.log 2>&1 &
sleep 1
open "http://127.0.0.1:${PORT}/index.html"
echo "Preview: http://127.0.0.1:${PORT}/index.html"
