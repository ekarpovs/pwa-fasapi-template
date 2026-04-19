# PWA + FastAPI + Docker Starter Template

This project is structured for a solo developer working with a multi‑agent AI team inside VSCode using Copilot Agents.

## Tech Stack

- Frontend: Vanilla JS PWA
- Backend: FastAPI
- Deployment: Docker
- AI Agents: Planner, Frontend Dev, Backend Dev, Reviewer, DevOps, Docs

## How to Run

### Backend

```bash
cd backend
uvicorn app.main:app --reload
```

### Frontend

Use Live Server or any static server.

### Docker

```bash
docker compose -f docker/docker-compose.yml up --build
```

### AI Workflow

```bash
cd ai
make
```

See `ai/workflows/` for:

- Feature request template
- Task handoff protocol
- Multi-agent development loop

---

## Project Automation Scripts

This project includes a full suite of automation scripts that turn your codebase into a **self‑building, self‑documenting, self‑testing, and self‑improving system**.

Each script has a clear purpose and integrates with your AI‑assisted development workflow.

---

### 1. `bootstrap_project.sh` — Create Full Project Structure

What it does

Creates the entire folder and file structure for the project.

How to use

```bash
./bootstrap_project.sh
```

What this script gives you

- Reproducible project scaffolding
- Clean directory layout
- All empty files created in correct locations

```bash
./bootstrap_project.sh
```

What this script gives you

- Reproducible project scaffolding
- Clean directory layout
- All empty files created in correct locations

---

### 2. `fill_project_files.sh` — Fill Key Files with Content

What it does

Populates core backend, frontend, Docker, CI, and AI workflow files.

How to use

```bash
./scripts/fill_project_files.sh
```

What this script gives you

- Working FastAPI backend
- Working PWA frontend
- Docker + CI configuration
- AI workflow templates

---

### 3. `fill_remaining_files.sh` — Populate All Remaining Files

What it does
Fills all remaining files: prompts, diagrams, workflows, VSCode configs, etc.

How to use

```bash
./scripts/fill_remaining_files.sh
```

What this script gives you

- Fully populated AI prompts
- Architecture diagrams
- VSCode workspace configuration
- Complete project initialization

---

## 4. `init_git_repo.sh` — Initialize Git + Branching Model

What it does
Initializes Git, creates `main` and `develop`, tags version, creates feature branch.

How to use

```bash
./scripts/init_git_repo.sh
```

What this script gives you

- Clean Git history
- Standardized branching model
- Initial version tag
- Ready for multi‑agent workflow

---

## 5. `run_dev.sh` — Unified Dev Environment Runner

What it does
Runs backend, frontend, Docker, or all three together.

How to use

```bash
./scripts/run_dev.sh
```

What this script gives you

- One command to start everything
- Auto‑reload backend
- Static server for frontend
- Parallel mode for full stack

---

## 6. `new_feature.sh` — AI‑Powered Feature Generator

