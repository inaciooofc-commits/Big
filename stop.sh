#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")"
if command -v pm2 >/dev/null 2>&1 && pm2 describe big-server >/dev/null 2>&1; then
  pm2 stop big-server >/dev/null 2>&1 || true
  pm2 delete big-server >/dev/null 2>&1 || true
fi
if [ -f logs/big-server.pid ]; then
  PID="$(cat logs/big-server.pid)"
  kill "$PID" >/dev/null 2>&1 || true
  rm -f logs/big-server.pid
fi
pkill -f "$(pwd)/server.js" >/dev/null 2>&1 || true
echo "Big Server parado."
