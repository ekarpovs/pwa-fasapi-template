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

# ============================================================
# AI Automation
# ============================================================

AI_SCRIPTS_DIR := scripts

# Colors
GREEN := \033[0;32m
BLUE  := \033[0;34m
RESET := \033[0m

# ------------------------------------------------------------
# Run bug finder on a file or directory
# Usage: make ai-bugs TARGET=backend/app
# ------------------------------------------------------------
ai-bugs:
	@if [ -z "$(TARGET)" ]; then \
		echo "Usage: make ai-bugs TARGET=<file-or-directory>"; exit 1; \
	fi
	@echo "$(BLUE)Running AI bug finder on $(TARGET)...$(RESET)"
	@$(AI_SCRIPTS_DIR)/find_bugs.sh $(TARGET)
	@echo "$(GREEN)Bug analysis complete.$(RESET)"

# ------------------------------------------------------------
# Refactor code using AI
# Usage: make ai-refactor TARGET=backend/app
# ------------------------------------------------------------
ai-refactor:
	@if [ -z "$(TARGET)" ]; then \
		echo "Usage: make ai-refactor TARGET=<directory>"; exit 1; \
	fi
	@echo "$(BLUE)Refactoring code in $(TARGET)...$(RESET)"
	@$(AI_SCRIPTS_DIR)/refactor.sh $(TARGET)
	@echo "$(GREEN)Refactor complete.$(RESET)"

# ------------------------------------------------------------
# Generate documentation using AI
# Usage: make ai-docs TARGET=backend/app
# ------------------------------------------------------------
ai-docs:
	@if [ -z "$(TARGET)" ]; then \
		echo "Usage: make ai-docs TARGET=<directory>"; exit 1; \
		fi
	@echo "$(BLUE)Generating documentation for $(TARGET)...$(RESET)"
	@$(AI_SCRIPTS_DIR)/generate_docs.sh $(TARGET)
	@echo "$(GREEN)Documentation generated.$(RESET)"

# ------------------------------------------------------------
# Generate tests using AI
# Usage: make ai-tests TARGET=backend/app
# ------------------------------------------------------------
ai-tests:
	@if [ -z "$(TARGET)" ]; then \
		echo "Usage: make ai-tests TARGET=<directory>"; exit 1; \
	fi
	@echo "$(BLUE)Generating tests for $(TARGET)...$(RESET)"
	@$(AI_SCRIPTS_DIR)/generate_tests.sh $(TARGET)
	@echo "$(GREEN)Tests generated.$(RESET)"

# ------------------------------------------------------------
# Update AI prompt files, templates, workflows
# ------------------------------------------------------------
ai-update:
	@echo "$(BLUE)Updating AI files...$(RESET)"
	@$(AI_SCRIPTS_DIR)/update_ai_files.sh
	@echo "$(GREEN)AI files updated.$(RESET)"

# ------------------------------------------------------------
# Create task branches automatically
# Usage: make ai-task NAME="add-auth"
# ------------------------------------------------------------
ai-task:
	@if [ -z "$(NAME)" ]; then \
		echo "Usage: make ai-task NAME=<task-name>"; exit 1; \
	fi
	@echo "$(BLUE)Creating task branches for $(NAME)...$(RESET)"
	@$(AI_SCRIPTS_DIR)/create-task-branches.sh "$(NAME)"
	@echo "$(GREEN)Task branches created.$(RESET)"

# ------------------------------------------------------------
# Run all AI tools on a target
# Usage: make ai-all TARGET=backend/app
# ------------------------------------------------------------
ai-all:
	@if [ -z "$(TARGET)" ]; then \
		echo "Usage: make ai-all TARGET=<directory>"; exit 1; \
	fi
	@echo "$(BLUE)Running full AI pipeline on $(TARGET)...$(RESET)"
	@$(MAKE) ai-bugs TARGET=$(TARGET)
	@$(MAKE) ai-refactor TARGET=$(TARGET)
	@$(MAKE) ai-docs TARGET=$(TARGET)
	@$(MAKE) ai-tests TARGET=$(TARGET)
	@echo "$(GREEN)AI pipeline complete.$(RESET)"


.PHONY: backend-setup backend-run backend-test backend-format backend-lint backend-typecheck backend-check \
		frontend-run frontend-build frontend-test \
		docker-build docker-up docker-down docker-restart \
		dev stop test format lint typecheck check clean \
		ai-bugs ai-refactor ai-docs ai-tests ai-update ai-task ai-all
