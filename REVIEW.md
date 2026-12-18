# Review rules

## Important (blocks merge)

- Uploaded files or extracted text that outlive the request: every path that writes under the temp upload folder must also delete it, including on error.
- Document contents, client names or e-mails written to logs, error messages or responses beyond the briefing itself.
- A test or default path that calls the real model API (needs a key, costs money, breaks CI). Tests must run with `USE_MOCK_OPENAI=true`.
- A change to the analysis model's output fields that is not matched in `backend/models/analysis_result.py`, the mock fixture and `frontend/src/components/AnalysisResults.jsx`.
- Rendering model output as HTML in the frontend without sanitising it.
- CORS widened beyond the configured frontend URL and local development origin.
- Real accident reports, personal data, keys or private hostnames committed (the repo is public).

Every behavior claim needs a file and line, and a short reason it fails for a real upload.

## Nit

Style and naming are a Nit. Report five of those at most.

## Skip

`frontend/package-lock.json`, screenshots in `ss/`, and what `scripts/check.sh` already checks (backend tests, the frontend build).
