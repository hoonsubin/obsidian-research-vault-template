---
title: 🔧 Reference Materials
type: folder-note
created: 2026-04-21
last-updated: 2026-04-21
tags:
  - folder-note
---

# 🔧 Reference Materials

This folder holds **practical supporting materials** that are useful to your research but not academic sources and not research ideas. These are your toolkit: software documentation, workflow guides, methodology references, web-clipped articles, AI artifacts, and institutional strategies.

Unlike literature notes (which you synthesize) and idea notes (which you develop), reference materials are **lookup documents**. They don't require synthesis or maturation — you add them, organize them, and retrieve them when needed.

---

## Organization by Function

```
004_Reference/
├── Tools/              ← Software documentation, quick references
├── Workflows/          ← Step-by-step processes (git, annotation, handoffs)
├── Strategies/         ← Field/institutional guidance (publishing, funding)
├── Methods/            ← Research methodology guides & best practices
└── Clipper/            ← Web-clipped articles, blog posts, AI artifacts
```

Each subfolder has its own folder note explaining what belongs there.

---

## Three Pathways to Add Materials

### **Pathway 1: Web Clipper (Blog posts, articles, web pages)**

Use Obsidian Web Clipper configured to save to `004_Reference/Clipper/` with this naming convention: `ref-clip-[slugified-title].md`

The clipper template:
```markdown
---
title: {{title}}
type: reference
subtype: clipper
source-url: {{url}}
captured: {{date}}
tags: [clipper, {{suggested-tag}}]
---

# {{title}}

**Source:** {{url}} | **Captured:** {{date}}

## Why I saved this
[Your 1-2 sentence note on why this is relevant to your research]

## Key content
{{content}}

## How I might use this
[One sentence on relevance to current/future work]
```

### **Pathway 2: Inline Tagging in Daily Notes (Simple captures)**

When you encounter something reference-worthy while working, tag it in your daily notes:

```markdown
## 📚 Resources Found

- [[#ref/workflow]] Found better PDF annotation process in Obsidian. Saved to reference.
- [[#ref/tool]] Zotero export flags for bibliography formatting. Added to Tools.
- [[#ref/strategy]] Blog post on conference submission timelines. Clipped.
```

**During weekly review:** Search for `#ref/` and move captured materials to their permanent homes in 004_Reference.

### **Pathway 3: Direct File Creation (When you know exactly what it is)**

When you need to document a tool or workflow you use frequently:
1. Navigate to the relevant subfolder (Tools, Workflows, Methods, Strategies, or Clipper)
2. Create a new note: `ref-[name].md`
3. Use the lightweight format (see below)

---

## Reference Note Format (Ultra-Lightweight)

Reference notes are **not synthesized**. They're organized, searchable, accessible.

