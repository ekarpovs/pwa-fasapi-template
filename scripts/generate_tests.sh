#!/usr/bin/env bash
set -e

TARGET="$1"

if [ -z "$TARGET" ]; then
  echo "Usage: ./generate_tests.sh <directory>"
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

mkdir -p tests/generated

eval "FILES=\$(find \"$TARGET\" -type f -name \"*.py\" $EXCLUDES)"

for FILE in $FILES; do
  echo "Generating tests for: $FILE"
  CONTENT=$(cat "$FILE")

  TESTS=$(copilot --prompt "
Generate pytest unit tests for this Python file.
Return ONLY the test code.

File: $FILE
Content:
$CONTENT
")

  BASENAME=$(basename "$FILE")
  echo "$TESTS" > "tests/generated/test_${BASENAME}"
done

echo "Test generation complete."
