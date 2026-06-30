---
description: Full feature flow — plan, implement, review, iterate issues, final review, summary
argument-hint: <requirement>
---

# Feature flow (orchestrator)

Requirement: **$ARGUMENTS**

Drive my standard end-to-end flow from the main loop, so you **can and must stop
to ask me** at real decisions — use multiple-choice questions and plan approvals
as the checkpoints. Never silently pick between viable options.

**Track these 7 steps as a task list (TaskCreate)** and update status as you go,
so progress stays visible and durable.

1. **Plan** — run `/plan` for the requirement above. Wait for my approval.

2. **Implement** — once approved, run `/implement`.

3. **Review** — dispatch the **code-reviewer subagent** (Agent tool,
   `subagent_type: code-reviewer`) over the diff, so the review runs in its own
   context window. Show me its issue table **as-is** — do not reformat it. If
   there are zero issues, say so and skip to step 6.

4. **Confirm scope** — show the table and **ask me which issues to fix**
   (default: all real ones; let me deselect false positives or defer some).

5. **Iterate** — for each selected issue, run `/fix-issue`, one at a time,
   pausing for approval on each plan. Keep a running tally of what is done.

6. **Final review** — dispatch the code-reviewer subagent again to confirm the
   issues are resolved and nothing regressed. If new significant issues appear,
   tell me and ask whether to loop back to step 5. Optionally run `/verify` to
   exercise the app.

7. **Summary** — finish with `/summary`.

Throughout: smallest safe changes, follow existing conventions, report failures
honestly, and stop to ask rather than assume.
