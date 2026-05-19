# AIFlowPPT Agent Guide

AIFlowPPT is a reusable project for creating and maintaining agent-authored web PPT decks.

## Required Reading

Before changing a deck or style:

1. Read `CONTEXT.md`.
2. Read `skills/aiflowppt-workflow/SKILL.md`.
3. For an existing deck, read `decks/{deck-slug}/NOTES.md`.
4. For a styled deck, read the deck's declared Style Pack under `styles/{style-id}/`.

## Decks

New decks must use:

```text
decks/{deck-slug}/
├── NOTES.md
└── ppt/
    ├── index.html
    └── images/
```

Create a deck with:

```bash
scripts/new-deck.sh {deck-slug} {style-id}
```

Do not create new deck output under root `ppt/`; it is a legacy directory with a README only.

## Style Packs

Every deck must declare:

```md
## Style

- style-id: {style-id}
- validator: {validator}
```

Before generating or editing a styled deck, read:

- `styles/{style-id}/STYLE.md`
- `styles/{style-id}/VALIDATOR.md`
- `styles/{style-id}/PROMPT.md`

If the requested style does not exist, create a Style Pack first. For deriving a style from an existing PPT, follow `skills/aiflowppt-workflow/references/style-pack-authoring.md`.

Every usable Style Pack must include `styles/{style-id}/index.html`. `scripts/new-deck.sh` copies that template into the new deck's `ppt/index.html`. This file should be a previewable starter template; put full examples under `styles/{style-id}/examples/`.

Do not treat a Style Pack as ready if it only has documentation. It must include an HTML starter skeleton that agents can use to produce a deck.

New decks may fail validation until the copied starter template is replaced with real deck content.

## Scripts

Use only AIFlowPPT workspace scripts here:

- `scripts/new-deck.sh {deck-slug} {style-id}`: create deck skeleton
- `scripts/validate-deck.sh {deck-slug}`: run the deck's declared validator
- `scripts/open-deck.sh {deck-slug}`: open local Chrome preview

Do not put unrelated product build/test/start/deploy commands in this project.

## Browser Preview

Use the user's local Google Chrome with this workspace profile:

```text
chrome-data/
```

Do not download Playwright-managed browsers. Do not create browser profiles under `/private/tmp`.

## Handoff

Before finishing deck work:

- update the deck's `NOTES.md`
- run `scripts/validate-deck.sh {deck-slug}`
- visually inspect representative slides in local Chrome when HTML changed
- report any unverified visual risk
