#!/usr/bin/env bash
set -e

AI_DIR="ai"
WORKFLOWS_DIR="$AI_DIR/workflows"
AGENTS_DIR="$AI_DIR/agents"
NOTES_DIR="$AI_DIR/notes"
HANDBOOK_DIR="$AI_DIR/handbook"

echo "Updating AI workflow files..."

update_file() {
  FILE="$1"
  CONTENT="$2"

  echo "Updating $FILE..."
  echo "$CONTENT" > "$FILE"
}

# Update workflow files
update_file "$WORKFLOWS_DIR/feature-request-template.md" "$(cat ai/templates/feature-request-template.md)"
update_file "$WORKFLOWS_DIR/task-handoff-protocol.md" "$(cat ai/templates/task-handoff-protocol.md)"
update_file "$WORKFLOWS_DIR/development-loop.md" "$(cat ai/templates/development-loop.md)"
update_file "$WORKFLOWS_DIR/daily-workflow-cheat-sheet.md" "$(cat ai/templates/daily-workflow-cheat-sheet.md)"

# Update agent files
update_file "$AGENTS_DIR/planner.md" "$(cat ai/templates/agents/planner.md)"
update_file "$AGENTS_DIR/backend-dev.md" "$(cat ai/templates/agents/backend-dev.md)"
update_file "$AGENTS_DIR/frontend-dev.md" "$(cat ai/templates/agents/frontend-dev.md)"
update_file "$AGENTS_DIR/reviewer.md" "$(cat ai/templates/agents/reviewer.md)"
update_file "$AGENTS_DIR/devops.md" "$(cat ai/templates/agents/devops.md)"

# Update notes
update_file "$NOTES_DIR/feature-template.md" "$(cat ai/templates/notes/feature-template.md)"
update_file "$NOTES_DIR/decisions.md" "$(cat ai/templates/notes/decisions.md)"

# Update handbook
update_file "$HANDBOOK_DIR/agent-handbook.md" "$(cat ai/templates/handbook/agent-handbook.md)"
update_file "$HANDBOOK_DIR/development-handbook.md" "$(cat ai/templates/handbook/development-handbook.md)"

echo "AI workflow files updated successfully."

