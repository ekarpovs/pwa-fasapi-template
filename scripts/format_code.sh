#!/usr/bin/env bash
set -e

TARGET="$1"

if [ -z "$TARGET" ]; then
  echo "Usage: ./format_code.sh <file-or-directory>"
  exit 1
fi

if [ ! -e "$TARGET" ]; then
  echo "Error: '$TARGET' does not exist."
  exit 1
fi

###############################################
# ENSURE FORMATTERS ARE INSTALLED
###############################################

install_formatters() {
  echo "Checking formatters..."

  if ! command -v black >/dev/null 2>&1; then
    echo "Installing Black..."
    pip install black
  fi

  if ! command -v prettier >/dev/null 2>&1; then
    echo "Installing Prettier..."
    npm install -g prettier
  fi
}

install_formatters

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
    md) echo "markdown" ;;
    *) echo "unknown" ;;
  esac
}

###############################################
# FORMAT A SINGLE FILE
###############################################

format_file() {
  FILE="$1"
  TYPE=$(detect_type "$FILE")

  echo "----------------------------------------------"
  echo " Formatting file: $FILE"
  echo " Detected type: $TYPE"
  echo "----------------------------------------------"

  # Backup
  cp "$FILE" "${FILE}.backup"

  case "$TYPE" in

    python)
      echo "Using Black..."
      black "$FILE"
      ;;

    javascript|html|css|json|yaml|markdown)
      echo "Using Prettier..."
      prettier --write "$FILE"
      ;;

    unknown)
      echo "Unknown type — using Copilot CLI for formatting..."
      CONTENT=$(cat "$FILE")

      FORMATTED=$(copilot --prompt "
Format the following file for:
- consistent indentation
- consistent spacing
- consistent style
- readability

Return ONLY the formatted code.

File: $FILE
Content:
$CONTENT
")

      echo "$FORMATTED" > "$FILE"
      ;;

  esac

  git add "$FILE"
  git commit -m "Format: $FILE"
}

###############################################
# FORMAT DIRECTORY RECURSIVELY
###############################################

format_directory() {
  DIR="$1"
  echo "Scanning directory: $DIR"

  FILES=$(find "$DIR" -type f \( \
    -name "*.py" -o \
    -name "*.js" -o \
    -name "*.html" -o \
    -name "*.css" -o \
    -name "*.json" -o \
    -name "*.yml" -o \
    -name "*.yaml" -o \
    -name "*.md" \
  \))

  for FILE in $FILES; do
    format_file "$FILE"
  done
}

###############################################
# MAIN LOGIC
###############################################

if [ -f "$TARGET" ]; then
  format_file "$TARGET"
elif [ -d "$TARGET" ]; then
  format_directory "$TARGET"
else
  echo "Error: '$TARGET' is neither a file nor a directory."
  exit 1
fi

###############################################
# DONE
###############################################

echo
echo "=============================================="
echo " Code formatting complete!"
echo " Target: $TARGET"
echo " Backups saved as *.backup"
echo " Git commits created."
echo "=============================================="

