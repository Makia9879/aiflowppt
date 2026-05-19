#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SLUG="${1:-}"

if [[ -z "$SLUG" ]]; then
  echo "Usage: scripts/validate-deck.sh <deck-slug>" >&2
  exit 2
fi

DECK_DIR="$ROOT_DIR/decks/$SLUG"
NOTES="$DECK_DIR/NOTES.md"
HTML="$DECK_DIR/ppt/index.html"

if [[ ! -f "$NOTES" ]]; then
  echo "Deck notes not found: $NOTES" >&2
  exit 1
fi

if [[ ! -f "$HTML" ]]; then
  echo "Deck HTML not found: $HTML" >&2
  exit 1
fi

STYLE_ID="$(awk -F': ' '/^- style-id: /{print $2; exit}' "$NOTES" | tr -d '\r' | xargs)"
VALIDATOR="$(awk -F': ' '/^- validator: /{print $2; exit}' "$NOTES" | tr -d '\r' | xargs)"

if [[ -z "$STYLE_ID" ]]; then
  echo "Deck notes must declare '- style-id: ...' in ## Style: $NOTES" >&2
  exit 1
fi

if [[ -z "$VALIDATOR" ]]; then
  echo "Deck notes must declare '- validator: ...' in ## Style: $NOTES" >&2
  exit 1
fi

VALIDATOR_SCRIPT="$ROOT_DIR/scripts/validators/$VALIDATOR.sh"

if [[ ! -x "$VALIDATOR_SCRIPT" ]]; then
  echo "Validator not found or not executable: $VALIDATOR_SCRIPT" >&2
  exit 1
fi

echo "Deck: $SLUG"
echo "Style ID: $STYLE_ID"
echo "Validator: $VALIDATOR"
"$VALIDATOR_SCRIPT" "$HTML"
