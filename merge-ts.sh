#!/bin/bash
# merge-ts.sh
# Merges all TypeScript files from a directory into a single file with headers.
# Preserves subdirectory structure, supports optional test inclusion,
# and displays real-time progress with file counters.
# Fully compatible with Bash 3.2.57 (macOS default).

# =========================================================
# Usage:
#   ./merge-ts.sh [--include-tests] <source_directory> <output_file>
#
# Examples:
#   ./merge-ts.sh ./src merged.ts
#   ./merge-ts.sh --include-tests ./src merged-all.ts
# =========================================================

set -e  # Stop on any error

# Default flag
INCLUDE_TESTS="false"

# Handle optional flag
if [ "$1" = "--include-tests" ]; then
  INCLUDE_TESTS="true"
  shift
fi

# Check args
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 [--include-tests] <source_directory> <output_file>"
  exit 1
fi

SRC_DIR="$1"
OUT_FILE="$2"

# Validate directory
if [ ! -d "$SRC_DIR" ]; then
  echo "Error: Source directory '$SRC_DIR' not found."
  exit 1
fi

# Prepare output file
: > "$OUT_FILE"

# Write global header
echo "// ====================================================" >> "$OUT_FILE"
echo "// Combined TypeScript File" >> "$OUT_FILE"
echo "// Generated on: $(date)" >> "$OUT_FILE"
echo "// Source directory: $SRC_DIR" >> "$OUT_FILE"
if [ "$INCLUDE_TESTS" = "true" ]; then
  echo "// Including test files (*.spec.ts, *.test.ts, __tests__/)" >> "$OUT_FILE"
else
  echo "// Excluding test files (*.spec.ts, *.test.ts, __tests__/)" >> "$OUT_FILE"
fi
echo "// ====================================================" >> "$OUT_FILE"
echo "" >> "$OUT_FILE"

# Build find command
if [ "$INCLUDE_TESTS" = "true" ]; then
  FIND_CMD="find \"$SRC_DIR\" -type f -name \"*.ts\""
else
  FIND_CMD="find \"$SRC_DIR\" -type f -name \"*.ts\" \
    ! -name \"*.spec.ts\" \
    ! -name \"*.test.ts\" \
    ! -path \"*/__tests__/*\""
fi

# Get list of files (sorted)
FILES=$(eval $FIND_CMD | sort)
TOTAL_FILES=$(echo "$FILES" | wc -l | tr -d ' ')

# Merge each file
COUNT=0
echo "🔧 Starting merge of $TOTAL_FILES TypeScript files..."
echo ""

echo "$FILES" | while read -r file; do
  [ -z "$file" ] && continue  # skip empty lines
  COUNT=$((COUNT + 1))
  REL_PATH=$(echo "$file" | sed "s|^$SRC_DIR/||")

  echo "📄 [$COUNT/$TOTAL_FILES] Merging: $REL_PATH"

  echo "// ----------------------------------------------------" >> "$OUT_FILE"
  echo "// BEGIN FILE: $REL_PATH" >> "$OUT_FILE"
  echo "// FULL PATH: $file" >> "$OUT_FILE"
  echo "// ----------------------------------------------------" >> "$OUT_FILE"
  echo "" >> "$OUT_FILE"

  cat "$file" >> "$OUT_FILE"

  echo "" >> "$OUT_FILE"
  echo "// END FILE: $REL_PATH" >> "$OUT_FILE"
  echo "" >> "$OUT_FILE"
done

echo ""
echo "✅ Done! Merged $TOTAL_FILES TypeScript files into: $OUT_FILE"
