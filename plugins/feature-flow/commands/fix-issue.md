---
description: Resolve a single review issue — plan then implement, no code review
argument-hint: <issue description>
---

# Fix one issue (plan -> implement, no review)

Issue to resolve: **$ARGUMENTS**

The small reusable unit. Two steps, nothing more:

1. **Plan** — run `/plan` for this single issue. Its definition is the
   authority; do not re-derive what `/plan` does here.
2. **Implement** — once I approve, run `/implement`, then validate.

No code review here — reviews happen at the flow level. End with a one-line note
of what changed.
