#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RECIPES_DIR="$ROOT_DIR/recipes"

mkdir -p "$RECIPES_DIR"

if [ -z "$(ls -A "$RECIPES_DIR")" ]; then
  echo "No recipes found."
  exit 0
fi

echo "Available recipes:"
ls -1 "$RECIPES_DIR"

read -rp "Enter filename to view (or press ENTER to exit): " file
[ -z "$file" ] && exit 0

if [[ -f "$RECIPES_DIR/$file" ]]; then
  cat "$RECIPES_DIR/$file"
else
  echo "Recipe not found!"
fi
