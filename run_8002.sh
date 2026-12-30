#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

if [[ -f "virtualenv/bin/activate" ]]; then
    # shellcheck disable=SC1091
    source "virtualenv/bin/activate"
elif [[ -f ".venv/bin/activate" ]]; then
    # shellcheck disable=SC1091
    source ".venv/bin/activate"
fi

exec python3 manage.py runserver 0.0.0.0:8002
