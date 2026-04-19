---
mode: agent
description: Scaffold a full-stack feature (backend + frontend + decision log)
---

# New Feature: {{name}}

## Backend

1. Create `backend/app/routers/{{name}}.py` — `APIRouter(prefix="/{{name}}", tags=["{{name}}"])`
2. Create `backend/app/schemas/{{name}}.py` — Pydantic request/response models
3. Create `backend/app/services/{{name}}.py` — business logic (pure functions)
4. Register router in `backend/app/main.py`
5. Add tests in `backend/tests/test_{{name}}.py` using `httpx.AsyncClient`

Follow the canonical pattern in `routers/hello.py` + `schemas/hello.py` + `services/hello.py`.

## Frontend

1. Add API calls in `frontend/js/api.js` using `apiGet`/`apiPost`

2. Add UI logic in `frontend/js/app.js`

## Documentation

1. Log the decision in `ai/notes/decisions.md` using the template in that file
