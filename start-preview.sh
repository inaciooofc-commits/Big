#!/usr/bin/env bash
set -e
PORT="${PORT:-8088}"
ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT_DIR"
echo "Big Interface Preview"
echo "App principal: http://localhost:$PORT/member-app/"
echo "App admin:     http://localhost:$PORT/admin-app/"
echo "Pressione CTRL+C para parar."
python3 -m http.server "$PORT"
