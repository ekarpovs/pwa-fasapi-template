# Workflows Overview

This document summarizes all workflows used in the project, including AI workflows, development workflows, and automation scripts.

---

## 1. Multi‑Agent AI Workflow

The core workflow:

1. Feature Request  
2. Planner Agent  
3. Backend Agent  
4. Frontend Agent  
5. DevOps Agent  
6. Reviewer Agent  
7. Docs Agent  
8. Merge & Deploy  

See:
docs/system/feature-lifecycle-diagram.md


---

## 2. Development Workflow

**Daily workflow:**

1. Start dev environment  

   ```bash
   ./run_dev.sh
   ```

2. Work on tasks
3. Run tests
4. Commit & push
5. Review & merge

## Feature workflow

1. Create feature

   ```bash
   ./new_feature.sh "Feature name"
   ```

2. Implement tasks
3. Generate docs
4. Review
5. Merge

## 3. AI Workflow Files

Located in:

```code
ai/workflows/
```

Includes:

- feature-request-template.md
- task-handoff-protocol.md
- development-loop.md
- daily-workflow-cheat-sheet.md
- These define how agents collaborate.

## 4. Agent Templates

Located in:

```code
ai/agents/
```

Includes:

- planner.md
- backend-dev.md
- frontend-dev.md
- reviewer.md
- devops.md

These ensure consistent agent behavior.

## 5. Automation Scripts


### Feature creation

```bah
./new_feature.sh "Feature name"
```

### Documentation generation

```bash
./generate_docs.sh "Feature name"
```

### Test generation

```bash
./generate_tests.sh backend
```

### Bug detection

```bash
./find_bugs.sh backend
```

### Refactoring

```bash
./refactor.sh backend/app
```

### Formatting

```bash
./format_code.sh .
```

### Deployment

```bash
./deploy.sh
```

## 6. Template Maintenance Workflow

To update all AI files:

```bash
./scripts/update_ai_files.sh
```

This keeps:

- workflows
- agent templates
- notes
- handbooks

in sync across the project.

## 7. Summary

This project uses:

- multi‑agent AI workflows
- automation scripts
- clean architecture
- reproducible deployment

The workflows ensure consistency, speed, and high‑quality output.
