# Guizang Skill Workflow

## Purpose

This **Presentation Deck** introduces the recommended workflow for using `guizang-ppt-skill`.

## Audience

Agents or humans who will create presentation decks in **AIFlowPPT**.

## Style

- style-id: guizang-swiss
- validator: guizang-swiss
- source skill: `guizang-ppt-skill`
- visual style: Swiss international style
- theme: IKB / Klein Blue
- Output: single-file HTML deck at `ppt/index.html`

## Page Plan

1. Cover: "先定结构 / 再做页面"
2. Workflow map
3. Briefing gate
4. Template decision
5. Production loop
6. Quality gate
7. Preview and iterate
8. Closing takeaways

## Verification

Run from `aiflowppt/`:

```bash
GUIZANG_PPT_SKILL_ROOT=/path/to/guizang-ppt-skill scripts/validate-deck.sh guizang-skill-workflow
```

Expected result:

```text
Swiss deck validation passed: 8 slide(s).
```
