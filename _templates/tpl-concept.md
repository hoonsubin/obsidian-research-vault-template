<%*
// ─────────────────────────────────────────────────────────────────────────────
// CONCEPT / WIKI NOTE  ·  tpl-concept.md
//
// ENGINE: Templater plugin
// Trigger: QuickAdd macro (Ctrl+Shift+W), or Cmd/Ctrl+P → "Templater: Open Insert Template Modal"
// Save as: 007_Wiki/concept-{slug}.md
//
// A concept note is a living definition — how a term is used, debated, and
// refined across the literature. Not a claim (that's a permanent note), but
// the shared vocabulary that claims are built from.
//
// Create one when a term:
//   - appears in 3+ literature notes with enough nuance to track
//   - is defined differently by different authors
//   - you've had to look up or define more than once while reading
// ─────────────────────────────────────────────────────────────────────────────
const term    = await tp.system.prompt("Canonical term (e.g. 'absorptive capacity'):");
const aliases = await tp.system.prompt("Aliases / abbreviations (comma-separated, or leave blank):");
const source  = await tp.system.prompt("First encountered in (citekey, or leave blank):");
const slug    = term
  .toLowerCase()
  .replace(/[^a-z0-9\s-]/g, "")
  .trim()
  .replace(/\s+/g, "-");
await tp.file.move("007_Wiki/concept-" + slug);
const created = tp.date.now("YYYY-MM-DD");
const aliasArr = aliases
  ? aliases.split(",").map(a => `"${a.trim()}"`).join(", ")
  : "";
-%>
---
type: concept
term: "<% term %>"
aliases: [<% aliasArr %>]
created: <% created %>
last-updated: <% created %>
# status: stub | developing | stable
status: stub
first-encountered: "<% source ? `[[${source}]]` : '' %>"
related-concepts: []
tags:
  - concept
  - flashcards/concepts
---

> [!info]- What is a concept note?
> A living definition. Update it every time a new paper shifts your understanding of this term. Link it from literature notes, ideas, and permanent notes — never repeat a definition elsewhere, just link here.

# <% term %>

## Working Definition

> [!faq]- FAQ
> Write the best definition you currently have. One paragraph is enough. It will evolve — that's the point. Date-stamp major revisions in the Log below.


---

## How the Literature Uses This Term

> [!faq]- FAQ
> Different authors often define the same term differently. Note whose definition is dominant, whose is contested, and how usage has shifted over time. Link directly to the citekey: [[cohen1990]].


---

## Debates & Variations

> [!faq]- FAQ
> Is there definitional disagreement? Competing schools? A shift from an early to a later understanding?
> This is where conceptual nuance lives — don't flatten it.


---

## Related Concepts

> [!faq]- FAQ
> Link to other concept notes. Is this a subset of another concept? Does it overlap with or contradict something else?


---

## Where This Concept Appears

```dataview
TABLE authors, year, status
FROM "002_Literature Notes"
WHERE contains(file.outlinks, this.file.link)
SORT year ASC
```

---

## Permanent Notes Built on This Concept

```dataview
LIST
FROM "004_Permanent Notes"
WHERE contains(file.outlinks, this.file.link)
```

---

## Flashcards

> [!tip]- How to add flashcards
> Add 1-2 reversible flashcards so you can recall the definition from both directions.
> Format: `Term ::: Definition` (uses ::: not ::)
> These will appear in your weekly spaced repetition review.

<% term %> ::: [One-sentence working definition]

Key distinction from related concepts ::: [How does this differ from similar ideas?]

---

## Log

> [!faq]- FAQ
> Date-stamp how your understanding of this term has evolved. One line per entry is enough.

- <% created %> — Initial stub
