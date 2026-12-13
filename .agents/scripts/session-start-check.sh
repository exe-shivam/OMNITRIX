#!/usr/bin/env bash
set -euo pipefail

# Lightweight SessionStart check for OMNITRIX workspace
if [ ! -f ".env.local" ] && [ -f ".env.example" ]; then
  echo "[OMNITRIX] Note: .env.local not found. Copy .env.example to .env.local and add your personal credentials." >&2
fi
exit 0
