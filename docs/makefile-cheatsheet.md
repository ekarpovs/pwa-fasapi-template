# Makefile Cheat Sheet

This cheat sheet provides a quick reference for all Makefile commands across the project:

- Project‑level Makefile (root)
- Backend Makefile
- DevOps Makefile
- AI Workflow Makefile

Use this as your go‑to guide for development, testing, automation, and deployment.

---

## 1. Project Level Makefile (root)

Location:

```code
## Development
- **Run backend + frontend**
```bash
  make dev
```

-**Backend shortcuts**

```bash
make backend-setup
make backend-run
make backend-test
make backend-format
make backend-lint
make backend-typecheck
make backend-check
```

-**Frontend shortcuts**

```bash
make frontend-install
make frontend-run
make frontend-build
make frontend-test
```

-**Docker**

```bash
make docker-build
make docker-up
make docker-down
make docker-restart
```

-**Combined checks**

```bash
make test
make check
```

-**Cleanup**

```bash
make clean
```

## 2. Backend Makefile

```code
backend/Makefile

-**Setup**

```bash
make setup
```

Location:

```code
backend/Makefile

-**Setup**

```bash
make setup
```

-**Run backend**

```bash
make run
```

-**Testing**

```bash
make test 
make test-cov
```

-**Formatting & linting**

```bash
make format
make lint
make typecheck
make check
```

-**Cleanup**

```bash
make clean
```

## 3. DevOps Makefile

Location:

```code
devops/Makefile

-**Build images

```bash
make-build-backend
make-build-frontend
make-build-all
```

-**Push images

```bash
make-push-backend
make-push-frontend
make-push-all
```

-**Deployment**

```bash
make-deploy
make-restart
make-logs
```

-**Cleanup**

```bash
make-clean
```

## 4. AI Workflow Makefile

Location:

```code
ai/Makefile

-**Documentation**

```bash
make docs feature="User Login"
```

-**Test generation**

```bash
make tests-backend
make tests-frontend
make tests-all
```

-**Bug detection**

```bash
make bugs-backend
make bugs-frontend
make bugs-all
```

-**Refactoring**

```bash
make refactor-backend
make refactor-frontend
make refactor-all
```

-**Formatting**

```bash
make format
```

-**Update AI system**

```bash
make update-ai
```
