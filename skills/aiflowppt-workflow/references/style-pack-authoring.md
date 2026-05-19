# Style Pack Authoring

Use this guide when asked to derive a reusable **Style Pack** from an existing PPT file, screenshots, or a one-off deck.

## Inputs

Collect the minimum viable input before writing style docs:

- reference deck HTML path, screenshots, or both
- intended reuse scope
- target audience
- whether this is a one-off visual treatment or a reusable deck system
- whether generated decks must be validated automatically

If the reference is in this workspace, inspect the HTML before asking questions. If screenshots are available, use them to verify visual rules that code alone cannot prove.

## Output

Create:

```text
styles/{style-id}/
├── STYLE.md
├── VALIDATOR.md
├── PROMPT.md
├── index.html
└── examples/
    └── reference.html
```

Only create `scripts/validators/{style-id}.sh` when the validation rules are stable and meaningfully automatable.

Every usable Style Pack must include `index.html`, a starter deck template that `scripts/new-deck.sh` can copy into `decks/{deck-slug}/ppt/index.html`.

`index.html` must be a previewable starter template, not a full example deck. Put fuller examples under `examples/`.

Examples are copied snapshots. Do not symlink them to live decks and do not assume they update when a deck changes.

A Style Pack is not usable with `scripts/new-deck.sh` until `index.html` exists. The purpose of a Style Pack is to give agents a concrete HTML skeleton they can use to finish a deck, not just prose guidance.

## Verifying A Style Pack

Do not add a separate style-check script unless the workflow becomes repetitive. To verify that a Style Pack is usable, create a temporary deck and run the normal deck validator:

```bash
scripts/new-deck.sh tmp-style-check {style-id}
scripts/validate-deck.sh tmp-style-check
rm -rf decks/tmp-style-check
```

This checks the same path future agents will use.

## Style ID

Choose a lowercase kebab-case `style-id`.

Good:

- `guizang-swiss`
- `product-workflow-dark`
- `evidence-wall`

Avoid:

- Chinese folder names
- date-only names
- vague names like `new-style` or `ppt-style`

## Questions To Resolve

Ask one question at a time when the answer cannot be inferred from the reference deck.

1. Is this style meant for one deck or reusable across a **Deck Collection**?
2. What topic shape is it optimized for: workflow, evidence, product demo, system architecture, training, or executive summary?
3. What must remain stable: template, color system, layout registry, animation language, image treatment, or all of them?
4. Are agents allowed to invent new layouts, or must they use registered layouts only?
5. Which visual properties are hard rules versus preferences?
6. Which checks can be automated, and which require manual visual review?

## STYLE.md Requirements

Define:

- identity: `style-id`, display name, source reference
- intended use and non-use cases
- typography rules
- color rules
- layout rules
- image and screenshot rules
- motion rules
- banned patterns
- delivery rules
- starter template expectations

Do not describe implementation details unless future agents need them to preserve the style.

## VALIDATOR.md Requirements

Separate three levels:

- required automated failures
- optional automated warnings
- manual visual checks

Keep the validator honest. Do not claim a visual rule is automatically validated unless the script actually checks it.

## PROMPT.md Requirements

Write instructions for an agent creating a new deck in this style:

- what context files to read
- what source files or references to inspect
- how to plan pages
- how to handle images
- how to update `NOTES.md`
- what validation and preview steps to run
- how to replace starter template content without breaking the style

## When To Add A Validator Script

Create `scripts/validators/{style-id}.sh` only when all are true:

- the style will be reused
- the rules are stable
- at least three meaningful checks can be automated
- the script can fail clearly with actionable messages

If not, use `validator: basic` in `NOTES.md` and keep the rules in `VALIDATOR.md`.

## Binding A Deck To A Style Pack

Every deck using the style must include:

```md
## Style

- style-id: {style-id}
- validator: {validator}
```

If a custom style has no dedicated script yet:

```md
## Style

- style-id: {style-id}
- validator: basic
```
