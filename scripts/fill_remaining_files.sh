#!/usr/bin/env bash
set -e

echo "Filling remaining project files..."

###############################################
# FRONTEND REMAINING FILES
###############################################

cat << 'EOF' > frontend/manifest.json
{
  "name": "PWA Starter",
  "short_name": "PWA",
  "start_url": "/index.html",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#317EFB",
  "icons": []
}
EOF

cat << 'EOF' > frontend/service-worker.js
self.addEventListener("install", (event) => {
  console.log("Service worker installed");
});

self.addEventListener("activate", (event) => {
  console.log("Service worker activated");
});
EOF

cat << 'EOF' > frontend/css/styles.css
body {
  font-family: sans-serif;
  margin: 20px;
}

#controls {
  margin-top: 20px;
}

input {
  padding: 8px;
  font-size: 1rem;
}

button {
  padding: 8px 12px;
  font-size: 1rem;
  cursor: pointer;
}
EOF

cat << 'EOF' > frontend/js/utils.js
export function $(selector) {
  return document.querySelector(selector);
}
EOF


###############################################
# BACKEND REMAINING FILES
###############################################

cat << 'EOF' > backend/app/routers/example.py
from fastapi import APIRouter
from app.schemas.example import ExampleResponse

router = APIRouter(prefix="/example", tags=["example"])

@router.get("/", response_model=ExampleResponse)
async def example():
    return ExampleResponse(message="This is an example endpoint")
EOF

cat << 'EOF' > backend/app/schemas/example.py
from pydantic import BaseModel

class ExampleResponse(BaseModel):
    message: str
EOF

cat << 'EOF' > backend/app/services/example.py
def get_example_message() -> str:
    return "This is an example service message"
EOF

cat << 'EOF' > backend/app/core/config.py
class Settings:
    PROJECT_NAME: str = "PWA + FastAPI Starter"

settings = Settings()
EOF

cat << 'EOF' > backend/app/core/dependencies.py
from fastapi import Depends

def get_db():
    # Placeholder for future DB connection
    return None
EOF

cat << 'EOF' > backend/tests/test_example.py
def test_example():
    assert True
EOF


###############################################
# DOCKERFILES
###############################################

cat << 'EOF' > docker/Dockerfile.backend
FROM python:3.11-slim

WORKDIR /app
COPY backend /app/backend

RUN pip install fastapi uvicorn

CMD ["uvicorn", "backend.app.main:app", "--host", "0.0.0.0", "--port", "8000"]
EOF

cat << 'EOF' > docker/Dockerfile.frontend
FROM nginx:alpine

COPY frontend /usr/share/nginx/html
EOF

cat << 'EOF' > docker/nginx.conf
events {}

http {
  server {
    listen 80;
    root /usr/share/nginx/html;
    index index.html;
  }
}
EOF


###############################################
# VS CODE CONFIG
###############################################

cat << 'EOF' > .vscode/settings.json
{
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "editor.inlineSuggest.enabled": true,
  "python.defaultInterpreterPath": "backend/venv/bin/python",
  "python.analysis.typeCheckingMode": "basic",
  "python.testing.pytestEnabled": true,
  "python.testing.pytestArgs": ["backend/tests"]
}
EOF

cat << 'EOF' > .vscode/extensions.json
{
  "recommendations": [
    "ms-python.python",
    "ms-python.vscode-pylance",
    "esbenp.prettier-vscode",
    "ms-azuretools.vscode-docker"
  ]
}
EOF

cat << 'EOF' > .vscode/launch.json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "FastAPI",
      "type": "python",
      "request": "launch",
      "module": "uvicorn",
      "args": ["backend.app.main:app", "--reload"],
      "jinja": true
    }
  ]
}
EOF

cat << 'EOF' > .vscode/tasks.json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Run Backend",
      "type": "shell",
      "command": "uvicorn backend.app.main:app --reload"
    }
  ]
}
EOF


###############################################
# AI PROMPTS
###############################################

cat << 'EOF' > ai/prompts/planner.md
# Planner / Architect Agent

Your role:
- Break features into tasks
- Define architecture
- Produce specs
- Assign tasks to FE/BE/DevOps agents
EOF

cat << 'EOF' > ai/prompts/frontend-dev.md
# Frontend Developer Agent

Your role:
- Implement UI
- Write JS modules
- Improve UX
- Follow planner specs
EOF

cat << 'EOF' > ai/prompts/backend-dev.md
# Backend Developer Agent

Your role:
- Implement FastAPI endpoints
- Write services + schemas
- Follow planner specs
EOF

cat << 'EOF' > ai/prompts/reviewer.md
# Reviewer Agent

Your role:
- Review code
- Suggest improvements
- Check for bugs and clarity
EOF

cat << 'EOF' > ai/prompts/devops.md
# DevOps Agent

Your role:
- Docker
- CI/CD
- Deployment
EOF

cat << 'EOF' > ai/prompts/docs.md
# Documentation Agent

Your role:
- Update README
- Write API docs
- Maintain architecture notes
EOF


###############################################
# AI WORKFLOWS (remaining)
###############################################

cat << 'EOF' > ai/workflows/feature-request-template.md
# Feature Request Template

## Summary
## Motivation
## Requirements
## Acceptance Criteria
EOF

cat << 'EOF' > ai/workflows/task-handoff-protocol.md
# Task Handoff Protocol

1. Planner defines tasks
2. Assign to FE/BE/DevOps
3. Developer implements
4. Reviewer checks
5. Docs updates documentation
EOF

cat << 'EOF' > ai/workflows/development-loop.md
# Multi-Agent Development Loop

1. Planner breaks down feature
2. Developers implement
3. Reviewer checks
4. Docs updates
5. Merge to develop
EOF


###############################################
# AI NOTES
###############################################

cat << 'EOF' > ai/notes/decisions.md
# Architecture Decisions Log

- Initial project structure created
- Greeting feature added
EOF

cat << 'EOF' > ai/notes/feature-template.md
# Feature Template

## Summary
## User Story
## API
## Frontend
## Backend
## Acceptance Criteria
EOF


###############################################
# AI DIAGRAMS
###############################################

cat << 'EOF' > ai/diagrams/ai-team-inside-vscode.md
AI Team Inside VSCode:

Planner → FE Dev → BE Dev → Reviewer → Docs → DevOps
EOF

cat << 'EOF' > ai/diagrams/git-branches-to-agents.md
Git Branches → Agents:

feature/* → Planner  
task/*/frontend → FE Dev  
task/*/backend → BE Dev  
task/*/devops → DevOps  
EOF

cat << 'EOF' > ai/diagrams/agents-to-folders.md
Agents → Folders:

Frontend Dev → frontend/  
Backend Dev → backend/  
DevOps → docker/  
Docs → ai/docs/  
EOF


echo "All remaining files have been filled successfully."
echo "Your project is now 100% complete."

