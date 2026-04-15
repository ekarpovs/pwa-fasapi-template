#!/usr/bin/env bash
set -e

TARGET="$1"

if [ -z "$TARGET" ]; then
  echo "Usage: ./generate_docs.sh <directory>"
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

mkdir -p docs/generated

eval "FILES=\$(find \"$TARGET\" -type f \( -name \"*.py\" -o -name \"*.js\" \) $EXCLUDES)"

for FILE in $FILES; do
  echo "Documenting: $FILE"
  CONTENT=$(cat "$FILE")

  DOC=$(copilot --prompt "
Generate high-quality documentation for this file.
Return Markdown only.

File: $FILE
Content:
$CONTENT
")

  BASENAME=$(basename "$FILE")
  echo "$DOC" > "docs/generated/${BASENAME}.md"
done

echo "Documentation generated."
