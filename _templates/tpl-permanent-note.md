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
-%>
---
type: permanent-note
created: <% tp.date.now("YYYY-MM-DD") %>
# confidence: speculative | developing | established
confidence: speculative
sources: []
projects: []
contradicts: []
tags:
  - permanent-note
aliases: []

---

> [!info]- Info
> Write the filename as the claim itself — in full.
> Good:  "attention-scales-better-than-rnns-on-long-sequences.md"
> Bad:   "attention-note.md" or "transformer-stuff.md"

# <% title %>

> [!faq]- FAQ
> Elaborate the claim in 1–3 paragraphs. Write as if explaining to a knowledgeable colleague who hasn't read the same papers. No bullet points here — full prose.

## Evidence & Support

> [!faq]- FAQ
> Link to literature notes or other permanent notes that back this up.
> Be specific: what in that source supports this claim?

## Counterarguments & Tensions

> [!faq]- FAQ
> What would a sceptic say? What evidence cuts against this?
> Leave this section visible even when the claim feels solid — it keeps you honest.

## Related Notes

> [!faq]- FAQ
> Notes that extend, refine, or sit alongside this one without fully supporting it.

## Where This Gets Used

> [!faq]- FAQ
> Projects, MOCs, or sections of a paper draft that draw on this claim
