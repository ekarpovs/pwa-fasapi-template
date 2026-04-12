# PWA + FastAPI + Docker Starter Template

This project is structured for a solo developer working with a multi‑agent AI team inside VSCode using Copilot Agents.

## Tech Stack
- Frontend: Vanilla JS PWA
- Backend: FastAPI
- Deployment: Docker
- AI Agents: Planner, Frontend Dev, Backend Dev, Reviewer, DevOps, Docs

## How to Run

### Backend
cd backend
uvicorn app.main:app --reload

### Frontend
Use Live Server or any static server.

### Docker
docker compose -f docker/docker-compose.yml up --build

## AI Workflow
See `ai/workflows/` for:
- Feature request template
- Task handoff protocol
- Multi-agent development loop
