# marcelo-flow — Claude Code plugin

Plan-first software workflow with human checkpoints, packaged as a Claude Code
plugin so it can be installed and versioned across machines instead of copying
loose files.

## What's inside (plugin `feature-flow`)

Commands:

- `/plan <req>` — read-only planning (reads `knowledge/` or `docs/`, waits for approval)
- `/implement` — implement the approved plan, smallest safe change
- `/fix-issue <issue>` — plan + implement a single review issue, no review
- `/feature-flow <req>` — orchestrates the full 7-step flow
- `/summary` — short checklist of what was done

Agents:

- `code-reviewer` — reviews the diff in an isolated context, returns an issue table

## Install (any machine)

This repo is also a plugin **marketplace**. From Claude Code:

```
/plugin marketplace add <git-url-or-local-path-to-this-folder>
/plugin install feature-flow@marcelo-flow
```

To update later: push changes to the repo, then `/plugin update feature-flow`
(or re-run marketplace add for a local path).

## Single source of truth

Edit the commands/agents **here**, in this repo. Once installed, delete the
loose copies under `~/.claude/commands/` and `~/.claude/agents/` so there's only
one authoritative version and no drift.

## Layout

```
.claude-plugin/marketplace.json     <- marketplace manifest
plugins/feature-flow/
  .claude-plugin/plugin.json        <- plugin manifest
  commands/*.md
  agents/code-reviewer.md
```
