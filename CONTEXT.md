# AIFlowPPT

AIFlowPPT is a reusable workspace for creating, previewing, validating, and maintaining agent-authored web PPT decks. It exists so humans can direct agents with stable deck structure, reusable style packs, starter HTML templates, and validation scripts instead of relying on one-off slide files.

## Language

**AIFlowPPT Project**:
The repository that contains deck collections, style packs, scripts, and agent guidance for producing web PPTs.
_Avoid_: frontend app, one-off PPT folder

**Presentation Deck**:
A single-file HTML web PPT created for humans to read or present.
_Avoid_: website, report, slide app

**Deck Collection**:
The set of named **Presentation Decks** maintained under **AIFlowPPT**.
_Avoid_: single deck, root PPT

**Deck Slug**:
The kebab-case English identifier for a named **Presentation Deck**.
_Avoid_: Chinese folder name, date-only folder name

**Deck Notes**:
The handoff document for a **Presentation Deck**, containing audience, style choice, theme, source materials, page plan, and open tasks.
_Avoid_: scratch notes, random README

**Workspace Script**:
A script under `scripts/` that creates, opens, validates, or cleans local assets for **Presentation Decks**.
_Avoid_: product build script, deployment script

**Preview Profile**:
The Chrome user-data directory at `chrome-data/` used for local deck preview and agent visual checks.
_Avoid_: /private/tmp profile, Playwright downloaded browser profile

**Style Pack**:
A reusable style definition for generating and validating **Presentation Decks** with a specific visual and layout system.
_Avoid_: theme, template only, prompt only

**Upstream Skill**:
A global or external agent skill used as a source of style guidance, templates, or workflow rules when creating an **AIFlowPPT** **Style Pack**.
_Avoid_: live dependency, mirrored style pack

**Style ID**:
The stable kebab-case identifier for a **Style Pack**.
_Avoid_: display name, visual nickname

**Validator**:
The automated checker associated with a **Style Pack** or **Presentation Deck**.
_Avoid_: visual review, style definition

## Relationships

- **AIFlowPPT Project** contains a **Deck Collection**.
- A **Deck Collection** contains one or more named **Presentation Decks**.
- A **Presentation Deck** lives at `decks/{deck-slug}/ppt/index.html`.
- A **Presentation Deck** has **Deck Notes** at `decks/{deck-slug}/NOTES.md`.
- A **Workspace Script** operates on **AIFlowPPT** decks and local preview state only.
- The `open-deck.sh` **Workspace Script** opens a **Presentation Deck** in the user's local Google Chrome with the **Preview Profile**.
- The default Chrome DevTools debugging port for **AIFlowPPT** preview is `9222`.
- A **Style Pack** lives at `styles/{style-id}/`.
- A **Style Pack** defines deck-generation guidance in `STYLE.md`, automated-check expectations in `VALIDATOR.md`, agent instructions in `PROMPT.md`, and a starter template in `index.html`.
- A usable **Style Pack** must provide `styles/{style-id}/index.html`.
- A **Style Pack** may be derived from an **Upstream Skill**, but it is a project-owned copy once stored under `styles/`.
- A **Validator** implements the automatable parts of a **Style Pack**'s `VALIDATOR.md`.
- A **Presentation Deck** records both its **Style ID** and **Validator** in **Deck Notes**.

## Example dialogue

> **Human:** "Can you make a new deck in this project?"
> **Agent:** "Yes. I will create a named **Presentation Deck**, choose a **Style Pack**, update its **Deck Notes**, generate `ppt/index.html`, run the declared **Validator**, and preview representative slides."

## Flagged ambiguities

- The root `ppt/` directory was initially created as a single deck output. Resolved: **AIFlowPPT** supports a **Deck Collection**, with named deck directories for new work.
- New deck directories should use `decks/{deck-slug}/ppt/index.html` plus `decks/{deck-slug}/NOTES.md`; the root `ppt/` directory is legacy/default output, not the pattern for new work.
- `scripts/` is for **Workspace Scripts** only. Product build/test/start/deploy commands belong outside this project.
- Deck preview uses the user's local Google Chrome and **Preview Profile** at `chrome-data/`; agents should not download Playwright-managed browsers or create preview profiles under `/private/tmp`.
- Custom deck styles are captured as **Style Packs**. A **Style ID** records the design system; a **Validator** records the automated checking implementation. They normally share a name but may differ.
- **Deck Notes** must include a `## Style` section with `style-id` and `validator` fields.
- Creating a new **Presentation Deck** from a **Style Pack** copies `styles/{style-id}/index.html` to `decks/{deck-slug}/ppt/index.html`, so new decks start as previewable HTML files.
- Style Pack examples under `styles/{style-id}/examples/` are copied snapshots, not live links to decks.
- A **Style Pack** is not considered usable until its starter `index.html` exists, because agents need a concrete HTML skeleton to complete deck production.
- Global or external skills are used as upstream style sources when creating or revising a **Style Pack**; decks depend on the project-local **Style Pack**, not on a live upstream mirror.
