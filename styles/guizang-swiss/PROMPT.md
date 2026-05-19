# Prompt: Generate a Guizang Swiss Presentation Deck

Use this prompt guidance when another agent needs to create or extend a **Presentation Deck** using the `guizang-swiss` style.

This style is derived from `guizang-ppt-skill`, created and maintained upstream by Guizang. In AIFlowPPT it is a project-local Style Pack, not a live upstream mirror.

## Agent Instructions

You are creating a single-file HTML web PPT in the Guizang Swiss style.

Before editing:

1. Read `CONTEXT.md`.
2. Read the target deck's `NOTES.md`, if it exists.
3. Read `styles/guizang-swiss/STYLE.md`.
4. Read `styles/guizang-swiss/VALIDATOR.md`.
5. If `GUIZANG_PPT_SKILL_ROOT` is configured, read the upstream skill files needed for selected layouts:
   - `$GUIZANG_PPT_SKILL_ROOT/SKILL.md`
   - `$GUIZANG_PPT_SKILL_ROOT/references/swiss-layout-lock.md`
   - `$GUIZANG_PPT_SKILL_ROOT/references/layouts-swiss.md`
   - `$GUIZANG_PPT_SKILL_ROOT/references/themes-swiss.md`
6. If the upstream skill is unavailable, use this Style Pack's starter and reference example as the local source of truth.

Generation rules:

- Select a deck slug before creating files.
- Create the deck with `scripts/new-deck.sh {deck-slug} guizang-swiss`; this copies `styles/guizang-swiss/index.html` to `decks/{deck-slug}/ppt/index.html`.
- Put images under `decks/{deck-slug}/ppt/images/`.
- Maintain `decks/{deck-slug}/NOTES.md` as a handoff document.
- Record `style-id: guizang-swiss` and `validator: guizang-swiss` in `NOTES.md`.
- Plan pages as `page -> data-layout -> purpose -> image slot`.
- Use at least six different layout IDs for a 7-8 page deck.
- Replace the starter template slides and placeholders with planned deck pages before validation. Do not invent Swiss body layouts.
- Do not use Playwright-downloaded browsers; use local Chrome with `chrome-data/`.

Before handoff:

1. Run `scripts/validate-deck.sh {deck-slug}` if present.
2. Otherwise run the upstream Swiss validator directly.
3. Open the deck in local Chrome and visually inspect representative slides.
4. Update `NOTES.md` with verification results and any known issues.
