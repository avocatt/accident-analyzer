---
name: verify
description: Prove a change works against the running backend and frontend, not only in tests. Use before calling a change done, or when asked to verify, check or demo a change.
---

# Verify a change

Run from the repo root of a fresh clone. No screen is needed for steps 1-3, and no API key: the backend runs in mock mode.

1. Static gate: `bash scripts/check.sh`. It creates `.venv` and `frontend/node_modules` if missing and must end with `check.sh: all checks passed`.
2. Tests for the change: add or update a test under `backend/tests/` that fails without the change, confirm it fails, then passes.
3. Running backend: `cd backend && USE_MOCK_OPENAI=true ../.venv/bin/uvicorn main:app --port 8000`, then
   - `curl -s localhost:8000/health`
   - `curl -s -F accident_report=@<some.png> localhost:8000/api/analyze` and show the JSON (`status: success`, mock case summary).
   - Something that should fail: post with no file (422), or a `.txt` file (currently a 500 with `Unsupported file format`), and show the status.
   - Confirm the upload folder under `backend/temp_uploads/` is empty afterwards.
4. Frontend: `cd frontend && VITE_BACKEND_URL=http://localhost:8000 npm run dev`, open the printed URL in the browser tool, upload an image and capture the briefing screen.

Use only synthetic images; never real accident reports. Report the commands, outputs and screenshots, and say which step could not run and why.
