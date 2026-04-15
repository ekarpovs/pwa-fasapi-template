# ============================================
# AI Workflow Makefile (Docs, Tests, Refactor, Bugs)
# ============================================

SCRIPTS=../scripts

# -------------------------
# Documentation
# -------------------------

docs:
    $(SCRIPTS)/generate_docs.sh "$(feature)"

# Usage:
#   make docs feature="User Login"

# -------------------------
# Test Generation
# -------------------------

tests-backend:
    $(SCRIPTS)/generate_tests.sh backend

tests-frontend:
    $(SCRIPTS)/generate_tests.sh frontend

tests-all:
    $(SCRIPTS)/generate_tests.sh backend
    $(SCRIPTS)/generate_tests.sh frontend

# -------------------------
# Bug Detection
# -------------------------

bugs-backend:
    $(SCRIPTS)/find_bugs.sh backend

bugs-frontend:
    $(SCRIPTS)/find_bugs.sh frontend

bugs-all:
    $(SCRIPTS)/find_bugs.sh backend
    $(SCRIPTS)/find_bugs.sh frontend

# -------------------------
# Refactoring
# -------------------------

refactor-backend:
    $(SCRIPTS)/refactor.sh backend/app

refactor-frontend:
    $(SCRIPTS)/refactor.sh frontend/js

refactor-all:
    $(SCRIPTS)/refactor.sh backend/app
    $(SCRIPTS)/refactor.sh frontend/js

# -------------------------
# Formatting
# -------------------------

format:
    $(SCRIPTS)/format_code.sh .

# -------------------------
# Update AI System
# -------------------------

update-ai:
    $(SCRIPTS)/update_ai_files.sh
