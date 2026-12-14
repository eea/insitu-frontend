#!/usr/bin/env bash
set -Eeuo pipefail

if [[ "${1:-}" == "yarn"* || "${1:-}" == "node"* ]]; then
  echo "Starting Volto"
  if [ "$(id -u)" = "0" ] && command -v gosu >/dev/null 2>&1; then
    exec gosu node "$@"
  fi
  exec "$@"
fi

exec "$@"
