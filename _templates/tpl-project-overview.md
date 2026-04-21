<%*
// ─────────────────────────────────────────────────────────────────────────────
// PROJECT OVERVIEW  ·  tpl-project-overview.md
//
// ENGINE: Templater plugin
// Trigger: Manual — apply when creating a new project folder.
// Save this file as: 004_Projects/[Project-Name]/_overview.md
//
// The `project-id` is the stable linking key. Literature notes, permanent notes,
// concept notes, and ideas all reference it via their `projects: []` frontmatter.
// Never change it after creation — doing so breaks all Dataview queries.
//
// The `topic` slug drives the cross-layer discovery queries. It must match the
// `topic/` tags used on literature notes, concept notes, ideas, and MOCs.
// Add more topic tags to frontmatter manually after creation if needed.
// ─────────────────────────────────────────────────────────────────────────────
const name     = await tp.system.prompt("Project ID (kebab-case, used in queries — e.g. kms-as-requirement-of-ims):");
const title    = await tp.system.prompt("Full project title:");
const question = await tp.system.prompt("Research question (one sentence):");
const topic    = await tp.system.prompt("Primary topic slug (e.g. knowledge-management):");
const idea     = await tp.system.prompt("Origin idea note filename (leave blank if none):");
const created  = tp.date.now("YYYY-MM-DD");
const folderName = tp.file.folder(true).split("/").pop();
await tp.file.rename(folderName);
-%>
---
type: project
project-id: <% name %>
title: "<% title %>"
created: <% created %>
# status: active | paused | writing | complete
status: active
# output-type: journal-paper | conference-paper | report | thesis-chapter | other
output-type: ""
deadline: ""
venue: ""
origin-idea: "<% idea ? `[[${idea}]]` : '' %>"
tags:
  - project
  - topic/<% topic %>
aliases:
  - <% name %>
---

# <% title %>

## Research Question

> <% question %>

## Working Thesis

> [!faq]- FAQ
> One sentence. Update it as the project develops — don't preserve wrong versions here.


## Contribution Statement

> [!faq]- FAQ
> What does this work add that does not already exist? Be specific about the gap it fills.


---

## Literature

### Key Sources

> [!faq]- FAQ
> Pin the 3–5 papers most central to this project. Link by citekey with a single sentence on why each is essential. Everything else surfaces via Dataview below — don't duplicate it here.


### Linked Literature Notes

```dataview
TABLE authors, year, journal, status
FROM "002_Literature Notes"
WHERE contains(projects, "<% name %>")
SORT year ASC
```

### Potentially Relevant — Not Yet Linked

> [!faq]- FAQ
> Literature notes tagged `topic/<% topic %>` that are not yet associated with this project. Review periodically and add `<% name %>` to their `projects:` field if they belong here.

```dataview
TABLE authors, year, status
FROM "002_Literature Notes"
WHERE contains(tags, "topic/<% topic %>")
AND !contains(projects, "<% name %>")
SORT year DESC
```

---

## Knowledge Layer

### Permanent Notes

```dataview
LIST
FROM "003_Permanent Notes"
WHERE contains(projects, "<% name %>")
SORT file.mtime DESC
```

### Concept Notes

> [!faq]- FAQ
> Concept notes from `007_Wiki` tagged `topic/<% topic %>`. To link a concept to this project, ensure it carries the matching topic tag.

```dataview
TABLE term, status, first-encountered
FROM "007_Wiki"
WHERE contains(tags, "topic/<% topic %>")
SORT status DESC
```

### Related Ideas

> [!faq]- FAQ
> Ideas tagged `topic/<% topic %>`. Seed ideas here may grow into follow-on projects or inform the argument.

```dataview
TABLE status, confidence
FROM "005_Ideas"
WHERE contains(tags, "topic/<% topic %>")
SORT status ASC
```

---

## Argument Structure

> [!faq]- FAQ
> How do the sections of this paper connect? Write this as prose — the logic of the argument, not just a section list. The Canvas file is where you draw the visual map. Keep a link to it below.

### Canvas


---

## Open Questions & Blockers

> [!faq]- FAQ
> Things you are stuck on, need to read more about, or need to resolve before writing. Clear these as you go — don't let them accumulate silently.

-

---

## Decision Log

> [!faq]- FAQ
> Date-stamped record of key decisions: scope changes, methodology pivots, framing shifts. One line per entry.

- <% created %> — Project created