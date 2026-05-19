#!/usr/bin/env bash
set -euo pipefail

HTML="${1:-}"

if [[ -z "$HTML" ]]; then
  echo "Usage: scripts/validators/guizang-swiss.sh <deck-html>" >&2
  exit 2
fi

"$(dirname "${BASH_SOURCE[0]}")/basic.sh" "$HTML"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

if [[ -n "${GUIZANG_PPT_SKILL_ROOT:-}" ]]; then
  SKILL_ROOT="$GUIZANG_PPT_SKILL_ROOT"
elif [[ -d "$PROJECT_ROOT/vendor/guizang-ppt-skill" ]]; then
  SKILL_ROOT="$PROJECT_ROOT/vendor/guizang-ppt-skill"
else
  node "$SCRIPT_DIR/guizang-swiss.mjs" "$HTML"
  exit 0
fi

VALIDATOR="$SKILL_ROOT/scripts/validate-swiss-deck.mjs"

if [[ ! -f "$VALIDATOR" ]]; then
  echo "Guizang Swiss validator not found: $VALIDATOR" >&2
  exit 1
fi

node "$VALIDATOR" "$HTML"
