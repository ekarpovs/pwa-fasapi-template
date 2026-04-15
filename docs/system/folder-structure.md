# Folder Structure

This document describes the full folder structure of the project and the purpose of each directory.

---

## 1. Root Structure

project/
backend/
frontend/
docker/
ai/
docs/
scripts/
.github/
README.md


---

## 2. Backend Structure

backend/
app/
routers/        # API endpoints
services/       # Business logic
schemas/        # Pydantic models
core/           # Settings, config, utilities
tests/          # pytest test suite
requirements.txt

---

## 3. Frontend Structure

frontend/
js/
api/            # API client
components/     # UI modules
pages/          # Page-level logic
css/
html/
sw.js               # Service worker

---

## 4. Docker & Deployment

docker/
backend.Dockerfile
frontend.Dockerfile
nginx.conf
docker-compose.yml
deploy.sh

---

## 5. AI System

ai/
agents/             # Agent-optimized templates
workflows/          # Multi-agent workflows
notes/              # Feature templates, decisions
templates/          # Source templates for update script

---

## 6. Documentation

docs/
system/
master-system-diagram.md
feature-lifecycle-diagram.md
human-ai-collaboration-guide.md
ai/
agent-handbook.md
development-handbook.md
project/
architecture-overview.md
folder-structure.md
workflows-overview.md

---

## 7. Scripts

scripts/
create-task-branches.sh
deploy.sh
fill_project_files.sh
fill_remaining_files.sh
find_bugs.sh
format_code.sh
generate_docs.sh
generate_tests.sh
init_git_repo.sh
new_feature.sh
refactor.sh
run_dev.sh
update_ai_files.sh

---

## 8. Summary

This structure is designed for:

- clarity  
- modularity  
- AI‑assisted workflows  
- clean architecture  
- easy onboarding  
- reproducible builds  
- maintainability
