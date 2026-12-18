# accident-analyzer

Reads a Turkish traffic accident report (Kaza Tespit Tutanağı, PDF or photo) with a multimodal model and returns a structured attorney briefing.

- Check: `bash scripts/check.sh` (backend tests in mock mode, frontend build). It creates `.venv` and `frontend/node_modules` if missing.
- Without an API key, or with `USE_MOCK_OPENAI=true`, the AI service returns `backend/tests/fixtures/mock_analysis.json` instead of calling the model. Keep tests in mock mode so they need no key, network or spend.
- The backend imports its modules as top-level packages (`services`, `models`) so it runs both as `uvicorn main:app` from `backend/` (the container) and as `backend.main` from the repo root (pytest). Keep both working.
- Uploaded documents hold personal data from real accidents. Each session's upload folder is deleted after processing; keep that, and never log document contents or put real reports in fixtures.
- The repo is public: no real names, plate numbers, keys or private hostnames in code, tests or commits.
- Deploys happen on the hosting side from `main`; there is no local deploy step.
