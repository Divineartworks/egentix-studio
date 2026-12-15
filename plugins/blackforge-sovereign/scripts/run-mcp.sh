#!/bin/sh
set -eu

ROOT="${BLACKFORGE_EVOLUTION_ROOT:-$HOME/.thundrillium/fleet-bridge/blackforge_evolution}"
if [ ! -f "$ROOT/mcp_server.py" ]; then
  echo "blackforge-sovereign: local BlackForge Evolution runtime not found at $ROOT (set BLACKFORGE_EVOLUTION_ROOT)." >&2
  exit 5
fi

PYTHON_BIN="${BLACKFORGE_PYTHON:-}"
if [ -z "$PYTHON_BIN" ]; then
  if [ -x "$ROOT/.venv/bin/python" ]; then
    PYTHON_BIN="$ROOT/.venv/bin/python"
  elif command -v python3 >/dev/null 2>&1; then
    PYTHON_BIN="$(command -v python3)"
  else
    echo "blackforge-sovereign: python3 not found on PATH." >&2
    exit 5
  fi
fi

PARENT_DIR="$(dirname "$ROOT")"
export PYTHONPATH="${PARENT_DIR}${PYTHONPATH:+:$PYTHONPATH}"
exec "$PYTHON_BIN" -m blackforge_evolution.mcp_server
