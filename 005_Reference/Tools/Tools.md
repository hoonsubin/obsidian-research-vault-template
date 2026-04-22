---
title: 🛠 Tools
type: folder-note
created: 2026-04-21
last-updated: 2026-04-21
tags:
  - folder-note
---

# 🛠 Tools

Software documentation, command references, keyboard shortcuts, setup guides, and troubleshooting for tools you use frequently.

## What Goes Here

- **Software quick references** — commands, flags, syntax you actually use (not comprehensive docs)
- **Setup guides** — one-time configuration for new tools
- **Keyboard shortcuts & hotkeys** — for software you use daily
- **Troubleshooting guides** — common problems and solutions
- **API documentation excerpts** — relevant endpoints or parameters
- **Plugin documentation** — setup and usage notes for Obsidian/Zotero/other plugins

## What Doesn't Belong Here

Don't store entire manuals or exhaustive documentation. Store **what you need to reference frequently**. If you rarely use something, link to the official docs instead.

## Naming Convention

`ref-[toolname]-[what-it-is].md`

Examples:
- `ref-zotero-plugin-setup.md`
- `ref-pandoc-conversion-flags.md`
- `ref-obsidian-templater-syntax.md`

## Organization

Organize by tool name. If a tool has many reference notes, create a subfolder:

```
Tools/
├── Zotero/
│   ├── ref-zotero-plugin-setup.md
│   ├── ref-zotero-keyboard-shortcuts.md
│   └── ref-zotero-export-formats.md
├── Obsidian/
│   ├── ref-obsidian-templater-syntax.md
│   └── ref-obsidian-dataview-queries.md
├── Pandoc/
│   └── ref-pandoc-conversion-flags.md
└── LaTeX/
    └── ref-latex-common-packages.md
```

## Format Example

```markdown
---
title: Zotero Plugin Setup
type: reference
subtype: tool
tags: [tool/zotero, setup, plugins]
source: https://github.com/[plugin-url]
---

# Zotero Plugin Installation

## Quick steps
1. Download .xpi file
2. Tools > Add-ons > Settings > Install Add-on From File
3. Restart Zotero

## Recommended plugins
- Better BibTeX (mandatory)
- Linter for Zotero
- [others...]

## Troubleshooting
If plugin won't load:
- [step 1]
- [step 2]
```

---

%% Begin Waypoint %%
- [[ref-pandoc-academic-guide|Pandoc Markdown for Academic Writing: A Comprehensive Syntax Guide]]

%% End Waypoint %%
