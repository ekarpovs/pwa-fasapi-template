# Multi‑Agent Development Loop  

_The core workflow for feature development using AI agents._

This loop ensures consistent, predictable, high‑quality development across backend, frontend, DevOps, and documentation tasks.

---

## 1. Planner Agent Phase

- Reads the feature request  
- Breaks it into tasks  
- Assigns tasks to Backend, Frontend, DevOps, Docs agents  
- Produces a task plan and dependency graph  

Output: `plan.md`

---

## 2. Backend Agent Phase

- Implements backend endpoints  
- Creates schemas, services, routers  
- Updates FastAPI app  
- Writes backend tests  
- Produces backend documentation  

Output:  

- Code files  
- Tests  
- `backend-notes.md`

---

## 3. Frontend Agent Phase

- Implements UI components  
- Creates API calls  
- Handles state and events  
- Writes frontend tests  
- Ensures PWA compatibility  

Output:  

- Code files  
- Tests  
- `frontend-notes.md`

---

## 4. DevOps Agent Phase

- Updates Dockerfiles  
- Updates docker-compose  
- Updates CI/CD workflows  
- Ensures reproducible builds  

Output:  

- Docker configs  
- CI configs  
- `devops-notes.md`

---

## 5. Reviewer Agent Phase

- Reviews backend, frontend, and DevOps work  
- Checks for:
  - correctness  
  - security  
  - performance  
  - architecture consistency  
  - style  
- Suggests fixes or approves  

Output: `review-report.md`

---

## 6. Docs Agent Phase

- Generates:
  - feature documentation  
  - API docs  
  - architecture notes  
  - changelog entries  
- Updates README  

Output:  

- `docs/features/<feature>.md`  
- `docs/api/<feature>-api.md`  
- `docs/architecture/<feature>-architecture.md`  
- `docs/changelog/<feature>.md`

---

## 7. Integration Phase

- All code merged into feature branch  
- Tests run  
- Feature validated  
- Feature merged into `develop`  
