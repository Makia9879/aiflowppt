# Guizang Swiss Validator

## Identity

- validator: `guizang-swiss`
- style-id: `guizang-swiss`
- upstream source: `guizang-ppt-skill`
- upstream canonical project: `https://github.com/op7418/guizang-ppt-skill`

## Implementation

By default this project uses its local lightweight Swiss validator:

```bash
scripts/validate-deck.sh <deck-slug>
```

If `GUIZANG_PPT_SKILL_ROOT` points to a `guizang-ppt-skill` checkout, the wrapper uses the upstream strict validator instead.

## Required Automated Checks

The validator must fail when:

- no slide sections are found
- a slide is missing `data-layout`
- `data-layout` is not registered for Swiss locked mode
- experimental image layouts are used without explicit opt-in
- a body-page title is centered when the layout expects left-axis title alignment
- visible SVG text is used
- local images are missing `data-image-slot`
- S22 does not use `data-image-slot="s22-hero-21x9"`
- S22 photo positioning uses `top center`

## Additional Basic Checks

Any wrapper script should also check:

- the deck HTML exists
- no `[必填]` placeholders remain
- `ppt/images/` exists for the deck, even if empty

## Manual Checks

Automated validation does not replace visual review. Agents should open the deck in local Chrome and inspect representative pages for:

- title fit
- bottom navigation clearance
- image crop quality
- visual rhythm across slides
- animation reveal correctness
