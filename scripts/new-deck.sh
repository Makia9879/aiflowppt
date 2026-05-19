#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SLUG="${1:-}"
STYLE_ID="${2:-guizang-swiss}"
VALIDATOR="${3:-$STYLE_ID}"

if [[ -z "$SLUG" ]]; then
  echo "Usage: scripts/new-deck.sh <deck-slug> [style-id] [validator]" >&2
  exit 2
fi

if [[ ! "$SLUG" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "Deck slug must be kebab-case lowercase ASCII: $SLUG" >&2
  exit 1
fi

STYLE_DIR="$ROOT_DIR/styles/$STYLE_ID"
if [[ ! -d "$STYLE_DIR" ]]; then
  echo "Style pack not found: $STYLE_DIR" >&2
  echo "Use validator 'basic' for temporary custom styles only after creating the style pack docs." >&2
  exit 1
fi

STYLE_TEMPLATE="$STYLE_DIR/index.html"
if [[ ! -f "$STYLE_TEMPLATE" ]]; then
  echo "Style template not found: $STYLE_TEMPLATE" >&2
  echo "Every usable style pack must provide index.html." >&2
  exit 1
fi

VALIDATOR_SCRIPT="$ROOT_DIR/scripts/validators/$VALIDATOR.sh"
if [[ ! -x "$VALIDATOR_SCRIPT" ]]; then
  echo "Validator not found or not executable: $VALIDATOR_SCRIPT" >&2
  exit 1
fi

DECK_DIR="$ROOT_DIR/decks/$SLUG"
NOTES="$DECK_DIR/NOTES.md"

if [[ -e "$DECK_DIR" ]]; then
  echo "Deck already exists: $DECK_DIR" >&2
  exit 1
fi

TITLE="$(printf '%s' "$SLUG" | awk -F- '{for(i=1;i<=NF;i++){printf "%s%s", toupper(substr($i,1,1)) substr($i,2), (i<NF ? " " : "")}}')"

mkdir -p "$DECK_DIR/ppt/images"
cp "$STYLE_TEMPLATE" "$DECK_DIR/ppt/index.html"

cat > "$NOTES" <<EOF
# $TITLE

## Purpose

TODO

## Audience

TODO

## Style

- style-id: $STYLE_ID
- validator: $VALIDATOR

## Source Materials

TODO

## Page Plan

TODO

## Verification

TODO
EOF

echo "Created deck: $DECK_DIR"
echo "Created HTML: $DECK_DIR/ppt/index.html"
echo "Next: read $NOTES and styles/$STYLE_ID/PROMPT.md"
