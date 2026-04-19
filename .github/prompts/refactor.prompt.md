---
mode: agent
description: Refactor code following project conventions
---

# Refactor

Review and refactor the selected code. Ensure it follows project conventions:

- **Routers** contain zero business logic — delegate to services
- **Services** are pure functions with business logic
- **Schemas** are Pydantic BaseModel classes for request/response contracts
- **Frontend** uses `api.js` wrappers (`apiGet`/`apiPost`), never raw `fetch()`
- No npm dependencies in frontend — vanilla JS only
- ES module imports use explicit `.js` extensions

## Process

1. Identify violations of the layered architecture
2. Extract business logic from routers into services
3. Ensure proper typing with Pydantic schemas and `response_model`
4. Run `cd backend && make format && make lint` after changes
5. Verify tests still pass: `cd backend && pytest -q`
