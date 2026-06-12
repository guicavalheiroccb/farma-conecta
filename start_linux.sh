#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
python -m pip install --quiet --disable-pip-version-check -r requirements.txt
[ -f .env ] || cp .env.example .env

PORT="${PORT:-8000}"
python -m uvicorn app.main:app --host 127.0.0.1 --port "$PORT"
