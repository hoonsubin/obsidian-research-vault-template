---
title: 🔬 Projects
tags:
aliases:
---
# 🔬 Projects

Projects are **active research commitments with an intended output**. A project has a defined research question, a body of literature it is drawing from, and an endpoint — a paper, a report, a thesis chapter, a conference submission. Projects are how you organise the vault's knowledge toward a specific goal.

This folder holds a maximum of three active projects at any one time. This is a deliberate constraint. More than three active projects is not productivity — it is fragmentation. If you find yourself wanting a fourth, one of the existing three needs to be paused or archived first.

## Structure of a project folder

Each project lives in its own subfolder:

```
004 Projects/
└── Project-Alpha/
    ├── _overview.md       ← the project's home base (use tpl-project-overview or folder notes)
    ├── outline.md         ← evolving structure of the paper or report
    ├── notes.md           ← working scratchpad, synthesis in progress
    └── canvas/
        └── logic-map.canvas   ← visual reasoning map
```

The `_overview.md` file is the project's dashboard. It contains the research question, working thesis, a Dataview-generated bibliography of all linked literature notes, and the status of the project. Open this file when you return to a project after time away — it should tell you exactly where you left off.

## Project statuses

Set the `status` field in each project's `_overview.md` frontmatter:

- `active` — currently being worked on
- `paused` — intentionally set aside, will resume
- `writing` — research phase complete, now writing the paper in LaTeX
- `complete` — submitted or published; move to [[007_Archive|Archive]] after this

## Linking literature and permanent notes to a project

Do not copy content into project notes. Instead, link to it:

- In a literature note's frontmatter, add `project: Project-Alpha` to associate it
- In a permanent note's frontmatter, add `projects: [Project-Alpha]`
- Dataview queries in the project overview will automatically surface all linked material

This keeps the project notes lean and the actual knowledge in the right layer — permanent notes remain reusable across projects, and literature notes remain the single record of each paper.

## Canvas files

Each project should have at least one Canvas file in its `canvas/` subfolder. Use it to map the logical structure of your argument: which claims depend on which evidence, where the gaps are, how the sections of the paper connect to each other. The Canvas is your drafting surface; the LaTeX document is where you write once the logic is settled.

## The relationship between Projects and Ideas

An [[005_Ideas|Idea]] graduates into a Project when it has a clear research question, enough supporting literature, and your commitment to follow it through to an output. When promoting an idea, move its note to this folder, apply the project template, and link back to the original idea note as the origin record.

---

%% Begin Waypoint %%


%% End Waypoint %%
