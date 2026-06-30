---
description: Implement the approved plan with the smallest safe change
argument-hint: [optional notes]
---

# Implement the approved plan

Implement **only** the plan that was just approved. Optional extra notes: $ARGUMENTS

Rules:

- Make the **smallest safe change** that satisfies the plan. Stay within the
  files listed in the plan; if you must touch a file outside it, stop and tell
  me why first.
- Follow the existing patterns and conventions identified in the plan.
- Do not introduce new abstractions or refactor unrelated code.
- If you hit an ambiguity or a genuine fork mid-way, **stop and ask me** with a
  multiple-choice question rather than guessing.
- Validate the change (run the plan's tests / manual checks, or `/verify` to
  exercise the app) and report the result honestly — if something fails, show
  the output.
- End with a one-line statement of what changed and whether validation passed.
