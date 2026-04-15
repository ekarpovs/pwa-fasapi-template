# Human + AI Collaboration Guide

This guide explains how you, as the human developer, collaborate with the AI agents and scripts.

---

## 1. What You Do as the Human

You are responsible for:

- choosing what to build  
- defining feature requests  
- making architectural decisions  
- resolving ambiguity  
- approving merges and deployments  

You are **not** trying to do everything yourself — you’re orchestrating a team of AI agents.

---

## 2. What the AI Agents Do

- **Planner Agent**: turns your feature request into a concrete plan and task list  
- **Backend Agent**: implements FastAPI endpoints, services, schemas, and tests  
- **Frontend Agent**: implements UI, state, events, and tests  
- **DevOps Agent**: maintains Docker, CI/CD, and deployment configuration  
- **Reviewer Agent**: checks quality, security, performance, and correctness  
- **Docs Agent**: writes feature docs, API docs, architecture notes, and changelog entries  

They follow the templates in `ai/agents/`, `ai/workflows/`, and `ai/notes/`.

---

## 3. How a Typical Collaboration Looks

1. **You** write a feature request using  
   `ai/workflows/feature-request-template.md`.

2. **Planner Agent** creates a plan and tasks using  
   `ai/agents/planner.md` + `ai/notes/feature-template.md`.

3. **Backend Agent** and **Frontend Agent** implement their parts, guided by:  
   - `ai/agents/backend-dev.md`  
   - `ai/agents/frontend-dev.md`  

4. **DevOps Agent** updates infrastructure using  
   `ai/agents/devops.md`.

5. **Reviewer Agent** reviews everything using  
   `ai/agents/reviewer.md`.

6. **Docs Agent** generates documentation using  
   `ai/workflows/development-loop.md` and the feature template.

7. **You** review the result, request changes if needed, then merge.

---

## 4. How Scripts Fit into Collaboration

You trigger automation; AI + scripts do the heavy lifting.

- `./new_feature.sh "Feature name"`  
  → sets up branches, scaffolding, and AI context.

- `./generate_docs.sh "Feature name"`  
  → uses AI to generate docs from code + notes.

- `./generate_tests.sh path`  
  → asks AI to create missing tests.

- `./find_bugs.sh path`  
  → asks AI to analyze and patch issues.

- `./refactor.sh path`  
  → asks AI to improve structure and readability.

- `./format_code.sh .`  
  → enforces consistent style.

- `./deploy.sh`  
  → deploys the system using the DevOps setup.

You stay in control by deciding **when** to run these and **what** to accept.

---

## 5. How to Work Day to Day

**Start dev environment:**

   ```bash
   ./run_dev.sh
   ```

**Pick or define a feature:**

  Fill feature-request-template.md.

**Use Copilot Agents in VSCode:**

- Open the relevant agent template (e.g., backend-dev.md).
- Paste the task context.
- Ask the agent to implement or update code.

**Run tests and scripts:**

- pytest, npm test, ./generate_tests.sh, ./find_bugs.sh.

**Review changes:**

- Read the Reviewer Agent’s report.
- Decide what to keep, change, or reject.

**Commit and push:**

```bash
git add .
git commit -m "Implement <feature>"
git push
```

## 6. Principles for Healthy Collaboration

You decide, AI executes.

You own architecture, AI fills in details.

You keep context, AI follows templates.

You review, AI proposes.

The system is designed so you never feel like you’re “fighting” the AI—
you’re leading it. 

## 7. When Something Feels Off

If an agent’s output feels:

- too verbose
- too shallow
- off‑architecture
- inconsistent

You can:

- tighten the prompt using the agent templates
- reference the handbooks (ai/handbook/)
- add constraints (e.g., “only modify these files”)
- update the templates and rerun ./scripts/update_ai_files.sh

Over time, the system becomes more and more “you‑shaped”.
