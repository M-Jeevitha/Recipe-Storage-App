#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RECIPES_DIR="$ROOT_DIR/recipes"
LOGS_DIR="$ROOT_DIR/logs"

mkdir -p "$RECIPES_DIR" "$LOGS_DIR"

read -rp "Recipe name: " name
if [[ -z "${name// }" ]]; then
  echo "Recipe name cannot be empty!" >&2
  exit 1
fi

filename="$(echo "$name" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g')"
timestamp="$(date +%Y%m%d%H%M%S)"
filepath="$RECIPES_DIR/${timestamp}_${filename}.txt"

echo "Enter recipe steps (Ctrl+D to save):"
echo "Recipe: $name" > "$filepath"
echo "Created: $(date)" >> "$filepath"
echo "----------------" >> "$filepath"
cat >> "$filepath"

echo "Recipe saved to $filepath"
echo "$(date +%F\ %T) | CREATED | $filepath" >> "$LOGS_DIR/recipes.log"
