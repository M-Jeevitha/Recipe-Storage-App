#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RECIPES_DIR="$ROOT_DIR/recipes"

mkdir -p "$RECIPES_DIR"

read -rp "Enter search term: " term
[ -z "$term" ] && { echo "Search term cannot be empty!"; exit 1; }

echo "Searching for '$term' in filenames..."
ls "$RECIPES_DIR" | grep -i "$term" || echo "No match in filenames."

echo "Searching in file contents..."
grep -Rin --color=always "$term" "$RECIPES_DIR" || echo "No match in contents."
