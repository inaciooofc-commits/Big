#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")"
export PORT="${PORT:-8088}"
export HOST="${HOST:-0.0.0.0}"
export DATA_DIR="${DATA_DIR:-$(pwd)/data}"
export LOG_DIR="${LOG_DIR:-$(pwd)/logs}"
mkdir -p "$DATA_DIR" "$LOG_DIR"
if command -v pm2 >/dev/null 2>&1; then
  pm2 start ecosystem.config.cjs --update-env >/dev/null
  pm2 save >/dev/null 2>&1 || true
  pm2 status big-server
else
  if [ -f "$LOG_DIR/big-server.pid" ] && kill -0 "$(cat "$LOG_DIR/big-server.pid")" 2>/dev/null; then
    echo "Big Server já está rodando: PID $(cat "$LOG_DIR/big-server.pid")"
  else
    nohup node server.js >> "$LOG_DIR/server.log" 2>&1 &
    echo $! > "$LOG_DIR/big-server.pid"
    echo "Big Server iniciado em background: PID $(cat "$LOG_DIR/big-server.pid")"
  fi
fi
printf '\nApp principal: http://localhost:%s/member-app/\nPainel admin : http://localhost:%s/admin-app/\n' "$PORT" "$PORT"
