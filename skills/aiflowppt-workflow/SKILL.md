---
name: aiflowppt-workflow
description: Create, extend, validate, and preview web PPT decks in the AIFlowPPT project using deck notes, style packs, and local Chrome preview.
---

# AIFlowPPT Workflow

Use this skill when working inside `aiflowppt/` to create or maintain presentation decks.

## Start Here

1. Read `CONTEXT.md`.
2. List available style packs under `styles/`.
3. For an existing deck, read `decks/{deck-slug}/NOTES.md`.
4. For a new deck, run:

```bash
scripts/new-deck.sh {deck-slug} {style-id}
```

Use lowercase kebab-case deck slugs, for example `product-workflow-overview`.

## Required Deck Structure

```text
decks/{deck-slug}/
├── NOTES.md
└── ppt/
    ├── index.html
    └── images/
```

Do not create new deck output under root `ppt/`; that directory is legacy.

## Style Packs

Each deck must declare a style and validator in `NOTES.md`:

```md
## Style

- style-id: guizang-swiss
- validator: guizang-swiss
```

Before generating slides, read:

- `styles/{style-id}/STYLE.md`
- `styles/{style-id}/VALIDATOR.md`
- `styles/{style-id}/PROMPT.md`
- `styles/{style-id}/index.html`

If the requested visual style does not exist yet, create a new style pack before generating the deck:

```text
styles/{style-id}/
├── STYLE.md
├── VALIDATOR.md
├── PROMPT.md
└── index.html
```

When deriving a new style from an existing PPT, follow `references/style-pack-authoring.md`.

## Generation Workflow

1. Clarify audience, purpose, source materials, and constraints.
2. Record decisions in `NOTES.md`.
3. Choose the style pack and page plan before editing HTML.
4. Use `scripts/new-deck.sh` for new decks so `ppt/index.html` is copied from the style pack.
5. Replace the starter template content with the planned deck pages.
6. Put images in `decks/{deck-slug}/ppt/images/`.
7. Update `NOTES.md` with page plan and verification results.

Newly created decks are previewable starter HTML, not completed decks. They may fail validation until starter content is replaced.

## Validation

Run:

```bash
scripts/validate-deck.sh {deck-slug}
```

The validator is selected from `NOTES.md`. A custom deck may use `validator: basic` temporarily, but stable styles should add a dedicated validator script under `scripts/validators/`.

## Preview

Run:

```bash
scripts/open-deck.sh {deck-slug}
```

This opens the deck in the user's local Google Chrome using `chrome-data/` and DevTools port `9222` by default.

Do not download Playwright-managed browsers. Do not create browser profiles under `/private/tmp`.

## Handoff

Before ending a session:

- Ensure `NOTES.md` says what changed.
- Run the declared validator.
- Visually inspect representative slides in local Chrome when HTML changed.
- Mention any unverified visual risk explicitly.
