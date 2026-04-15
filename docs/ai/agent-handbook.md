# AI Agent Handbook  

_A complete guide for Planner, Backend, Frontend, Reviewer, and DevOps Agents._

This handbook defines how all agents collaborate inside the multi‑agent development system.  
It ensures consistency, predictability, and high‑quality output.

---

## 1. Agent Roles

## Planner Agent

Responsible for:

- reading feature requests  
- breaking work into tasks  
- defining dependencies  
- assigning tasks to other agents  
- producing a structured plan  

Planner Agent output:

- `plan.md`  
- task list  
- dependency graph  
- handoff packages  

---

## Backend Agent

Responsible for:

- implementing FastAPI endpoints  
- creating schemas, services, routers  
- writing backend tests  
- ensuring clean architecture  
- documenting backend behavior  

Backend Agent output:

- backend code  
- pytest tests  
- backend notes  

---

## Frontend Agent

Responsible for:

- implementing UI components  
- handling state, events, and API calls  
- writing frontend tests  
- ensuring PWA compatibility  

Frontend Agent output:

- JS modules  
- HTML/CSS updates  
- Jest/DOM tests  
- frontend notes  

---

## Reviewer Agent

Responsible for:

- validating correctness  
- checking architecture consistency  
- reviewing tests  
- identifying security/performance issues  
- approving or rejecting work  

Reviewer Agent output:

- review report  
- required fixes  
- optional improvements  

---

## DevOps Agent

Responsible for:

- Dockerfiles  
- docker-compose  
- CI/CD workflows  
- environment variables  
- deployment configuration  

DevOps Agent output:

- updated configs  
- devops notes  

---

## 2. Agent Collaboration Rules

### Rule 1 — Every agent must follow the Planner’s task structure  

No improvisation.

### Rule 2 — Every agent must produce tests  

Backend → pytest  
Frontend → DOM/Jest  
DevOps → CI test steps  

### Rule 3 — Every agent must document their work  

Notes go into:

ai/notes/

### Rule 4 — Reviewer Agent is the gatekeeper  

Nothing merges until Reviewer approves.

### Rule 5 — Docs Agent finalizes everything  

Docs Agent generates:

- feature docs  
- API docs  
- architecture notes  
- changelog entries  

---

## 3. Multi‑Agent Workflow Summary

1. Planner creates tasks  
2. Backend implements backend tasks  
3. Frontend implements frontend tasks  
4. DevOps updates infrastructure  
5. Reviewer validates everything  
6. Docs Agent generates documentation  
7. Feature merges into `develop`  

---

## 4. Quality Standards

All agents must ensure:

- clean architecture  
- consistent naming  
- predictable file structure  
- complete test coverage  
- security best practices  
- performance awareness  

---

## 5. Handoff Requirements

Every handoff must include:

- context  
- requirements  
- deliverables  
- acceptance criteria  
- notes for next agent  

---

## 6. Error Handling Rules

Agents must:

- validate all inputs  
- handle all error states  
- return structured errors  
- test error cases  

---

## 7. Documentation Requirements

Every feature must include:

- feature doc  
- API doc  
- architecture note  
- changelog entry  

---

## 8. Final Notes

This handbook is the source of truth for all AI agents.  
All scripts, workflows, and templates depend on it.
