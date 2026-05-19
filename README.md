# AIFlowPPT

AIFlowPPT is a workspace pattern for making agent-authored web PPT decks.

It gives humans a simple way to direct an agent:

- create a named deck
- choose a reusable visual style
- generate or edit `ppt/index.html`
- validate the result
- preview it in a local browser
- leave handoff notes for the next session

The output is plain HTML, so each deck can be opened directly in a browser.

## Project Layout

```text
.
├── AGENTS.md
├── CONTEXT.md
├── README.md
├── LICENSE
├── decks/
│   └── {deck-slug}/
│       ├── NOTES.md
│       └── ppt/
│           ├── index.html
│           └── images/
├── styles/
│   └── {style-id}/
│       ├── STYLE.md
│       ├── VALIDATOR.md
│       ├── PROMPT.md
│       ├── index.html
│       └── examples/
├── scripts/
│   ├── new-deck.sh
│   ├── open-deck.sh
│   ├── validate-deck.sh
│   └── validators/
└── skills/
    └── aiflowppt-workflow/
```

## Core Ideas

**Deck**: a single presentation under `decks/{deck-slug}/`.

**Deck Notes**: `NOTES.md`, the handoff file that tells agents the purpose, audience, style, page plan, source materials, and verification status.

**Style Pack**: a reusable style under `styles/{style-id}/`. A usable Style Pack must include:

```text
STYLE.md
VALIDATOR.md
PROMPT.md
index.html
```

`index.html` is a starter HTML skeleton copied into new decks.

**Validator**: a script selected by the deck's `NOTES.md`, used by `scripts/validate-deck.sh`.

## Quick Start

## Prerequisites

Required:

- macOS or Linux shell environment
- Bash
- Node.js, used by the built-in validators
- Google Chrome, used by `scripts/open-deck.sh` for local preview
- An agent that can read/edit files and run shell commands

Optional:

- `guizang-ppt-skill`, only needed if you want the upstream strict Guizang Swiss validator and upstream layout references.
- Playwright or Chrome DevTools automation, only if your agent uses browser automation for screenshots. AIFlowPPT itself does not download Playwright browsers.

For local preview, Chrome data is stored under:

```text
chrome-data/
```

This directory is ignored by Git.

## About Guizang PPT Skill

This project includes a `guizang-swiss` Style Pack derived from `guizang-ppt-skill`, a web PPT skill created and maintained by Guizang. The project-local Style Pack is a copy adapted for AIFlowPPT, not a live mirror of the upstream skill.

What is included locally:

- `styles/guizang-swiss/index.html`: previewable starter template
- `styles/guizang-swiss/examples/reference.html`: copied reference snapshot
- `styles/guizang-swiss/STYLE.md`: style rules
- `styles/guizang-swiss/VALIDATOR.md`: validator expectations
- `styles/guizang-swiss/PROMPT.md`: agent instructions
- `scripts/validators/guizang-swiss.mjs`: lightweight local validator

If you have the upstream skill available, set:

```bash
export GUIZANG_PPT_SKILL_ROOT=/path/to/guizang-ppt-skill
```

Then `scripts/validate-deck.sh` will use the upstream Swiss validator through the wrapper. If this variable is not set, AIFlowPPT uses its local validator.

The upstream canonical project is referenced by the skill as:

```text
https://github.com/op7418/guizang-ppt-skill
```

You do not need the upstream skill to create, preview, or basic-validate decks with the bundled `guizang-swiss` Style Pack.

## Quick Start

Create a new deck:

```bash
scripts/new-deck.sh product-workflow-overview guizang-swiss
```

This creates:

```text
decks/product-workflow-overview/
├── NOTES.md
└── ppt/
    ├── index.html
    └── images/
```

Open it in local Chrome:

```bash
scripts/open-deck.sh product-workflow-overview
```

Validate it:

```bash
scripts/validate-deck.sh product-workflow-overview
```

## Directing An Agent

A good agent request should name the deck, the audience, the style, and the source material.

Example:

```text
Use the aiflowppt workflow.

Create a deck named product-workflow-overview using style guizang-swiss.
Audience: product and engineering reviewers.
Goal: explain the current workflow and the proposed improvement.
Source material: docs/workflow.md and screenshots in ./raw-screenshots/.

Plan the pages in NOTES.md first, then generate ppt/index.html,
run scripts/validate-deck.sh product-workflow-overview,
and preview representative slides in local Chrome.
```

For an existing deck:

```text
Use the aiflowppt workflow.

Continue decks/product-workflow-overview.
Read NOTES.md and the declared Style Pack first.
Tighten slides 3-5, keep the same style-id and validator,
then run validation and update NOTES.md with what changed.
```

For a new custom style:

```text
Use the aiflowppt workflow.

Derive a new Style Pack from decks/reference-deck/ppt/index.html.
Call it evidence-wall.
Create STYLE.md, VALIDATOR.md, PROMPT.md, and a previewable index.html starter.
Use skills/aiflowppt-workflow/references/style-pack-authoring.md.
Then create a sample deck with scripts/new-deck.sh sample-evidence evidence-wall.
```

## Deck Notes Contract

Every deck must include:

```md
## Style

- style-id: guizang-swiss
- validator: guizang-swiss
```

If a custom style does not have a dedicated validator yet, use:

```md
## Style

- style-id: custom-style
- validator: basic
```

## Browser Preview

`scripts/open-deck.sh` uses the user's local Google Chrome and a local project profile:

```text
chrome-data/
```

It does not download Playwright-managed browsers and does not create browser profiles under `/private/tmp`.

Default DevTools port is `9222`. Use another port if needed:

```bash
CHROME_DEBUG_PORT=9223 scripts/open-deck.sh product-workflow-overview
```

## Guizang Swiss Style

This repository includes one starter Style Pack:

```text
styles/guizang-swiss/
```

It is derived from `guizang-ppt-skill` and provides a Swiss-style starter template plus documentation for agents.

The Swiss validator works out of the box with this repository's local checks.

For stricter upstream checks, set:

```bash
export GUIZANG_PPT_SKILL_ROOT=/path/to/guizang-ppt-skill
```

If you do not have that skill available, `scripts/validate-deck.sh` still uses the local Guizang Swiss validator.

## Scripts

Create a deck:

```bash
scripts/new-deck.sh <deck-slug> [style-id] [validator]
```

Validate a deck:

```bash
scripts/validate-deck.sh <deck-slug>
```

Open a deck:

```bash
scripts/open-deck.sh <deck-slug>
```

## What To Commit

Commit:

- `decks/**/NOTES.md`
- `decks/**/ppt/index.html`
- `decks/**/ppt/images/**`
- `styles/**`
- `scripts/**`
- `skills/**`

Do not commit:

- `chrome-data/`
- `tmp/`
- `screenshots/`
- local logs

## License

MIT
