# ============================================
# Project Makefile (Backend + Frontend + Docker)
# ============================================

# Paths
BACKEND=backend
FRONTEND=frontend
DOCKER=docker

# -------------------------
# Backend Commands
# -------------------------

backend-setup:
	cd $(BACKEND) && make setup

backend-run:
	cd $(BACKEND) && make run

backend-test:
	cd $(BACKEND) && make test

backend-format:
	cd $(BACKEND) && make format

backend-lint:
	cd $(BACKEND) && make lint

backend-typecheck:
	cd $(BACKEND) && make typecheck

backend-check:
	cd $(BACKEND) && make check

# -------------------------
# Frontend Commands
# -------------------------

# frontend-install:
# 	cd $(FRONTEND) && npm install

# frontend-run:
# 	cd $(FRONTEND) && npm run dev

# frontend-build:
# 	cd $(FRONTEND) && npm run build

# frontend-test:
# 	cd $(FRONTEND) && npm test
frontend-run:
	echo "Frontend is static. No dev server needed."

frontend-build:
	echo "No build step for vanilla JS."

frontend-test:
	echo "No frontend tests defined."

# -------------------------
# Docker Commands
# -------------------------

docker-build:
	docker compose build

docker-up:
	docker compose up

docker-down:
	docker compose down

docker-restart:
	docker compose down && docker compose up --build

# -------------------------
# Combined Commands
# -------------------------

dev:
	make backend-run & make frontend-run

stop:
	@echo "Stopping backend dev server..."
	-pkill -f "uvicorn"

	@echo "Stopping frontend dev server..."
	-pkill -f "python3 -m http.server"

	@echo "All dev processes stopped."

test:
	make backend-test && make frontend-test

format:
	make backend-format

lint:
	make backend-lint

typecheck:
	make backend-typecheck

check:
	make backend-check && make frontend-test

# -------------------------
# Cleanup
# -------------------------

clean:
	cd $(BACKEND) && make clean
	rm -rf $(FRONTEND)/node_modules
