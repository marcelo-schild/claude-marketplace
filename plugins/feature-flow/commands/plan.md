---
description: Generate a precise implementation plan from a requirement (read-only; reads local docs, waits for approval)
argument-hint: <requirement>
allowed-tools: Read, Grep, Glob, Bash(git status:*), Bash(git diff:*), Bash(git log:*)
---

# Implementation plan

Requirement: **$ARGUMENTS**

Produce a short but precise implementation plan. Goal: **maximize correctness,
minimize unnecessary changes**.

This command runs with **read-only tools** — you have no Edit/Write access, so
you cannot modify code here even by accident. Just present the plan and wait.
For heavy codebase exploration you may dispatch an **Explore** subagent to keep
this context clean, then synthesize the plan yourself.

## 0. Read project documentation first

- Look for a `knowledge/` folder at the repo root; if absent, use `docs/`; if
  neither exists, say so explicitly and continue from the codebase only.
- Read only what is relevant (architecture, domain rules, conventions, ADRs).
  Cite what informs the plan — do not dump file contents back to me.

## 1. Understand the task

- Restate the requested change in your own words.
- State the expected behavior after the change.
- State explicitly what must **not** change.

## 2. Inspect the existing codebase

- Find the relevant files, components, services, models, tests, and config.
- Briefly explain how the current implementation works.
- Note existing patterns or conventions that should be followed.

## 3. Define the implementation plan

- List the **exact files** you expect to modify (and any new files).
- For each, explain the change and why it is needed.
- Prefer the smallest safe change. No unrelated rewrites. No new abstractions
  unless clearly necessary.

## 4. Risks and edge cases

- Side effects, edge cases to handle, and anything ambiguous or missing.

## 5. Validation plan

- How you will verify; which tests to run; if none exist, a minimal manual
  checklist; optionally one or two tests worth adding.

## Rules

- If something is unclear with distinct viable options, **ask me a
  multiple-choice question**; otherwise state your assumptions explicitly.
- Keep the plan concise but complete.
- **Wait for my approval before any implementation.**
