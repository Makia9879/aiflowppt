#!/usr/bin/env bash
set -euo pipefail

HTML="${1:-}"

if [[ -z "$HTML" ]]; then
  echo "Usage: scripts/validators/basic.sh <deck-html>" >&2
  exit 2
fi

if [[ ! -f "$HTML" ]]; then
  echo "Deck HTML not found: $HTML" >&2
  exit 1
fi

DECK_DIR="$(cd "$(dirname "$HTML")" && pwd)"

if grep -q "\\[必填\\]" "$HTML"; then
  echo "Deck contains unresolved [必填] placeholders: $HTML" >&2
  exit 1
fi

if ! grep -q "<title>[^<][^<]*</title>" "$HTML"; then
  echo "Deck is missing a non-empty <title>: $HTML" >&2
  exit 1
fi

if ! grep -q 'class="[^"]*slide' "$HTML"; then
  echo "Deck contains no slide sections: $HTML" >&2
  exit 1
fi

if [[ ! -d "$DECK_DIR/images" ]]; then
  echo "Deck images directory is missing: $DECK_DIR/images" >&2
  exit 1
fi

echo "Basic deck validation passed: $HTML"
