#!/usr/bin/env bash
set -e

TARGET="$1"

if [ -z "$TARGET" ]; then
  echo "Usage: ./find_bugs.sh <file-or-directory>"
  exit 1
fi

if [ ! -e "$TARGET" ]; then
  echo "Error: '$TARGET' does not exist."
  exit 1
fi

mkdir -p bugreports patches fixed

###############################################
# LOAD .ignore-ai
###############################################

IGNORE_FILE=".ignore-ai"
EXCLUDES=""

if [ -f "$IGNORE_FILE" ]; then
  while IFS= read -r pattern; do
    [[ -z "$pattern" || "$pattern" =~ ^# ]] && continue
    EXCLUDES="$EXCLUDES -not -path \"$pattern\" -not -path \"$pattern/*\""
  done < "$IGNORE_FILE"
fi

###############################################
# DETECT FILE TYPE
###############################################

detect_type() {
  FILE="$1"
  EXT="${FILE##*.}"

  case "$EXT" in
    py) echo "python" ;;
    js) echo "javascript" ;;
    html) echo "html" ;;
    css) echo "css" ;;
    json) echo "json" ;;
    yml|yaml) echo "yaml" ;;
    *) echo "unknown" ;;
  esac
}

###############################################
# ANALYZE A SINGLE FILE
###############################################

analyze_file() {
  FILE="$1"
  TYPE=$(detect_type "$FILE")
  BASENAME=$(basename "$FILE")
  NAME="${BASENAME%.*}"

  echo "Analyzing: $FILE"

  CONTENT=$(cat "$FILE")

  BUG_REPORT=$(copilot --prompt "
Analyze this $TYPE file for bugs, logic errors, security issues, performance issues, and missing error handling.
Return a detailed Markdown bug report.

File: $FILE
Content:
$CONTENT
")

  echo "$BUG_REPORT" > "bugreports/${NAME}_bugreport.md"

  PATCH=$(copilot --prompt "
Generate a unified diff patch that fixes the issues in this file.
Return ONLY the patch.

File: $FILE
Content:
$CONTENT
")

  echo "$PATCH" > "patches/${NAME}.patch"

  FIXED=$(copilot --prompt "
Apply all fixes from the bug report and patch.
Return ONLY the corrected file.

File: $FILE
Content:
$CONTENT
")

  echo "$FIXED" > "fixed/${BASENAME}"
}

###############################################
# DIRECTORY HANDLING
###############################################

analyze_directory() {
  DIR="$1"
  echo "Scanning directory: $DIR"

  eval "FILES=\$(find \"$DIR\" -type f \( \
    -name \"*.py\" -o \
    -name \"*.js\" -o \
    -name \"*.html\" -o \
    -name \"*.css\" -o \
    -name \"*.json\" -o \
    -name \"*.yml\" -o \
    -name \"*.yaml\" \
  \) $EXCLUDES )"

  for FILE in $FILES; do
    analyze_file "$FILE"
  done
}

###############################################
# MAIN LOGIC
###############################################

if [ -f "$TARGET" ]; then
  analyze_file "$TARGET"
else
  analyze_directory "$TARGET"
fi

echo "Bug analysis complete."
