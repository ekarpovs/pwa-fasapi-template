---
mode: agent
description: Generate tests for a backend module using pytest + httpx
---

# Generate Tests: {{name}}

Write tests in `backend/tests/test_{{name}}.py` following the existing test patterns.

## Rules

- Use `pytest` with `@pytest.mark.asyncio` for async tests
- Use `httpx.AsyncClient` with FastAPI's test app for endpoint tests
- Import the app from `app.main`
- Test both success and error cases
- Follow the pattern in `backend/tests/test_hello.py`

## What to test

- All endpoints in `backend/app/routers/{{name}}.py`
- Service functions in `backend/app/services/{{name}}.py`
- Schema validation in `backend/app/schemas/{{name}}.py`
