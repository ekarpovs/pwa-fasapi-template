#!/usr/bin/env bash
set -e

FEATURE_NAME="$1"

if [ -z "$FEATURE_NAME" ]; then
  echo "Usage: scripts/create-task-branches.sh <feature-name>"
  exit 1
fi

echo "Creating feature branch: feature/${FEATURE_NAME}"
git checkout -b "feature/${FEATURE_NAME}"

echo "Enter task IDs (one per line). End with empty line."
echo "Examples: FE-1, BE-2, DO-1"
echo

TASKS=()
while true; do
  read -r LINE
  [ -z "$LINE" ] && break
  TASKS+=("$LINE")
done

for TASK in "${TASKS[@]}"; do
  PREFIX="${TASK%%-*}"
  case "$PREFIX" in
    FE) AGENT_DIR="frontend" ;;
    BE) AGENT_DIR="backend" ;;
    DO) AGENT_DIR="devops" ;;
    *) echo "Unknown prefix for $TASK, skipping."; continue ;;
  esac

  BRANCH="task/${FEATURE_NAME}/${AGENT_DIR}/${TASK}"
  echo "Creating task branch: ${BRANCH}"
  git checkout -b "${BRANCH}" "feature/${FEATURE_NAME}"
done

echo "Done."
git branch --show-current
