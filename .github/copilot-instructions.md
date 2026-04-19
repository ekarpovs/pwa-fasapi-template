# Copilot Instructions

## Project Overview

PWA + FastAPI starter template designed for a solo developer working with multiple AI agents (Planner, Backend Dev, Frontend Dev, Reviewer, DevOps). The `ai/` directory contains agent prompts, workflows, and handoff protocols — consult `ai/workflows/development-loop.md` before planning multi-step features.

## Architecture

- **Backend** (`backend/app/`): FastAPI with a strict layered pattern — `routers/` → `services/` → `schemas/`. Routers must contain **zero** business logic; all logic lives in `services/`. Schemas are Pydantic `BaseModel` classes defining request/response contracts.
- **Frontend** (`frontend/`): Vanilla JS PWA using ES modules — no frameworks, no bundler, no npm. All API calls go through `frontend/js/api.js` which wraps `fetch()` against `http://localhost:8000`. UI logic is in `frontend/js/app.js`.
- **Docker** (`docker/`): `docker-compose.yml` references Dockerfiles in `docker/` with build context at project root (`context: ..`). Backend on port 8000, frontend (nginx) on port 8080.

## Backend Patterns

When adding a new feature (e.g., "items"), create all four files following existing examples:

1. `backend/app/routers/items.py` — `APIRouter(prefix="/items", tags=["items"])` with typed `response_model`
2. `backend/app/schemas/items.py` — Pydantic models for request/response
3. `backend/app/services/items.py` — pure functions with business logic
4. Register the router in `backend/app/main.py`: `app.include_router(items.router)`

See `routers/hello.py` + `schemas/hello.py` + `services/hello.py` as the canonical example (GET + POST pattern).

## Frontend Patterns

- Use `api.js` helpers (`apiGet`, `apiPost`) for all backend calls — never use `fetch()` directly in `app.js`
- ES module imports with explicit `.js` extensions: `import { apiGet } from "./api.js"`
- `index.html` loads scripts without a bundler (`<script src="js/app.js">`)
- Keep PWA assets in `frontend/assets/`, styles in `frontend/css/`

## Key Commands

```bash
# Backend dev server (from project root)
cd backend && uvicorn app.main:app --reload

# Run tests
cd backend && pytest -q

# Full environment setup
cd backend && make setup   # creates venv, installs dev deps

# Formatting & linting
cd backend && make format   # black + isort
cd backend && make lint     # flake8
cd backend && make typecheck # mypy

# Docker
docker compose -f docker/docker-compose.yml up --build
```

## Testing

- Tests live in `backend/tests/` using `pytest`. Dev dependencies are in `backend/requirements-dev.txt`.
- Use `httpx.AsyncClient` with FastAPI's `TestClient` for endpoint tests.
- Run with `make test` from `backend/` or the VS Code task "Run Tests".

## Decision Logging

Record significant architectural or technical decisions in `ai/notes/decisions.md` using the template in that file (Decision ID, Context, Options, Consequences).

## AI Prompt Files

Reusable prompt templates live in `.github/prompts/`:

- **`new-feature.prompt.md`** — Scaffolds a full-stack feature (router + schema + service + tests + frontend + decision log). Use with `#new-feature` in Copilot Chat.
- **`review.prompt.md`** — Reviews code against project conventions (layered backend, vanilla JS frontend, no npm). Use with `#review`.
- **`generate-tests.prompt.md`** — Generates pytest + httpx tests for a backend module. Use with `#generate-tests`.
- **`refactor.prompt.md`** — Refactors code to follow project conventions (layered architecture, proper typing). Use with `#refactor`.

## What NOT To Do

- Don't add npm/node dependencies to the frontend — it's intentionally vanilla JS
- Don't put business logic in routers — always delegate to services
- Don't bypass `api.js` for backend calls in frontend code
- Don't modify Docker build contexts — they rely on `context: ..` from `docker/`
