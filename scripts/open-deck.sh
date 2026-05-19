#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SLUG="${1:-}"
PORT="${CHROME_DEBUG_PORT:-9222}"
CHROME_APP="${CHROME_APP:-Google Chrome}"
PROFILE_DIR="$ROOT_DIR/chrome-data"

if [[ -z "$SLUG" ]]; then
  echo "Usage: scripts/open-deck.sh <deck-slug>" >&2
  exit 2
fi

DECK_HTML="$ROOT_DIR/decks/$SLUG/ppt/index.html"

if [[ ! -f "$DECK_HTML" ]]; then
  echo "Deck not found: $DECK_HTML" >&2
  exit 1
fi

if lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Chrome debug port $PORT is already in use." >&2
  echo "Use another port, for example:" >&2
  echo "  CHROME_DEBUG_PORT=9223 scripts/open-deck.sh $SLUG" >&2
  exit 1
fi

mkdir -p "$PROFILE_DIR"

open -na "$CHROME_APP" --args \
  --remote-debugging-port="$PORT" \
  --user-data-dir="$PROFILE_DIR" \
  --disable-first-run-ui \
  --no-first-run \
  "file://$DECK_HTML"

echo "Opened $DECK_HTML"
echo "Chrome profile: $PROFILE_DIR"
echo "DevTools port: $PORT"
