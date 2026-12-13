# Rules

Follow these rule files. Each one is imported below, so it loads with this file.

- Flutter / Dart: @.ai/rules/flutter.md
- GitHub (commits, branches, pushes, pull requests): @.ai/rules/github.md

# Skills: use each only for its marked specialty

Each skill below is used **only** for the job marked next to it. Do not use a skill outside its specialty, even when its own description claims a wider scope.

| Specialty | Skill | Location |
|---|---|---|
| Analyzing my code | `graphify` | `.claude/skills/graphify` |
| Criticizing design (avoid AI slop) | `impeccable` | `.claude/skills/impeccable` |
| In charge of design (Flutter) | `ui-ux-pro-max` | `.claude/skills/ui-ux-pro-max` |
| Asking me questions once, before planning | `grill-with-docs` | `.claude/skills/grill-with-docs` |
| Planning | superpowers plugin | plugin, not in `.claude/skills` |

## Rules

- **graphify**: only for analyzing the code (structure, relationships, architecture questions). Not for design or planning.
- **impeccable**: only for critique and audit of a design (`critique`, `audit`, and similar review commands). It does not create or own the design; ui-ux-pro-max does.
- **ui-ux-pro-max**: owns the design work for the Flutter app (screens, components, color, typography, layout). Always use `--stack flutter`. It does not do design critique; impeccable reviews the result.
- **grill-with-docs**: only to question me **one time, before planning**. Ask one round of questions, then stop and move to planning; do not keep grilling round after round. `grilling` and `domain-modeling` are installed only because grill-with-docs calls them; do not use them on their own.
- **superpowers**: the planning skills (brainstorming, writing-plans, and so on) come from the superpowers plugin. Use them for planning, after the grill-with-docs round.
