<%*
// ─────────────────────────────────────────────────────────────────────────────
// IDEA NOTE  ·  tpl-idea.md
//
// ENGINE: Templater plugin
// Trigger: QuickAdd macro, or Cmd/Ctrl+P → "Templater: Open Insert Template Modal"
//
// An idea note is for a hunch, pattern, or question that isn't ready to be a
// project yet. It should be quick to create and easy to return to.
// ─────────────────────────────────────────────────────────────────────────────
const spark = await tp.system.prompt("One sentence — what is the observation or hunch?");
const slug  = spark
  .toLowerCase()
  .replace(/[^a-z0-9\s-]/g, "")
  .trim()
  .replace(/\s+/g, "-")
  .slice(0, 70);
await tp.file.rename("idea-" + slug);
const created = tp.date.now("YYYY-MM-DD");
-%>
---
type: idea
created: <% created %>
last-updated: <% created %>
# status: seed | growing | project-ready | abandoned
status: seed
# confidence: low | medium | high
confidence: low
related-topics: []
related-papers: []
related-ideas: []
tags:
  - idea
---

> [!info]- Info
> An idea note is for a hunch, pattern, or question that isn't ready to be a project yet. It should be quick to create and easy to return to.

# <% spark %>

---

## The Spark
> [!faq]- FAQ
> What triggered this? A paper, a daily note observation, a seminar comment?
> Link to the source.


---

## Why It Might Matter
> [!faq]- FAQ
> If this idea is right, what does it change, enable, or challenge? 
> Even a rough answer here is useful — it tells you why you captured this.


---

## Evidence & Literature So Far
> [!faq]- FAQ
> Papers or permanent notes that support, complicate, or relate to this idea.
> Don't wait for these to be perfect — add a link and a sentence.

---

## Open Questions
> [!faq]- FAQ
> What would you need to know to take this more seriously?
> These become your reading agenda if the idea keeps growing.


---

## Possible Research Question
> [!faq]- FAQ
> If this became a project, what would the central question be?
> Leave blank if too early. Fill in when status → growing.


---

## Log
> [!faq]- FAQ
> Date-stamped updates as the idea develops. Brief is fine.

- <% created %> — Initial capture