> **Preferred alternative:** Use `#new-feature` in Copilot Chat instead — it follows project conventions automatically and prompts for a decision log entry. See [AI Prompt Files](#ai-prompt-files).

What it does
Generates backend, frontend, and DevOps scaffolding for a new feature using Copilot CLI.

How to use

```bash
./scripts/new_feature.sh "User authentication"
```

What this script gives you

- Automatic feature branch
- Automatic task branches
- AI‑generated backend + frontend code
- Git commits for each task

---

## 7. `deploy.sh` — Full Production Deployment Pipeline

What it does
Deploys the project to a server using Docker + Nginx + systemd.

How to use

```bash
./scripts/deploy.sh
```

What this script gives you

- Production‑ready deployment
- Auto‑start on reboot
- Zero‑downtime restarts
- Clean `/opt/<app>` layout

---

## 8. `generate_docs.sh` — Automatic Documentation Generator

> **Preferred alternative:** Ask Copilot Chat directly: _"Document feature X, update decisions.md and README"_ — it sees project templates and conventions.

What it does
Generates feature specs, API docs, architecture notes, changelog entries, and README updates.

How to use

```bash
./scripts/generate_docs.sh "User authentication"
```

What this script gives you

- Complete documentation suite
- API reference
- Architecture diagrams
- Changelog entries
- README updates

---

## 9. `refactor.sh` — AI‑Powered Refactoring Engine

> **Preferred alternative:** Use `#refactor` in Copilot Chat — it's interactive and follows project conventions. See [AI Prompt Files](#ai-prompt-files).

What it does
Refactors any file or directory using Copilot CLI.

How to use

```bash
./scripts/refactor.sh backend/app
```

What this script gives you

- Improved readability
- Better structure
- Performance improvements
- Safe backups
- Git commits per file

---

## 10. `security_hardening.sh` _(optional)_

**(Ask Copilot to generate this script.)**

---

## 11. `generate_tests.sh` — Automated Test Generator

> **Preferred alternative:** Use `#generate-tests` in Copilot Chat — it follows the project's `httpx.AsyncClient` + pytest patterns. See [AI Prompt Files](#ai-prompt-files).

What it does
Generates backend (pytest) and frontend (Jest/JS) tests using Copilot CLI.

How to use

```bash
./scripts/generate_tests.sh backend/app/routers/hello.py
```

What this script gives you

- Unit tests
- Integration tests
- DOM tests
- API mocks
- Git commits for each test

---

## 12. `find_bugs.sh` — AI‑Powered Bug Finder

> **Preferred alternative:** Use `#review` in Copilot Chat — it checks conventions, bugs, and security in one pass. See [AI Prompt Files](#ai-prompt-files).

What it does
Analyzes code for bugs, security issues, performance problems, and generates patches.

How to use

```bash
./scripts/find_bugs.sh backend
```

What this script gives you

- Bug reports
- Suggested patches
- Auto‑fixed versions
- Full static analysis

---

## 13. `format_code.sh` — Automatic Code Style Formatter

> **Preferred alternative:** Use `cd backend && make format` for Python (Black + isort). No frontend formatter needed for vanilla JS.

What it does
Formats Python (Black), JS/HTML/CSS/JSON/YAML (Prettier), and unknown types via Copilot.

How to use

```bash
./scripts/format_code.sh frontend
```

What this script gives you

- Consistent code style
- Automatic formatting
- Safe backups
- Git commits

## 14.How to Use All of This

This project includes a complete AIâaugmented development environment with:

- multi agent workflows
- agent optimized templates
- automation scripts
- documentation generators
- bug finders
- test generators
- refactoring tools
- formatting tools
- deployment tools

Below is the recommended workflow for using the entire system effectively.

---

## 15. Creating a New Project from the Template

From your `projects/` folder:

```bash
./create_project.sh my-new-app
```

This will:

- copy the template
- rename the project
- update README + workspace
- run bootstrap scripts
- initialize Git
- create the first commit

Your new project will be located at:

projects/my-new-app/

## 16. Starting Development

Inside your new project:

```bash
./scripts/run_dev.sh
```

This launches:

- FastAPI backend
- PWA frontend
- Docker services (optional)

## 17. Creating a New Feature

**Recommended:** Use `#new-feature` in Copilot Chat — it's context-aware, follows project conventions, and logs decisions automatically.

Alternatively, use the shell script:

```bash
./scripts/new_feature.sh "Feature name"
```

This automatically:

- creates a feature branch
- creates task branches
- generates backend + frontend scaffolding
- generates DevOps scaffolding
- prepares AI handoff files

## 18. Working with AI Agents in VSCode

Use the files in:

- ai/agents/
- ai/workflows/
- ai/notes/
- ai/handbook/

These guide Copilot Agents to:

- plan tasks
- implement backend
- implement frontend
- update DevOps
- review code
- generate documentation

Agents follow strict templates to ensure consistent output.

## 19. Generating Documentation

After implementing a feature:

```bash
./scripts/generate_docs.sh "Feature name"
```

This creates:

- feature documentation
- API documentation
- architecture notes
- changelog entries
- README updates

## 20. Generating Tests

```bash
pytest
```

Frontend tests:

```bash
npm test
```

Generate missing tests:

```bash
./scripts/generate_tests.sh "Feature name"
```

```bash
npm test
```

## 21. Refactoring Code

```bash
./scripts/refactor.sh backend/app
```

This uses AI to:

- improve structure
- improve readability
- improve performance
- fix smells

## 22. Finding Bugs

```bash
./scripts/find_bugs.sh backend
```

This produces:

- bug reports
- suggested patches
- bug reports
- auto‑fixed versions

## 23. Formatting Code

```bash
./scripts/format_code.sh .
```

This applies:

- Black (Python)
- Prettier (JS/HTML/CSS/JSON/YAML)
- AI formatting for unknown types

## 24. Deploying to Production

```bash
./scripts/deploy.sh
```

This handles:

- Docker build
- Nginx config
- systemd service
- environment variables
- zero‑downtime restart

## 25. Updating AI Workflow Files

If you update any AI templates or handbooks:

```bash
./scripts/update_ai_files.sh
```

## 26. Understanding the AI System

Two handbooks explain everything:

AI Agent Handbook

```bash
ai/handbook/agent-handbook.md
```

Defines how Planner, Backend, Frontend, Reviewer, and DevOps agents work.

AI Development Handbook

```bash
ai/handbook/development-handbook.md
```

Defines the full multi‑agent development lifecycle.

## 27. Summary

This system gives you:

- a reproducible project template
- a multi‑agent AI development workflow
- automated documentation
- automated testing
- automated refactoring
- automated bug detection
- automated formatting
- automated deployment

Your project becomes self‑building, self‑testing, self‑documenting, and self‑improving.

## 28. Documentation

All system documentation is located in the `docs/` directory.

## System Diagrams

- [Master System Diagram](docs/system/master-system-diagram.md)
- [Feature Lifecycle Diagram](docs/system/feature-lifecycle-diagram.md)
- [Human + AI Collaboration Guide](docs/system/human-ai-collaboration-guide.md)

## AI System

- [AI Agent Handbook](docs/ai/agent-handbook.md)
- [AI Development Handbook](docs/ai/development-handbook.md)

## Project Documentation

- [Architecture Overview](docs/project/architecture-overview.md)
- [Folder Structure](docs/project/folder-structure.md)
- [Workflows Overview](docs/project/workflows-overview.md)
- [Automation Scripts](docs/project/automation-scripts.md)
- [Testing Strategy](docs/project/testing-strategy.md)
- [Deployment Strategy](docs/project/deployment-strategy.md)

## AI Prompt Files

Reusable prompt templates in `.github/prompts/` for use in Copilot Chat:

| Prompt                     | Trigger           | Description                                                                                                                  |
| -------------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `new-feature.prompt.md`    | `#new-feature`    | Scaffolds a full-stack feature: backend (router, schema, service, tests), frontend (api.js + app.js), and decision log entry |
| `review.prompt.md`         | `#review`         | Reviews code against project conventions defined in `.github/copilot-instructions.md`                                        |
| `generate-tests.prompt.md` | `#generate-tests` | Generates pytest + httpx tests for a backend module following existing test patterns                                         |
| `refactor.prompt.md`       | `#refactor`       | Refactors code to follow project conventions (layered architecture, proper typing, vanilla JS)                               |
