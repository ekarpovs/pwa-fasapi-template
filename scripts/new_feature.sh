#!/usr/bin/env bash
set -e

FEATURE_NAME="$1"

if [ -z "$FEATURE_NAME" ]; then
  echo "Usage: ./new_feature.sh \"Feature name\""
  exit 1
fi

###############################################
# NORMALIZE FEATURE NAME
###############################################

SLUG=$(echo "$FEATURE_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd 'a-z0-9-')

echo "=============================================="
echo " Generating new feature: $FEATURE_NAME"
echo " Feature slug: $SLUG"
echo "=============================================="
echo

###############################################
# CREATE FEATURE BRANCH
###############################################

echo "Creating feature branch: feature/${SLUG}"
git checkout develop
git checkout -b "feature/${SLUG}"

###############################################
# CREATE TASK BRANCHES
###############################################

echo "Creating task branches..."

FRONTEND_BRANCH="task/${SLUG}/frontend"
BACKEND_BRANCH="task/${SLUG}/backend"
DEVOPS_BRANCH="task/${SLUG}/devops"

git checkout -b "$FRONTEND_BRANCH" "feature/${SLUG}"
git checkout -b "$BACKEND_BRANCH" "feature/${SLUG}"
git checkout -b "$DEVOPS_BRANCH" "feature/${SLUG}"

###############################################
# GENERATE BACKEND CODE (FastAPI)
###############################################

echo "Generating backend code with Copilot CLI..."

BACKEND_OUTPUT=$(copilot --prompt "
Generate FastAPI backend code for the feature: $FEATURE_NAME.
Include:
- router file
- schema file
- service file
- update main.py to include router
Return ONLY code blocks with filenames.
")

echo "$BACKEND_OUTPUT" > backend/generated_${SLUG}_backend.txt

###############################################
# GENERATE FRONTEND CODE (PWA)
###############################################

echo "Generating frontend code with Copilot CLI..."

FRONTEND_OUTPUT=$(copilot --prompt "
Generate frontend code (HTML/JS/CSS) for the feature: $FEATURE_NAME.
Include:
- UI components
- API calls
- event handlers
Return ONLY code blocks with filenames.
")

echo "$FRONTEND_OUTPUT" > frontend/generated_${SLUG}_frontend.txt

###############################################
# GENERATE DEVOPS FILES (Docker, CI)
###############################################

echo "Generating DevOps code with Copilot CLI..."

DEVOPS_OUTPUT=$(copilot --prompt "
Generate DevOps files for the feature: $FEATURE_NAME.
Include:
- Dockerfile changes
- docker-compose updates
- CI workflow updates
Return ONLY code blocks with filenames.
")

echo "$DEVOPS_OUTPUT" > docker/generated_${SLUG}_devops.txt

###############################################
# COMMIT TASK BRANCHES
###############################################

echo "Committing backend task branch..."
git checkout "$BACKEND_BRANCH"
git add backend/generated_${SLUG}_backend.txt
git commit -m "Backend scaffolding for feature: $FEATURE_NAME"

echo "Committing frontend task branch..."
git checkout "$FRONTEND_BRANCH"
git add frontend/generated_${SLUG}_frontend.txt
git commit -m "Frontend scaffolding for feature: $FEATURE_NAME"

echo "Committing devops task branch..."
git checkout "$DEVOPS_BRANCH"
git add docker/generated_${SLUG}_devops.txt
git commit -m "DevOps scaffolding for feature: $FEATURE_NAME"

###############################################
# MERGE TASK BRANCHES → FEATURE BRANCH
###############################################

echo "Merging task branches into feature branch..."

git checkout "feature/${SLUG}"
git merge "$BACKEND_BRANCH" --no-edit
git merge "$FRONTEND_BRANCH" --no-edit
git merge "$DEVOPS_BRANCH" --no-edit

###############################################
# DONE
###############################################

echo
echo "=============================================="
echo " Feature generation complete!"
echo " Branches created:"
echo "   feature/${SLUG}"
echo "   $FRONTEND_BRANCH"
echo "   $BACKEND_BRANCH"
echo "   $DEVOPS_BRANCH"
echo
echo "Generated files:"
echo "   backend/generated_${SLUG}_backend.txt"
echo "   frontend/generated_${SLUG}_frontend.txt"
echo "   docker/generated_${SLUG}_devops.txt"
echo
echo "Next steps:"
echo " - Review generated code"
echo " - Split into real files"
echo " - Commit final implementation"
echo "=============================================="

