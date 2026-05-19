# Guizang Swiss Style

## Identity

- style-id: `guizang-swiss`
- style-name: Guizang PPT Skill / Swiss International
- source skill: `guizang-ppt-skill`
- upstream author: Guizang
- upstream canonical project: `https://github.com/op7418/guizang-ppt-skill`
- upstream template: `$GUIZANG_PPT_SKILL_ROOT/assets/template-swiss.html`
- local style template: `styles/guizang-swiss/index.html`
- reference example: `styles/guizang-swiss/examples/reference.html`

## Use When

This Style Pack is a project-owned AIFlowPPT copy derived from the global `guizang-ppt-skill`, created and maintained upstream by Guizang. It may be revised for deck production without automatically tracking upstream changes.

Use this style for decks that explain technical systems, workflows, product operations, data summaries, or structured comparisons.

Do not use this style for image-heavy human-interest stories or freeform editorial decks; those are better suited to magazine-style templates.

## Visual Rules

- Use one accent color for the entire deck. Default: IKB / Klein Blue.
- Use sans-serif typography throughout.
- Keep large titles light-weight; larger text should generally be thinner.
- Use straight edges, pure color blocks, and hairline separators.
- Avoid gradients, shadows, decorative rounded cards, and mixed accent colors.
- Use Lucide icons when icons are needed.

## Layout Rules

- Use the registered Swiss layouts from `guizang-ppt-skill`.
- Every slide must declare `data-layout`, using `S01`-`S22` or explicit approved cover/closing IDs.
- Do not invent unregistered body layouts unless the deck explicitly declares an experimental style.
- Use `S22` for single image hero pages.
- Use `S15` or `S16` adaptations for multi-image grids.
- Keep top page titles on the left content axis unless using a statement or split layout.

## Image Rules

- Use standard image slots and ratios, especially `21:9`, `16:10`, and `16:9`.
- Put deck images under the deck's `ppt/images/` directory.
- Name images with page number and semantic English label, for example `03-dashboard.png`.
- Do not create image containers that collide with the bottom navigation area.

## Motion Rules

- Prefer semantic animation recipes from the template.
- Do not use the same generic fade animation on every page.
- Preserve low-power mode behavior.

## Delivery Rules

- The deck output is a single HTML file at `decks/{deck-slug}/ppt/index.html`.
- New decks are initialized by copying `styles/guizang-swiss/index.html` to `decks/{deck-slug}/ppt/index.html`.
- The local style template is a one-page previewable starter, not a complete example deck.
- Use `styles/guizang-swiss/examples/reference.html` when an agent needs a fuller reference. It is a copied snapshot, not a live mirror of any deck.
- Upstream `guizang-ppt-skill` changes should be adopted only through an explicit style maintenance update.
- Run the associated validator before handing off.
- Also perform browser visual review for representative slides.
