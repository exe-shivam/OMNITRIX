#!/usr/bin/env bash
set -euo pipefail

# Read hook JSON payload from stdin if provided, and block obviously destructive or secret-exposing patterns.
payload="$(cat || true)"

if echo "$payload" | grep -qiE 'rm[[:space:]]+-rf[[:space:]]+/($|[[:space:]"'\''])|git[[:space:]]+push[[:space:]]+.*--force|DROP[[:space:]]+DATABASE'; then
  echo "[OMNITRIX Safety Guard] Blocked potentially destructive command. Request explicit user approval first." >&2
  exit 2
fi

exit 0
