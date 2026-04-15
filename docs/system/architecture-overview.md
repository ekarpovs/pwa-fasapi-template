# Architecture Overview

This document provides a high‑level overview of the system architecture used in this project.  
It is designed to support a multi‑agent AI development workflow, a FastAPI backend, a PWA frontend, and a Docker‑based deployment pipeline.

---

## 1. High‑Level Architecture

The system consists of four major layers:

1. **Frontend (PWA)**
   - Vanilla JavaScript
   - Modular ES6 structure
   - API client abstraction
   - Offline‑ready service worker
   - Minimal dependencies

2. **Backend (FastAPI)**
   - Routers for API endpoints
   - Services for business logic
   - Schemas for validation
   - Tests for reliability
   - Clean architecture separation

3. **DevOps Layer**
   - Docker multi‑stage builds
   - docker-compose for local development
   - CI/CD workflow templates
   - Environment variable management
   - Production deployment script

4. **AI System**
   - Multi‑agent workflow templates
   - Agent‑optimized prompts
   - Documentation generators
   - Test generators
   - Bug detection and refactoring tools

---

## 2. Backend Architecture

The backend follows a clean, layered structure:

backend/
app/
routers/      # API endpoints
services/     # Business logic
schemas/      # Pydantic models
core/         # Settings, config, utilities
tests/        # pytest test suite

**Key Principles**:

- Routers contain **no business logic**
- Services contain **all logic**
- Schemas define **input/output contracts**
- Tests cover **success, error, and edge cases**

---

## 3. Frontend Architecture

The frontend is a lightweight PWA:

frontend/
js/
api/          # API client
components/   # UI modules
pages/        # Page-level logic
css/
html/
sw.js             # Service worker

**Key Principles**:

- No frameworks required
- Modular ES6 imports
- API calls centralized in `apiClient.js`
- UI state handled in components
- Tests use DOM testing utilities

---

## 4. DevOps Architecture

The DevOps layer ensures reproducibility and easy deployment:

docker/
backend.Dockerfile
frontend.Dockerfile
nginx.conf
docker-compose.yml
.github/workflows/
deploy.sh

**Key Principles**:

- Multi‑stage builds for small images
- Nginx serves frontend + proxies backend
- CI runs tests + formatting + linting
- Deployment script handles production setup

---

## 5. AI System Architecture

The AI system is a first‑class part of the architecture:

ai/
agents/       # Agent-optimized templates
workflows/    # Multi-agent workflows
notes/        # Feature templates, decisions
handbook/     # AI handbooks

**Key Principles**:

- Agents follow strict templates
- Planner → Backend → Frontend → DevOps → Reviewer → Docs
- Scripts automate generation, testing, refactoring, and documentation

---

## 6. Data Flow Overview

1. Frontend sends API requests →  
2. Backend validates input →  
3. Services execute logic →  
4. Backend returns structured JSON →  
5. Frontend updates UI state →  
6. DevOps ensures deployment →  
7. AI agents generate docs/tests/refactors →  

---

## 7. Summary

This architecture is designed for:

- clarity  
- maintainability  
- AI‑assisted development  
- reproducible builds  
- scalable deployment  

It is intentionally simple, modular, and extensible.
