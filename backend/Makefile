# ================================
# Backend Makefile
# FastAPI + Venv + Dev Tools
# ================================

PYTHON=python3
VENV=venv
ACTIVATE=. $(VENV)/bin/activate

# ----------------
# Virtual Environment
# ----------------

venv:
	$(PYTHON) -m venv $(VENV)
	$(ACTIVATE) && pip install --upgrade pip

install:
	$(ACTIVATE) && pip install -r requirements.txt

install-dev:
	$(ACTIVATE) && pip install -r requirements-dev.txt

setup: venv install-dev
	@echo "Backend environment ready."

# ----------------
# Run Application
# ----------------

run:
	$(ACTIVATE) && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# ----------------
# Testing
# ----------------

test:
	$(ACTIVATE) && pytest -q

test-cov:
	$(ACTIVATE) && pytest --cov=app --cov-report=term-missing

# ----------------
# Linting & Formatting
# ----------------

format:
	$(ACTIVATE) && black app
	$(ACTIVATE) && isort app

lint:
	$(ACTIVATE) && flake8 app

typecheck:
	$(ACTIVATE) && mypy app

# ----------------
# Maintenance
# ----------------

freeze:
	$(ACTIVATE) && pip freeze > requirements.lock

clean:
	rm -rf $(VENV)
	find . -type d -name "__pycache__" -exec rm -rf {} +

# ----------------
# All-in-one
# ----------------

check: format lint typecheck test
	@echo "All checks passed."
