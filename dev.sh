#!/usr/bin/env bash
# Starts the FastAPI backend (8000) and the Next.js frontend (3000). Ctrl+C stops both.
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
if [ ! -d "$root/backend/.venv" ]; then
  python3 -m venv "$root/backend/.venv"
  "$root/backend/.venv/bin/pip" install -r "$root/backend/requirements.txt"
fi
[ -f "$root/backend/.env" ] || cp "$root/backend/.env.example" "$root/backend/.env"
[ -f "$root/.env.local" ] || cp "$root/.env.local.example" "$root/.env.local"
[ -d "$root/node_modules" ] || (cd "$root" && pnpm install)
(cd "$root/backend" && ../backend/.venv/bin/python -m uvicorn app.main:app --reload --port 8000) &
trap 'kill 0' EXIT
cd "$root" && pnpm dev
