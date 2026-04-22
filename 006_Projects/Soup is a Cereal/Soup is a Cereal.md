---
type: project
project-id: soup-is-a-cerieal
title: "Soup is a Cereal"
created: 2026-04-22
last-updated: 2026-04-22
status: active
output-type: ""
deadline: ""
venue: ""
origin-idea: ""
tags:
  - project
  - topic/
aliases:
  - soup-is-a-cerieal
---

```table-of-contents
```

# Soup is a Cereal

## Research Question

> Why do people think cereal is a soup, but never consider that soup might be cereal.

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
WHERE contains(projects, "soup-is-a-cerieal")
SORT year ASC
```

### Potentially Relevant — Not Yet Linked

> [!faq]- How to use
> Literature notes tagged `topic/` not yet associated with this project.
> Add `soup-is-a-cerieal` to their `projects:` field to move them to Linked above.

```dataview
TABLE authors, year, status
FROM "002_Literature Notes"
WHERE contains(tags, "topic/")
AND !contains(projects, "soup-is-a-cerieal")
SORT year DESC
```

---

## Knowledge Layer

### Permanent Notes

```dataview
LIST
FROM "004_Permanent Notes"
WHERE contains(projects, "soup-is-a-cerieal")
SORT file.mtime DESC
```

### Concept Notes

> [!faq]- How to use
> Concept notes from `007_Wiki` tagged `topic/`. Tag a concept note with the matching topic slug to surface it here automatically.

```dataview
TABLE term, status, first-encountered
FROM "007_Wiki"
WHERE contains(tags, "topic/")
SORT status DESC
```

### Related Ideas

> [!faq]- How to use
> Ideas tagged `topic/`. Seed ideas here may grow into follow-on projects or inform the argument.

```dataview
TABLE status, confidence
FROM "003_Ideas"
WHERE contains(tags, "topic/")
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

- 2026-04-22 — Project created
