#!/usr/bin/env bash
set -e

TARGET="$1"

if [ -z "$TARGET" ]; then
  echo "Usage: ./refactor.sh <directory>"
  exit 1
fi

IGNORE_FILE=".ignore-ai"
EXCLUDES=""

if [ -f "$IGNORE_FILE" ]; then
  while IFS= read -r pattern; do
    [[ -z "$pattern" || "$pattern" =~ ^# ]] && continue
    EXCLUDES="$EXCLUDES -not -path \"$pattern\" -not -path \"$pattern/*\""
  done < "$IGNORE_FILE"
fi

eval "FILES=\$(find \"$TARGET\" -type f -name \"*.py\" $EXCLUDES)"

for FILE in $FILES; do
  echo "Refactoring: $FILE"
  CONTENT=$(cat "$FILE")

  FIXED=$(copilot --prompt "
Refactor this Python file for readability, maintainability, and performance.
Return ONLY the updated file.

File: $FILE
Content:
$CONTENT
")

  echo "$FIXED" > "$FILE"
done

echo "Refactor complete."
