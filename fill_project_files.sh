#!/usr/bin/env bash
set -e

echo "Filling project files with content..."

###############################################
# ROOT FILES
###############################################

cat << 'EOF' > README.md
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
EOF


###############################################
# FRONTEND
###############################################

cat << 'EOF' > frontend/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="manifest" href="manifest.json" />
  <link rel="stylesheet" href="css/styles.css" />
  <title>PWA Starter</title>
</head>
<body>
  <div id="app">Loading...</div>

  <div id="controls">
    <input id="greeting-input" type="text" placeholder="Enter custom greeting" />
    <button id="greeting-button">Set Greeting</button>
  </div>

  <script src="js/app.js"></script>
</body>
</html>
EOF

cat << 'EOF' > frontend/js/app.js
import { apiGet, apiPost } from "./api.js";

document.addEventListener("DOMContentLoaded", async () => {
  const app = document.getElementById("app");
  const input = document.getElementById("greeting-input");
  const button = document.getElementById("greeting-button");

  async function loadGreeting() {
    try {
      const data = await apiGet("/hello");
      app.textContent = data.message;
    } catch {
      app.textContent = "Error loading message";
    }
  }

  button.addEventListener("click", async () => {
    const message = input.value.trim();
    if (!message) return;
    try {
      const data = await apiPost("/hello", { message });
      app.textContent = data.message;
    } catch {
      app.textContent = "Error updating message";
    }
  });

  await loadGreeting();
});
EOF

cat << 'EOF' > frontend/js/api.js
const BASE_URL = "http://localhost:8000";

export async function apiGet(path) {
  const res = await fetch(`${BASE_URL}${path}`);
  if (!res.ok) throw new Error("Request failed");
  return res.json();
}

export async function apiPost(path, body) {
  const res = await fetch(`${BASE_URL}${path}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body)
  });
  if (!res.ok) throw new Error("Request failed");
  return res.json();
}
EOF


###############################################
# BACKEND
###############################################

cat << 'EOF' > backend/app/main.py
from fastapi import FastAPI
from app.routers import example, hello

app = FastAPI()
app.include_router(example.router)
app.include_router(hello.router)

@app.get("/health")
async def health():
    return {"status": "ok"}
EOF

cat << 'EOF' > backend/app/routers/hello.py
from fastapi import APIRouter
from app.schemas.hello import HelloResponse, HelloUpdateRequest
from app.services.hello import get_hello_message, set_hello_message

router = APIRouter(prefix="/hello", tags=["hello"])

@router.get("/", response_model=HelloResponse)
async def hello():
    return HelloResponse(message=get_hello_message())

@router.post("/", response_model=HelloResponse)
async def update_hello(payload: HelloUpdateRequest):
    new_message = set_hello_message(payload.message)
    return HelloResponse(message=new_message)
EOF

cat << 'EOF' > backend/app/schemas/hello.py
from pydantic import BaseModel

class HelloResponse(BaseModel):
    message: str

class HelloUpdateRequest(BaseModel):
    message: str
EOF

cat << 'EOF' > backend/app/services/hello.py
_greeting_message = "Hello, Evgeny!"

def get_hello_message() -> str:
    return _greeting_message

def set_hello_message(message: str) -> str:
    global _greeting_message
    _greeting_message = message
    return _greeting_message
EOF


###############################################
# DOCKER
###############################################

cat << 'EOF' > docker/docker-compose.yml
services:
  backend:
    build:
      context: ..
      dockerfile: docker/Dockerfile.backend
    ports:
      - "8000:8000"

  frontend:
    build:
      context: ..
      dockerfile: docker/Dockerfile.frontend
    ports:
      - "8080:80"
EOF


###############################################
# SCRIPTS
###############################################

cat << 'EOF' > scripts/create-task-branches.sh
#!/usr/bin/env bash
set -e

FEATURE_NAME="$1"

if [ -z "$FEATURE_NAME" ]; then
  echo "Usage: scripts/create-task-branches.sh <feature-name>"
  exit 1
fi

echo "Creating feature branch: feature/${FEATURE_NAME}"
git checkout -b "feature/${FEATURE_NAME}"

echo "Enter task IDs (one per line). End with empty line."
echo "Examples: FE-1, BE-2, DO-1"
echo

TASKS=()
while true; do
  read -r LINE
  [ -z "$LINE" ] && break
  TASKS+=("$LINE")
done

for TASK in "${TASKS[@]}"; do
  PREFIX="${TASK%%-*}"
  case "$PREFIX" in
    FE) AGENT_DIR="frontend" ;;
    BE) AGENT_DIR="backend" ;;
    DO) AGENT_DIR="devops" ;;
    *) echo "Unknown prefix for $TASK, skipping."; continue ;;
  esac

  BRANCH="task/${FEATURE_NAME}/${AGENT_DIR}/${TASK}"
  echo "Creating task branch: ${BRANCH}"
  git checkout -b "${BRANCH}" "feature/${FEATURE_NAME}"
done

echo "Done."
git branch --show-current
EOF

chmod +x scripts/create-task-branches.sh


###############################################
# GITHUB ACTIONS
###############################################

cat << 'EOF' > .github/workflows/ci.yml
name: CI

on:
  push:
    branches: [ main, develop, "feature/*" ]
  pull_request:
    branches: [ main, develop ]

jobs:
  backend-tests:
    runs-on: ubuntu-latest
    defaults:
      run:
        working-directory: backend
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"

      - name: Install dependencies
        run: |
          python -m venv venv
          source venv/bin/activate
          pip install fastapi uvicorn pytest

      - name: Run tests
        run: |
          source venv/bin/activate
          pytest

  docker-build:
    runs-on: ubuntu-latest
    needs: backend-tests
    steps:
      - uses: actions/checkout@v4

      - name: Build backend image
        run: docker build -f docker/Dockerfile.backend -t backend-ci .

      - name: Build frontend image
        run: docker build -f docker/Dockerfile.frontend -t frontend-ci .
EOF


###############################################
# AI WORKFLOWS
###############################################

cat << 'EOF' > ai/workflows/daily-workflow-cheat-sheet.md
# Daily Workflow Cheat Sheet (Copilot + Claude inside VSCode)

## 1. Morning setup
- Open workspace: your-project.code-workspace
- Open Copilot Chat
- Review ai/notes/decisions.md and current feature spec

## 2. Plan today’s work
Agent: Claude Opus  
Load: planner.md  
Ask: “Help me choose 2–3 tasks to do today.”

## 3. Implement tasks
Frontend → Copilot Default  
Backend → Claude Opus  
DevOps → Claude Opus  

## 4. Review
Agent: Copilot  
Load: reviewer.md  
Ask: “Review this diff.”

## 5. Documentation
Agent: Claude Opus  
Load: docs.md  
Ask: “Update README and API docs.”

## 6. Git flow
task/* → feature/* → develop → main

## 7. End-of-day
Update ai/notes/decisions.md
EOF


echo "All key files have been filled successfully."
echo "Your project is now fully materialized."

