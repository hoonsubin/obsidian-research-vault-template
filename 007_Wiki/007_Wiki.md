---
title: 📖 Wiki
tags:
aliases:
last-updated: 2026-03-20
---
# 📖 Wiki

```meta-bind-button
label: "📖 New Wiki"
id: btn-add-wiki-note
style: primary
action:
  type: templaterCreateNote
  templateFile: "_templates/tpl-concept.md"
  folderPath: "007_Wiki"
```

The Wiki is the vault's **living glossary of concepts and terminology**. Every time you encounter a term that recurs across multiple papers — absorptive capacity, ba, dynamic capabilities, tacit knowledge — it deserves a note of its own here. Not a definition copied from a dictionary, but a working record of how the term is used, contested, and refined across the literature you are actually reading.

A concept note is not a permanent note. A permanent note makes a claim in your own voice. A concept note maps the vocabulary other scholars use — tracking who defined it, how different schools use it differently, and how your own understanding has evolved. It is the shared language that your permanent notes and MOCs are written in.

## What belongs here

- Terms that appear in three or more literature notes and carry enough nuance to be worth tracking
- Concepts where definitional disagreement across authors is itself analytically important (e.g. "innovation" means something different in Nonaka versus Tidd)
- Abbreviations or constructs with a specific technical meaning in your field that a general reader would not know
- Any term you have had to look up or define more than once while reading

## What does not belong here

Do not create concept notes for terms that are self-explanatory in context, or for concepts you encountered once in a single paper and do not expect to return to. The Wiki is not an exhaustive glossary of every word in your field — it is a curated record of the vocabulary that matters most to your research. If a term appears only in your literature notes and nowhere else in your thinking, leave it there.

## How a concept note grows

A concept note starts as a stub — a single working definition and a link to the paper where you first encountered the term. As you read more, you return to it: a new author uses the term differently, a second school of thought is worth noting, your own understanding shifts. The `last-updated` frontmatter field records when you last touched it. The `status` field tracks maturity:

- `stub` — initial capture, definition is provisional
- `developing` — multiple literature links, definitional nuance beginning to emerge
- `stable` — the term is well-understood across your reading; definition unlikely to change substantially

A concept note reaches `stable` not when you stop reading about it, but when new papers no longer meaningfully shift how you understand it.

## How the Wiki connects to MOCs and permanent notes

The Wiki and the [[008_MOC|MOC]] folder work in tandem. A MOC is organised around a topic — a domain of inquiry like "knowledge management" or "innovation capability." The Wiki is organised around vocabulary — the individual terms that populate those domains. When you create a MOC, its Key Concepts section pulls automatically from concept notes tagged with the same `topic/` tag. This means a concept note tagged `topic/knowledge-management` will surface in the knowledge management MOC without any manual curation.

[[004_Permanent Notes|Permanent notes]] draw on concept notes rather than redefining terms inline. If a permanent note makes a claim about absorptive capacity, it links to `[[concept-absorptive-capacity]]` rather than explaining the term again. This keeps permanent notes focused on argument, and keeps definitions centralised and updatable.

## Naming convention

Name concept files as `concept-{slug}.md`, where the slug is the canonical term in lowercase with hyphens, for example:

- `concept-absorptive-capacity.md`
- `concept-ba.md`
- `concept-dynamic-capabilities.md`
- `concept-tacit-knowledge.md`

If a term has common abbreviations or alternate spellings, add them to the `aliases` frontmatter field so that links using any variant resolve to the same note.

---

%% Begin Waypoint %%
- [[concept-total-design-methodology]]

%% End Waypoint %%
