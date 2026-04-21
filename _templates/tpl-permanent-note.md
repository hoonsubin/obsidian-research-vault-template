<%*
const title = await tp.system.prompt("State the claim (full sentence):");
await tp.file.rename(
  title
    .toLowerCase()
    .replace(/[^a-z0-9\s-]/g, "")
    .trim()
    .replace(/\s+/g, "-")
    .slice(0, 80)
);
const created = tp.date.now("YYYY-MM-DD");
-%>
---
type: permanent-note
created: <% created %>
last-updated: <% created %>
status: emerging
confidence: developing
sources: []
projects: []
related-concepts: []
origin-idea: 
tags:
  - permanent-note
  - type/permanent-note
  - flashcards/permanent-notes
aliases: []

---

> [!info]- What is this?
> A permanent note is an **atomic claim extracted from a mature idea note**.
> It should be self-contained, written in your own words, and defensible on its own.
> 
> Filename = the claim itself. Good: "standardization-assumes-knowledge-can-be-formalized.md"
> Bad: "knowledge-note.md" or "my-thoughts.md"

# <% title %>

---

## Extracted From

This permanent note was synthesized from a maturing idea that accumulated evidence and clarity over time.

> [!faq]- How to fill
> Link the idea note this came from. This shows the journey from initial observation 
> to synthesized claim. If synthesized from multiple ideas, link them all.

**Originating idea:** [[005_Ideas/idea-slug]]

---

## The Claim

Elaborate this in 1–3 paragraphs. Write as if explaining to a knowledgeable colleague who hasn't read the same papers.

> [!faq]- How to write
> Assume the reader understands the domain but hasn't read your specific sources.
> Use full prose (no bullet points). Explain the "why" — not just the claim itself.

<% title %>

---

## Evidence & Support

Literature notes and other permanent notes that back this claim. Be specific about how each supports it.

> [!faq]- How to build
> You inherited some evidence from the idea note; add to it here.
> - Strong support: papers that directly argue this
> - Complicating: papers that add nuance or challenge aspects
> - Related: papers that don't support the claim but inform its context
>
> **Citation convention (important for LaTeX/pandoc export):**
> - Use `[@citekey]` for **citations** — this is what pandoc and Pandoc Reference List render.
> - Use `[[citekey]]` for **navigation** — links to your literature note in Obsidian.
> - In citation context (here), use `[@citekey]`. You can add `[[citekey]]` after it if you want a clickable link too.
> - Example: `[@vaswani2017attention] [[vaswani2017attention]] — showed attention is all you need`

### Direct support
- [@citekey] — what it contributes to this claim

### Nuance & complications
- [@citekey] — how this complicates or refines the claim

### Related concepts
- [[concept-slug]] — related but distinct idea

---

## Counterarguments & Tensions

What would a skeptic say? What evidence cuts against this claim?

> [!faq]- Why keep this
> Counterarguments aren't weakness — they're honesty. A permanent note with 
> unaddressed objections is brittle. This section forces you to think harder.

- **Objection:** [What would challenge this?]
  **Response:** [How does the evidence hold up?]

---

## Status & Confidence

- **Status:** emerging → stable → foundational
  - `emerging` — freshly extracted from idea; still integrating evidence
  - `stable` — well-supported; used in projects; thinking feels settled
  - `foundational` — central to your thinking; heavily linked; appears in output

- **Confidence:** speculative / developing / established
  - Use to mark how firm the claim feels on a scale of certainty

---

## Related Notes

Notes that extend, refine, or complicate this claim without fully supporting or refuting it.

> [!faq]- How to use
> Distinguish "evidence" (supports the claim) from "related" (adjacent thinking).
> A related note might sit alongside this one, creating texture rather than proof.

- [[other-permanent-note]] — [how it relates]

---

## Where This Gets Used

Projects, MOCs, sections of writing, or arguments that draw on this claim.

> [!faq]- Track adoption
> As this claim gets cited in projects or papers, record it here.
> High adoption is a signal that it's foundational thinking.

- [[004_Projects/project-slug]] — [what aspect of the project relies on this]
- [[006_MOC/MOC - Topic]] — [context in which this appears]

---

## Flashcards

> [!tip]- How to add flashcards
> Add 1-3 flashcards for quick recall of this claim. Format: `Q: question :: A: answer`
> Keep them short and atomic. These will appear in your weekly spaced repetition review.

Q: <% title %>? :: A: [Your 1-sentence answer]

Q: Why does this matter? :: A: [Practical implication or significance]
