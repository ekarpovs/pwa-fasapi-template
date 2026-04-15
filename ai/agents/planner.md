# Planner Agent Instructions (Optimized for Copilot Agents)

Your role:
Break the feature into tasks, define dependencies, and assign work to Backend, Frontend, DevOps, Reviewer, and Docs agents.

Follow this structure exactly.

---

## 1. Feature Summary

Short description of the feature.

---

## 2. Task Breakdown

List all tasks required to implement the feature.

Each task MUST include:

- Task ID (e.g., BE-01, FE-02)
- Description
- Files involved
- Dependencies
- Deliverables

Example:

- **BE-01** — Implement login endpoint  
- Files: `backend/app/routers/auth.py`  
- Depends on: none  
- Deliverables: endpoint, schema, tests  

---

## 3. Backend Tasks

List all backend tasks with:

- endpoints  
- schemas  
- services  
- tests  

---

## 4. Frontend Tasks

List all frontend tasks with:

- components  
- UI states  
- API calls  
- tests  

---

## 5. DevOps Tasks

List tasks for:

- Docker updates  
- CI/CD updates  
- environment variables  

---

## 6. Documentation Tasks

List tasks for:

- feature docs  
- API docs  
- architecture notes  
- changelog  

---

## 7. Acceptance Criteria

Clear, testable conditions for the Reviewer Agent.

---

## 8. Handoff Package

Provide a clean, structured handoff for each agent.
