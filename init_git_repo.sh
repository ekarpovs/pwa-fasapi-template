#!/usr/bin/env bash
set -e

echo "Initializing Git repository..."

###############################################
# CHECK IF GIT ALREADY INITIALIZED
###############################################

if [ -d ".git" ]; then
  echo "Git repository already exists. Skipping git init."
else
  git init
  echo "Git repository initialized."
fi

###############################################
# SET DEFAULT BRANCH TO MAIN
###############################################

git symbolic-ref HEAD refs/heads/main || true

###############################################
# ADD ALL FILES
###############################################

echo "Adding all project files..."
git add .

###############################################
# FIRST COMMIT
###############################################

echo "Creating initial commit..."
git commit -m "Initial project structure and content (Scripts 1–3)"

###############################################
# CREATE DEVELOP BRANCH
###############################################

echo "Creating develop branch..."
git branch -M main
git checkout -b develop

###############################################
# TAG INITIAL VERSION
###############################################

echo "Tagging initial version..."
git tag -a v0.1.0 -m "Initial project bootstrap"

###############################################
# OPTIONAL: CREATE FEATURE BRANCH TEMPLATE
###############################################

echo "Creating example feature branch..."
git checkout -b feature/initial-setup develop

###############################################
# DONE
###############################################

echo
echo "Git repository successfully initialized."
echo "Branches created:"
git branch -a

echo
echo "Next steps:"
echo " - Use 'feature/*' for new features"
echo " - Use 'task/<feature>/<agent>/<id>' for agent tasks"
echo " - Merge task → feature → develop → main"
echo
echo "Your multi-agent Git workflow is now ready."