**Structure:**
- Frontmatter with `type: reference`, `subtype:`, `source`, and tags
- One sentence on why you saved this
- Organized content (headings, code blocks, lists — whatever's useful)
- Optional "How I use this" note

**Example — Tool reference:**
```markdown
---
title: Pandoc Conversion Quick Reference
type: reference
subtype: tool
tags: [tool/pandoc]
source: https://pandoc.org/
---

# Pandoc Conversion Quick Reference

Quick reference for conversions you actually use (not every possible flag).

## Markdown to DOCX
```bash
pandoc input.md -o output.docx
```

## Markdown to PDF (via LaTeX)
```bash
pandoc input.md -o output.pdf --pdf-engine=xelatex
```

## With bibliography
```bash
pandoc input.md -o output.pdf --citeproc --bibliography refs.bib
```

## Useful flags
- `--number-sections` — auto-number heading hierarchy
- `-H header.tex` — include custom header for LaTeX
- `--toc` — generate table of contents
```

**Example — Workflow reference:**
```markdown
---
title: Obsidian Git Sync Troubleshooting
type: reference
subtype: workflow
tags: [workflow/obsidian, workflow/git]
source: Experience + Obsidian Git plugin docs
---

# Obsidian Git Sync Troubleshooting

## Vault won't pull/push
1. Check internet connection
2. Open Source Control pane (Ctrl+P → "Obsidian Git: Open Source Control View")
3. If "Authentication required": update credentials in settings
4. If merge conflict: resolve in Source Control pane, then commit

## Commits piling up
- Run "Obsidian Git: Commit All" manually (Ctrl+Shift+S)
- Check auto-backup interval in settings (default 30 min)

## Clear cache if confused
- Settings > Obsidian Git > scroll down > "Clear all local changes"
- ⚠️ This is destructive; use only if you're sure
```

---

## Naming Convention

All reference notes start with `ref-`:

- `ref-zotero-plugin-setup.md`
- `ref-obsidian-templater-syntax.md`
- `ref-literature-review-methodology.md`
- `ref-clip-ai-prompt-engineering-guide.md`
- `ref-university-publishing-strategies-2026.md`

This makes them instantly recognizable and easy to search.

---

## Discovery & Navigation

**1. By folder:** Open Tools/, Workflows/, Methods/, Strategies/, or Clipper/ and browse

**2. By tag:** Search `tag:tool/` or `tag:workflow` to find all materials of that type

**3. From project/permanent notes:** Link to a reference from your research:
```markdown
# Permanent Note

The methodology for this approach is detailed in [[ref-survey-design-best-practices]].
```

**4. From daily notes during work:** Quick reference via Ctrl+Shift+O (Omnisearch)

---

## Linking Into The Research

Reference materials are part of your thinking infrastructure. Link to them from permanent notes and projects when they're relevant:

```markdown
# Permanent Note: Literature Review Process

For practical guidance on this process, see [[ref-literature-review-methodology]].

When preparing findings for publication, refer to [[ref-university-publishing-strategy-2026]]
for timeline and procedure.
```

---

## Rules for This Layer

✅ **Do this:**
- Add materials as soon as you find them (don't wait for "the right time")
- Use `ref-` prefix for all filenames
- Tag for discoverability
- Link from research notes when materials are relevant
- Keep materials short and focused (one tool, one workflow, one strategy per note)

❌ **Don't do this:**
- Synthesize or write original thinking (that's for permanent notes)
- Create perfect, exhaustive documentation (quick & useful beats complete)
- Mix multiple unrelated materials in one note (split them)
- Store PDFs here (link to them in `_attachments/` instead)
- Leave materials unsorted (put them in the right subfolder immediately)

---

## Weekly Review: Processing Captured Materials

During your weekly review, check your daily notes for `#ref/` tags:

```markdown
For each tag:
1. Open the material or note where you captured it
2. Decide which subfolder it belongs in
3. Create the reference note or move the clip
4. Tag it appropriately
5. Delete the tag from daily notes
```

**Time:** ~5 minutes per week if you're capturing as you go

---

## What Goes Where

### **Tools/** — Software documentation, quick references
- Command flags and syntax cheat sheets
- Setup guides (one-time reference)
- Keyboard shortcuts and hotkeys
- API documentation excerpts
- Troubleshooting guides

**Examples:**
- `ref-zotero-plugin-setup.md`
- `ref-pandoc-conversion-flags.md`
- `ref-obsidian-linter-rules.md`

### **Workflows/** — Step-by-step processes
- How-to guides (git sync, PDF annotation, research handoffs)
- Standard operating procedures
- Recurring process checklists
- Integration guides

**Examples:**
- `ref-obsidian-git-sync-workflow.md`
- `ref-pdf-annotation-to-notes.md`
- `ref-zotero-to-latex-handoff.md`

### **Strategies/** — Institutional and field guidance
- Publishing timelines and procedures
- Funding landscapes and application strategies
- Institutional policies
- Conference submission processes
- Career development resources

**Examples:**
- `ref-university-publishing-strategy-2026.md`
- `ref-conference-submission-timeline.md`
- `ref-graduate-funding-landscape.md`

### **Methods/** — Research methodology guides
- Qualitative/quantitative design approaches
- Survey design best practices
- Sampling strategies
- Interview protocols
- Analysis frameworks

**Examples:**
- `ref-mixed-methods-design.md`
- `ref-qualitative-coding-approach.md`
- `ref-thematic-analysis-process.md`

### **Clipper/** — Web clips, blog posts, AI artifacts
- Blog posts and articles you clipped
- AI conversation outputs relevant to research
- Tutorial transcripts
- Curated threads or discussions
- Anything not fitting other categories

**Examples:**
- `ref-clip-ai-prompt-engineering-guide.md`
- `ref-clip-knowledge-management-best-practices.md`
- `ref-clip-obsidian-workflow-blog.md`

---

## The Difference From Inbox

| | Inbox | 004_Reference |
|---|---|---|
| **Purpose** | Temporary triage for ambiguous captures | Permanent home for organized reference materials |
| **Processing** | Weekly review → decide where it belongs | Immediate filing to appropriate subfolder |
| **Lifespan** | Temporary; things move out after review | Permanent; materials stay and get reused |
| **Organization** | Unorganized; waiting for decision | Organized by function; easy to navigate |
| **Usage** | Decide if it's relevant | Retrieve when needed for research/writing |

**Rule of thumb:** If you know it's a reference material → it goes straight to 004_Reference. If you're unsure what it is → it goes to Inbox for weekly triage.

---

## Getting Started

1. Create empty subfolders (Tools, Workflows, Strategies, Methods, Clipper)
   - Or Obsidian will create them automatically when you create the first file in each
2. Configure web clipper to save to `004_Reference/Clipper/`
3. Start capturing: use web clipper for blog posts/articles, create files for tools/workflows you document
4. During first weekly review: look for patterns in what you're capturing, create initial reference notes
5. Build the library incrementally as you encounter new tools, workflows, strategies, and resources

---

%% Begin Waypoint %%
- **[[Clipper|📑 Clipper]]**
- **[[Methods|🔬 Methods]]**
- **[[Strategies|📊 Strategies]]**
- **[[Tools|🛠 Tools]]**
- **[[Workflows|⚙️ Workflows]]**

%% End Waypoint %%
