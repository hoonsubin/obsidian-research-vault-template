---
title: 🔬 Projects
tags:
aliases:
last-updated: 2026-04-21
---

# 🔬 Projects

Projects are **active research commitments with an intended output**. A project has a defined research question, a body of literature it is drawing from, and an endpoint — a paper, a report, a thesis chapter, a conference submission. Projects are how you organise the vault's accumulated knowledge toward a specific goal.

This folder holds a maximum of three active projects at any one time. This is a deliberate constraint. More than three active projects is not productivity — it is fragmentation. If you find yourself wanting a fourth, one of the existing three needs to be paused or archived first.

## Structure of a project folder

Each project lives in its own subfolder with two files:

```
006_Projects/
└── Project-Alpha/
    ├── _overview.md          ← the only file you need to open; the project's dashboard
    ├── outline.md            ← the evolving paper structure (section headings, argument flow)
    └── Project-Alpha.canvas  ← visual logic map of the argument
```

`_overview.md` is the project's home base. It is generated from `tpl-project-overview` and contains the research question, working thesis, contribution statement, argument structure, and live Dataview queries across all knowledge layers. Open it when you return to a project after time away — it should tell you exactly where you left off and what you haven't yet linked.

`outline.md` is a separate document for developing the paper's structure — section headings, sub-arguments, notes on what goes where. Keep it out of `_overview.md` so the dashboard stays clean. Create it manually when you are ready to begin structuring the output.

## How projects pull from the vault

Projects do not contain knowledge — they aggregate it. The modular flow works like this:

Literature notes, concept notes, and ideas are each tagged with `topic/` slugs (e.g. `topic/knowledge-management`) as part of their normal creation workflow. When a project declares the same topic tag in its frontmatter, the Dataview queries in `_overview.md` surface all matching notes automatically — without any manual linking.

For notes you want to explicitly associate with a project (not just topically related), add the `project-id` to their `projects: []` frontmatter array. This is the mechanism for the "Linked Literature Notes" and "Permanent Notes" queries, which show only notes you have intentionally committed to the project. The "Potentially Relevant — Not Yet Linked" query shows everything tagged to the topic that has not yet been explicitly linked, giving you a standing discovery view.

The result: literature notes, concept notes, permanent notes, and ideas all flow into the project overview automatically as you build them. You do not need to return to `_overview.md` to manually curate lists.

## Project statuses

Set the `status` field in each project's `_overview.md` frontmatter:

- `active` — currently being worked on
- `paused` — intentionally set aside, will resume
- `writing` — research phase complete, now drafting the output
- `complete` — submitted or published; move the folder to [[999_Archive|Archive]] after this

## Graduating an idea into a project

An [[003_Ideas|Idea]] graduates into a project when it has a clear research question, enough supporting literature, and your commitment to follow it through to an output. When promoting an idea:

1. Create a new subfolder under `004_Projects/`
2. Apply `tpl-project-overview` — enter the idea's filename in the `origin-idea` prompt to preserve the lineage
3. Tag the project with the same `topic/` slugs the idea uses — the Dataview queries will then immediately surface all related literature and concept notes
4. Update the idea note's `status` to `project-ready` and keep it as a record

---

%% Begin Waypoint %%
- **[[Soup is a Cereal|Soup is a Cereal]]**

%% End Waypoint %%
