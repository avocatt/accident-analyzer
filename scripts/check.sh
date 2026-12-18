#!/usr/bin/env bash
# Local gate: backend tests (mock AI mode, no API key or network) and the frontend build.
# Runs from a fresh clone; installs dependencies only if missing. Exits non-zero if any check fails.
set -u
cd "$(dirname "$0")/.."

# The backend image runs Python 3.11; use the closest interpreter available.
if [ -z "${PYTHON:-}" ]; then
  for c in python3.11 python3.12 python3; do
    if command -v "$c" >/dev/null 2>&1; then PYTHON=$c; break; fi
  done
fi
if [ ! -x .venv/bin/python ]; then
  "$PYTHON" -m venv .venv || exit 1
  .venv/bin/python -m pip install -q -r backend/requirements.txt || exit 1
fi
[ -d frontend/node_modules ] || (cd frontend && npm ci --no-audit --no-fund) || exit 1

failed=()
run() {
  local name="$1"; shift
  echo "==> $name"
  if ! "$@"; then failed+=("$name"); fi
}

export USE_MOCK_OPENAI=true
run "backend compile" .venv/bin/python -m compileall -q backend
run "backend tests"   .venv/bin/python -m pytest -q backend
run "frontend build"  bash -c 'cd frontend && npm run -s build'

echo
if [ ${#failed[@]} -eq 0 ]; then
  echo "check.sh: all checks passed"
  exit 0
fi
echo "check.sh: FAILED: ${failed[*]}"
exit 1
