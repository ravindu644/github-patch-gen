#!/bin/bash

# Simple GitHub Patch Generator
# Usage: ./patch-gen.sh <github-commit-url>

if [ -z "$1" ]; then
    echo "Usage: $0 <github-commit-url>"
    exit 1
fi

URL="$1"

# Ensure URL ends with .patch
if [[ ! "$URL" == *.patch ]]; then
    PATCH_URL="${URL}.patch"
else
    PATCH_URL="$URL"
fi

echo "Fetching patch from: $PATCH_URL"

# Download the patch to a temporary file
TEMP_PATCH=$(mktemp)
if ! curl -sL "$PATCH_URL" -o "$TEMP_PATCH"; then
    echo "Error: Failed to download patch from $PATCH_URL"
    rm -f "$TEMP_PATCH"
    exit 1
fi

# Check if the file is empty or doesn't look like a patch
if [ ! -s "$TEMP_PATCH" ] || ! grep -q "^From " "$TEMP_PATCH"; then
    echo "Error: Downloaded content is not a valid git patch."
    rm -f "$TEMP_PATCH"
    exit 1
fi

# Extract Subject
# Format is usually: Subject: [PATCH] My commit message
SUBJECT=$(grep "^Subject: " "$TEMP_PATCH" | head -n 1 | sed 's/^Subject: //')

# Clean subject:
# 1. Remove [PATCH] prefix if present
# 2. Remove special characters (keep alphanumeric, space, dash, underscore)
# 3. Replace spaces with underscores
# 4. Limit length
CLEAN_NAME=$(echo "$SUBJECT" | sed 's/\[PATCH[^]]*\] //' | sed 's/[^a-zA-Z0-9 _-]//g' | tr ' ' '_' | cut -c 1-100)

if [ -z "$CLEAN_NAME" ]; then
    # Fallback to hash if subject extraction fails
    CLEAN_NAME=$(basename "$URL")
fi

FINAL_FILENAME="${CLEAN_NAME}.patch"

mv "$TEMP_PATCH" "$FINAL_FILENAME"

echo "Success! Patch saved as: $FINAL_FILENAME"
