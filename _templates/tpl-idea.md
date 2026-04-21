<%*
// ─────────────────────────────────────────────────────────────────────────────
// IDEA NOTE  ·  tpl-idea.md
//
// ENGINE: Templater plugin
// Trigger: QuickAdd macro, or Cmd/Ctrl+P → "Templater: Open Insert Template Modal"
//
// An idea note is PROMOTED from inline tags (#idea/emerging, #idea/questions) 
// in daily and literature notes when a pattern repeats across 2+ sources.
// It should be quick to create and easy to return to.
// ─────────────────────────────────────────────────────────────────────────────
const spark = await tp.system.prompt("One sentence — what is the core observation or question? (This should be the recurring theme you noticed across multiple notes)");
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
status: seed
confidence: low
projects: []
related-concepts: []
tags:
  - idea
  - type/idea
  - flashcards/ideas
---

> [!info]- What is this?
> This idea was **promoted from inline tags** (`#idea/emerging` or `#idea/questions`) 
> in your daily and literature notes because the same observation recurred across 
> multiple sources. Status will evolve: seed → growing → project-ready as evidence accumulates.

# <% spark %>

---

## Sources of This Idea

Where did you first tag this? Link the daily/literature notes where `#idea/emerging` or `#idea/questions` captured this theme.

> [!faq]- How to fill this
> Paste links to the 2+ notes where you tagged this observation. 
> This shows the "clustering" that triggered promotion to a formal idea note.

- [[2026-04-XX]] (daily note, #idea/emerging)
- [[citekey]] (literature note, #idea/questions)

---

## The Core Observation

Flesh out the spark: What exactly did you notice? Why did it repeat across sources?

> [!faq]- Fill in when
> **Seed stage:** Keep it rough; just expand the spark
> **Growing stage:** Refine once you have supporting evidence
> 
> Don't aim for perfect prose. Aim for clarity.


---

## Why It Might Matter

If this idea is right, what does it change, enable, or challenge? What research question might it open?

> [!faq]- Fill in when
> **Seed stage:** Optional; just a hunch is fine
> **Growing stage:** Should become clearer as evidence accumulates


---

## Evidence & Literature So Far

Papers, permanent notes, wiki concepts, or other ideas that support, complicate, or relate to this observation.

> [!faq]- How to build this
> - Start with the literature notes already mentioned in "Sources of This Idea" above
> - As you read more papers, add relevant links here with a 1-2 sentence note on how they support/challenge the idea
> - Don't wait for perfection — add links incrementally


### Supporting literature
- [[citekey]] — brief note on how this supports the idea

### Complicating or alternative views
- [[citekey]] — brief note on how this challenges or complicates the idea

---

## Open Questions

What would you need to know to take this more seriously? What gaps do you notice?

> [!faq]- Fill in when
> **Seed stage:** What made you curious? What are you wondering?
> **Growing stage:** What specific evidence would settle a question?
> 
> These become your reading agenda if the idea keeps growing.

- 
- 

---

## Possible Research Question

If this became a project, what would the central question be?

> [!faq]- Fill in when
> **Seed/Growing:** Leave blank if too early
> **Project-ready:** Should be clear once you have evidence and open questions mapped


---

## Status Progression

- **seed** — Just promoted; still forming. Light on evidence. Open questions are primary.
- **growing** — Has supporting literature (3+ papers). Observation is clearer. Reading agenda emerging.
- **project-ready** — Clear research question, body of evidence, capacity to pursue. Ready for `004_Projects/`.
- **abandoned** — No longer viable or interesting. Keep as record; don't delete.

---

## Flashcards

> [!tip]- How to add flashcards
> Add 1-2 flashcards to remember the core observation and key evidence. 
> Format: `Q: question :: A: answer` or use cloze: `==highlight==`
> These will appear in your weekly spaced repetition review.

Central question ::: [One sentence: what are you wondering about?]

Key evidence that supports this idea ::: [What papers or observations point to it being real?]

---

## Log

Date-stamped updates as the idea develops. Brief is fine.

- <% created %> — Promoted from tags (sources: [list a few key ones])