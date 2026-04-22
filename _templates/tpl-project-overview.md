<%*
// ─────────────────────────────────────────────────────────────────────────────
// PROJECT OVERVIEW  ·  tpl-project-overview.md
//
// ENGINE: Templater plugin
// Trigger: 🚀 button in daily note  —OR—  Ctrl+Shift+P (QuickAdd)
//
// What this template does automatically:
//   1. Prompts for project details (title, ID, question, topic, origin idea)
//   2. Creates 006_Projects/[title]/  as a new folder
//   3. Moves this note into that folder and names it to match → folder note
//
// The result is a folder note at:  006_Projects/[title]/[title].md
// The Folder Notes plugin makes the folder name clickable to open it.
//
// RULES:
//   • project-id  — stable kebab-case slug used in ALL Dataview queries.
//                   Set once, never change — changing it breaks every linked note.
//   • topic slug  — must match the topic/ tags on literature, concept, and idea
//                   notes you want surfaced in this project's queries.
//                   Add more topic/ tags to frontmatter manually after creation.
// ─────────────────────────────────────────────────────────────────────────────

const title    = await tp.system.prompt("Project title (becomes the folder and file name):");
const name     = await tp.system.prompt("Project ID (kebab-case, used in all queries — e.g. kms-as-requirement-of-ims):");
const question = await tp.system.prompt("Research question (one sentence):");
const topic    = await tp.system.prompt("Primary topic slug (e.g. knowledge-management):");
const idea     = await tp.system.prompt("Origin idea note filename (leave blank if none):");
const created  = tp.date.now("YYYY-MM-DD");

// ── Create the project folder, then move this note into it ───────────────────
const folderPath = "006_Projects/" + title;
const notePath   = folderPath + "/" + title;   // tp.file.move takes path without extension

try {
  await app.vault.createFolder(folderPath);
} catch (e) {
  // Folder already exists — safe to continue; move will still place the note correctly
}

await tp.file.move(notePath);
// ─────────────────────────────────────────────────────────────────────────────
-%>
---
type: project
project-id: <% name %>
title: "<% title %>"
created: <% created %>
last-updated: <% created %>
status: active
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

```table-of-contents
```

# <% title %>

## Research Question

> <% question %>

---

## Working Thesis

> [!faq]- How to write
> One sentence that captures your current best answer to the research question.
> Update it as the project develops — don't preserve wrong versions here.


---

## Contribution Statement

> [!faq]- How to write
> What does this work add that does not already exist? Be specific about the gap it fills.
> Good: "A clause-by-clause demonstration that X structurally requires Y, which neither standard specifies."
> Bad: "This paper contributes to the literature on X."


---

## Literature

### Key Sources

> [!faq]- How to use
> Pin the 3–5 papers most central to this project. Use `[@citekey]` to cite them and `[[citekey]]` to link to your notes. One sentence on why each is essential. Everything else surfaces via Dataview below.


### Linked Literature Notes

```dataview
TABLE authors, year, journal, status
FROM "002_Literature Notes"
WHERE contains(projects, "<% name %>")
SORT year ASC
```

### Potentially Relevant — Not Yet Linked

> [!faq]- How to use
> Literature notes tagged `topic/<% topic %>` not yet associated with this project.
> Add `<% name %>` to their `projects:` field to move them to Linked above.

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
FROM "004_Permanent Notes"
WHERE contains(projects, "<% name %>")
SORT file.mtime DESC
```

### Concept Notes

> [!faq]- How to use
> Concept notes from `007_Wiki` tagged `topic/<% topic %>`. Tag a concept note with the matching topic slug to surface it here automatically.

```dataview
TABLE term, status, first-encountered
FROM "007_Wiki"
WHERE contains(tags, "topic/<% topic %>")
SORT status DESC
```

### Related Ideas

> [!faq]- How to use
> Ideas tagged `topic/<% topic %>`. Seed ideas here may grow into follow-on projects or inform the argument.

```dataview
TABLE status, confidence
FROM "003_Ideas"
WHERE contains(tags, "topic/<% topic %>")
SORT status ASC
```

---

## Argument Structure

> [!faq]- How to write
> Write this as prose — the logic of the argument, not a section list. How do the sections connect? What does each one need to establish for the next to work? Update this as the argument clarifies.
> The Canvas below is for visual mapping. Keep both in sync.

### Canvas

> [!faq]- How to create
> Create a Canvas file inside this project folder: right-click the folder → New canvas.
> Then embed it here with `![[filename.canvas]]`


---

## Open Questions & Blockers

> [!faq]- How to use
> Things you are stuck on, need to read more about, or must resolve before writing.
> Clear these as you go — don't let them accumulate silently.

- #idea/questions
- #idea/emerging 

---

## Decision Log

> [!faq]- How to use
> Date-stamped record of key decisions: scope changes, methodology pivots, framing shifts.
> One line per entry. Oldest at the bottom, newest at top.

- <% created %> — Project created
