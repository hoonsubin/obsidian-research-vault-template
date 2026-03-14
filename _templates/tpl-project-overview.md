<%*
// ─────────────────────────────────────────────────────────────────────────────
// PROJECT OVERVIEW  ·  tpl-project-overview.md
//
// ENGINE: Templater plugin
// Trigger: Manual — apply when creating a new project folder.
// Save this file as: 004 Projects/[Project-Name]/_overview.md
//
// The `project-id` field is the key that literature notes and permanent notes
// use in their `project:` frontmatter to link back here. Keep it stable —
// changing it later will break all Dataview queries for this project.
// ─────────────────────────────────────────────────────────────────────────────
const name = await tp.system.prompt("Project name (short, no spaces — used as ID):");
const title = await tp.system.prompt("Full project title:");
const question = await tp.system.prompt("Research question (one sentence):");
const created = tp.date.now("YYYY-MM-DD");
await tp.file.rename("_overview");
-%>
---
type: project
project-id: <% name %>
title: "<% title %>"
created: <% created %>
# status: active | paused | writing | complete
status: active
# priority: 1 | 2 | 3  (1 = most active)
priority: 1
# output-type: journal-paper | conference-paper | report | thesis-chapter | other
output-type:
deadline: <% created %>
# venue: target journal or conference
venue:
tags:
  - project
---

# <% title %>

## Research Question
> <% question %>

## Working Thesis / Hypothesis
> [!faq]- FAQ
> One sentence. It will change — update it as the project develops, don't preserve wrong versions.


## Contribution Statement
> [!faq]- FAQ
> What will this work add that does not already exist? Be specific.


---

## Literature

### Core Papers
> [!faq]- FAQ
> Papers that define the problem space or directly compare to your approach


### Methods & Background
> [!faq]- FAQ
> Papers you draw methodological or conceptual tools from


### Dataview — All linked literature notes

```dataview
TABLE authors, year, journal, status
FROM "002_Literature Notes"
WHERE project = "<% name %>"
SORT year ASC
```

---

## Permanent Notes in Use

```dataview
LIST
FROM "003_Permanent Notes"
WHERE contains(projects, "<% name %>")
SORT file.mtime DESC
```

---

## Argument Structure
> [!faq]- FAQ
> How do the sections of this paper connect? Revise this as the logic clarifies.
> Keep it as prose — the Canvas file is where you draw the visual map.


### Paper Outline

- [ ] Introduction
- [ ] Background / Related Work
- [ ] Methodology
- [ ] Results / Analysis
- [ ] Discussion
- [ ] Conclusion

### Canvas
> [!faq]- FAQ
> Link your Canvas logic map here once created


---

## LaTeX
> [!faq]- FAQ
> Path to the main .tex file for this project

**File:** `~/research/projects/<% name %>/main.tex`
**Bib source:** `~/research/library.bib`

---

## Open Questions & Blockers
> [!faq]- FAQ
> Things you are stuck on, need to read more about, or need to resolve before writing

- 

---

## Decision Log
> [!faq]- FAQ
> Date-stamped record of key decisions: scope changes, methodology pivots, framing shifts

- <% created %> — Project created