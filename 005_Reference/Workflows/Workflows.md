---
title: ⚙️ Workflows
type: folder-note
created: 2026-04-21
last-updated: 2026-04-21
tags:
  - folder-note
---

# ⚙️ Workflows

Step-by-step processes, standard operating procedures, recurring workflows, and how-to guides that you execute regularly or want to remember.

## What Goes Here

- **How-to guides** — step-by-step instructions for complex tasks (PDF annotation, git sync, research handoffs)
- **Standard operating procedures** — repeatable processes you want to document
- **Integration guides** — how to connect tools together (e.g., Zotero → Obsidian → LaTeX)
- **Troubleshooting workflows** — decision trees for resolving common problems
- **Checklists** — pre-flight checklists for recurring tasks (submission, publication, project kickoff)

## What Doesn't Belong Here

Don't store tool documentation (that's Tools/). Don't store methodology frameworks (that's Methods/). Store **the specific process you execute**, not the theory behind it.

## Naming Convention

`ref-[process-name]-[description].md`

Examples:
- `ref-obsidian-git-sync-workflow.md`
- `ref-pdf-annotation-to-literature-note.md`
- `ref-research-to-latex-handoff.md`
- `ref-weekly-review-checklist.md`

## Format Example

```markdown
---
title: Obsidian Git Sync Workflow
type: reference
subtype: workflow
tags: [workflow/obsidian, workflow/git, process]
source: Experience + Obsidian Git plugin docs
---

# Obsidian Git Sync: Complete Workflow

## Before you start
- Ensure Obsidian is closed on other devices
- Check internet connection

## Daily sync (automatic)
- Obsidian Git runs every 30 min (default)
- Changes auto-commit and push
- No action needed

## If sync fails
1. Open Source Control pane: Ctrl+P → "Obsidian Git: Open Source Control View"
2. Check for merge conflicts (red X)
3. If conflict: resolve in Source Control, then commit
4. If auth error: update credentials in settings
5. Retry: Ctrl+Shift+S

## After switching devices
1. Pull latest: Ctrl+P → "Obsidian Git: Pull"
2. Wait for sync to complete
3. Reload vault if needed

## Nuclear option (if truly confused)
- ⚠️ WARNING: This deletes local unsaved changes
- Ctrl+P → "Obsidian Git: Clear all local changes"
- Then pull: Ctrl+Shift+S
```

---

%% Begin Waypoint %%
- [[ref-pandoc-export-workflow]]

%% End Waypoint %%
