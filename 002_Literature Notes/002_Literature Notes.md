---
title: Literature Notes
tags:
aliases:
last-updated: 2026-04-21
---

# 📚 Literature Notes

```meta-bind-button
label: "📚 New Literature Note"
id: btn-add-lit-note
style: primary
action:
  type: command
  command: "obsidian-zotero-desktop-connector:zdc-exp-Literature Note"
```

Literature Notes are the vault's **interface with Zotero**. Every paper you read and annotate in Zotero gets exactly one corresponding note here, named by its Better BibTeX citekey. The note is not a summary you write from memory — it is a structured import of your Zotero annotations, extended with your own synthesis in designated sections.

The citekey naming convention (`vaswani2017attention.md`, `zhang2023survey.md`) is intentional and must be kept consistent. It is what allows Dataview queries across projects to find the right notes, and what creates a direct one-to-one relationship between a note here and a record in Zotero and in your `library.bib` LaTeX bibliography.

## What belongs here

- One note per paper, created via **Zotero Integration: Create Literature Note**
- All colour-coded highlights from your Zotero annotations, imported automatically
- Your typed annotation comments (`NOTE:`, `Q:`, `LINK:` prefixes), imported automatically
- Your own synthesis written in the designated sections: Summary, Key Arguments, Methodology, Findings, Limitations, Connections, Questions

## What does not belong here

Do not create literature notes by hand for papers you have not actually added to Zotero. If you want to reference a paper you haven't read yet, add it to Zotero first. Do not write long personal essays in a literature note — those belong in [[004_Permanent Notes|Permanent Notes]], linked back here as evidence.

## The relationship between Literature Notes and Permanent Notes

A literature note is **source-bound**: it lives and dies with that one paper. A permanent note is **idea-bound**: it can draw on many papers as evidence. When reading a literature note, ask yourself: _is there a claim here that would be useful to think about independently of this specific paper?_ If yes, extract it as a permanent note and link back to this literature note as the source.

## Statuses

Use the `status` frontmatter field to track your processing stage:

- `unread` — imported from Zotero but not yet read in full
- `annotated` — highlights and comments are in Zotero, note has been imported
- `processed` — synthesis sections are filled in, connections have been made
- `needs-revisit` — something here requires follow-up reading or re-evaluation

## Linking to projects

Fill in the `project:` frontmatter field to associate a literature note with one of your active research projects. This is what makes Dataview project bibliographies work automatically.

---

![[002_Literature Notes/_overview.base|_overview]]


%% Begin Waypoint %%
- [[_overview.base|_overview]]

%% End Waypoint %%
