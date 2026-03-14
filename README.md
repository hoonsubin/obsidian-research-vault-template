---
tags:
    - guide
---

# Research Vault Template

This is a highly opinionated Obsidian template Vault optimized for academic research and knowledge management.

---

## 1. Vault Philosophy

This vault is organized around a strict separation of layers.
Each layer has a single job and feeds into the next.

```
[Zotero] ──── source of truth for papers and annotations
    │
    ▼
[002_Literature Notes] ──── one note per paper, imported from Zotero
    │
    ▼
[003_Permanent Notes] ──── atomic ideas distilled from literature
    │
    ▼
[005_Ideas] ──── patterns across literature, not yet committed
    │
    ▼
[004_Projects] ──── active research with an output and deadline
    │
    ▼
[006_MOC] ──── navigation layer, topic indexes
    │
    ▼
[LaTeX / Overleaf] ──── final paper output
```

**Core rules:**
- Zotero owns all PDFs and annotations. Obsidian never stores raw PDFs.
- Literature notes are generated, not hand-written. The template does the scaffolding.
- Permanent notes are written from memory, not copy-pasted from literature notes.
- Projects are commitments. Maximum three active at any time.
- MOCs are navigation, not storage. They contain queries and curated links, not original content.
- The Inbox is a temporary buffer. Nothing stays there past a weekly review.

## 2. Folder Structure

```
vault/
├── _attachments/          ← All images and exported figures (managed by Obsidian)
├── _templates/            ← Templater templates — see Section 4
├── 000_Inbox/             ← Unprocessed captures. Process weekly.
├── 001_Daily Notes/       ← Daily research journal, auto-created by Templater
├── 002_Literature Notes/  ← One note per paper, imported via Zotero Integration
├── 003_Permanent Notes/   ← Atomic, evergreen ideas written in your own words
├── 004_Projects/          ← Active research projects (max 3). Completed → 007_Archive
├── 005_Ideas/             ← Research hunches not yet ready to be projects
├── 006_MOC/               ← Maps of Content — topic navigation and indexes
├── 007_Archive/           ← Completed projects and abandoned ideas
└── README.md              ← This file
```

Each folder contains a folder note (same name as the folder) that explains the
purpose, rules, and usage of that folder. Open the folder note before creating
content in an unfamiliar folder.

### Waypoint

The **Waypoint** plugin automatically maintains a table of contents inside each
folder note. When you create or delete a note in a folder, Waypoint updates the
folder note's index block. Do not manually edit the content between
`%% Begin Waypoint %%` and `%% End Waypoint %%` — it will be overwritten.

## 3. Installed Plugins & Their Roles

### Zotero Plugins

Since Zotero does not allow plugin syncs, they will be manually stored here for cross-device installations. Only one plugin is mandatory, and the rest are for quality of life.

| Plugin                    | Description                                                                                                                                                                                                                                                                                                                                    | Source                                                         | File                                                   |
| ------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------------------ |
| Attachment Scanner        | Plugin designed to scan attachments and add tags to items with no, missing, or duplicate attachments                                                                                                                                                                                                                                           | https://github.com/SciImage/zotero-attachment-scanner.git      | [[attachmentscanner@changlab.um.edu.mo.xpi\|xpi file]] |
| Better BibTex for Zotero  | Plugin for [Zotero](https://www.zotero.org) and (in principle) [Juris-M](https://juris-m.github.io) that makes it easier to manage bibliographic data, especially for people authoring documents using text-based toolchains (e.g. based on [LaTeX](https://www.latex-project.org) / [Markdown](https://www.markdownguide.org)). **Mandatory** | https://github.com/retorquere/zotero-better-bibtex.git         | [[better-bibtex@iris-advies.com.xpi\|xpi file]]        |
| Linter for Zotero         | Plugin for Zotero to format item metadata. Shortcut to set title rich text; set journal abbreviations, university places, and item languages, etc; detect duplicate items.                                                                                                                                                                     | https://github.com/northword/zotero-format-metadata.git        | [[zotero-format-metadata@northword.cn.xpi\|xpi file]]  |
| Pubpeer Plugin for Zotero | Plugin to show if references in Zotero have [PubPeer](https://pubpeer.com/) comments                                                                                                                                                                                                                                                           | https://github.com/PubPeerFoundation/pubpeer_zotero_plugin.git | [[zotero-pubpeer@pubpeer.com.xpi\|xpi file]]           |
| Zotero OCR                | This Zotero plugin adds the functionality to perform an OCR for the PDFs selected in Zotero. It can add a new PDF including the recognized text, a note with the recognized text only, and HTML (hOCR) file(s). Tesseract OCR is used for the text recognition itself.                                                                         | https://github.com/UB-Mannheim/zotero-ocr.git                  | [[zotero-ocr@bib.uni-mannheim.de.xpi\|xpi file]]       |

### Core Workflow

| Plugin                       | Role                                                                     |
| ---------------------------- | ------------------------------------------------------------------------ |
| **Templater**                | All note creation. Powers every template in `_templates/`.               |
| **Dataview**                 | Live queries throughout the vault. Powers MOCs, dashboards, and indexes. |
| **Zotero Desktop Connector** | Imports papers and annotations from Zotero into literature notes.        |
| **Obsidian Git**             | Auto-commits and pushes vault to Gitea every 30 minutes.                 |


### Navigation & Retrieval

| Plugin                 | Role                                                                                                       |
| ---------------------- | ---------------------------------------------------------------------------------------------------------- |
| **Omnisearch**         | Full-text search including note body, not just filenames. Use `Ctrl+Shift+O`.                              |
| **Strange New Worlds** | Shows inline backlink counts next to every wikilink. Tells you how connected a note is without opening it. |
| **Tag Wrangler**       | Rename and merge tags vault-wide. Use when refining the `topic/` taxonomy.                                 |
| **Tag Folder**         | Visual tag browser in the left sidebar. Navigate the `topic/` hierarchy.                                   |
| **Folder Notes**       | Makes folder names clickable — opens the folder note for that folder.                                      |
| **Waypoint**           | Auto-generates and maintains table of contents inside folder notes.                                        |

### Note Enhancement

| Plugin | Role |
|---|---|
| **Supercharged Links** | Colors and styles wikilinks based on note properties (e.g. `status`, `type`). Configure in Style Settings. |
| **Pretty Properties** | Improved property panel rendering. Makes frontmatter easier to read and edit. |
| **Colored Tags** | Applies colors to tags in reading view. Matches the `topic/` color scheme. |
| **Various Complements** | Autocomplete for wikilinks, tags, and frontmatter values while typing. |
| **Advanced Canvas** | Extended Canvas features for project logic maps. |

### Writing & Editing

| Plugin                          | Role                                                                                 |
| ------------------------------- | ------------------------------------------------------------------------------------ |
| **Linter**                      | Auto-formats notes on save. Enforces consistent frontmatter ordering and YAML style. |
| **LaTeX Suite**                 | LaTeX snippet expansion in math blocks. Used for inline equations in notes.          |
| **Table Editor**                | Easy table creation and editing with keyboard shortcuts.                             |
| **Automatic Table of Contents** | Inserts a live TOC in long notes. Use in project overviews.                          |
| **Mermaid Tools**               | Toolbar for inserting and editing Mermaid diagram blocks.                            |
| **Note Toolbar**                | Custom toolbar buttons per folder or note type.                                      |

### Tasks

| Plugin | Role |
|---|---|
| **Tasks** | Enhanced task management with due dates, recurrence, and filtering. Used for project to-dos and follow-ups. |

### Presentation & Export

| Plugin | Role |
|---|---|
| **Advanced Slides** | Create slideshows from markdown notes for presenting research. |
| **Image Converter** | Converts pasted images to WebP/JPEG on import to keep `_attachments/` lean. |
| **Ink** | Handwriting and drawing input in notes. Used for Canvas annotations on iPad. |
| **Style Settings** | Central configuration panel for theme and plugin visual settings. |

## 4. Templates

All templates live in `_templates/`. They use **Templater** syntax (`<% tp. %>`)
except `tpl-literature-note.md` which uses **Nunjucks** syntax (`{{ }}`) and is
rendered by the Zotero Desktop Connector plugin — not Templater.

| Template | Creates | Trigger |
|---|---|---|
| `tpl-base.md` | Base schema included by other templates | Not used directly |
| `tpl-daily-notes.md` | Daily journal note | Periodic Notes (auto on startup) |
| `tpl-folder-notes.md` | Folder description note | Manual via Templater |
| `tpl-idea.md` | Research idea note | QuickAdd hotkey or `Ctrl+P` |
| `tpl-literature-note.md` | Paper import from Zotero | Zotero Integration: Import |
| `tpl-moc.md` | Map of Content for a topic | Manual via Templater |
| `tpl-permanent-note.md` | Atomic permanent note | QuickAdd hotkey or `Ctrl+P` |
| `tpl-project-overview.md` | Project home note | Manual via Templater |

### Creating Notes

**Daily note** — opens automatically when Obsidian starts. If it doesn't,
press `Ctrl+P` → "Periodic Notes: Open daily note".

**Literature note** — press `Ctrl+P` → "Zotero Integration: Literature Note".
A search modal opens over your Zotero library. Select the paper. The note is
created at `002_Literature Notes/{{citekey}}.md`.

**Permanent note** — press the QuickAdd hotkey (`Ctrl+Shift+N`).
Templater prompts for the claim as a full sentence, then names the file from it.

**Idea note** — press the QuickAdd hotkey (`Ctrl+Shift+I`).
Templater prompts for the one-sentence spark, then names the file `idea-[slug].md`.

**Project overview** — create the project subfolder manually under `004_Projects/`,
then create `_overview.md` inside it and apply `tpl-project-overview.md` via
`Ctrl+P` → "Templater: Open Insert Template Modal".

## 5. Property Schema

Properties are defined in `.obsidian/types.json` and committed to Git.
All devices share the same property type definitions automatically.

### Consistent Properties (all note types)

| Property | Type | Purpose |
|---|---|---|
| `type` | Text | Note kind — drives vault-wide Dataview filters |
| `created` | Date | Creation date `YYYY-MM-DD` — set by template |
| `status` | Text | Processing or pipeline state — values vary by type |
| `tags` | Tags | Obsidian tag type — always include `type/` and `topic/` tags |

### `type` Values

| Value | Note kind |
|---|---|
| `literature-note` | Imported paper |
| `permanent-note` | Atomic idea |
| `idea` | Research hunch |
| `project` | Active research project |
| `moc` | Map of Content |
| `daily-note` | Daily journal |
| `weekly-review` | Weekly review |
| `folder-note` | Folder description |

### `status` Values by Type

| Type              | Status values                                          |
| ----------------- | ------------------------------------------------------ |
| `literature-note` | `unread` → `annotated` → `processed` → `needs-revisit` |
| `idea`            | `seed` → `growing` → `project-ready` → `abandoned`     |
| `project`         | `active` → `paused` → `writing` → `complete`           |

### Linking Properties

| Property | Type | Used in | Purpose |
|---|---|---|---|
| `project` | Text | literature-note | Single project ID — matches `project-id` in project overview |
| `projects` | List | permanent-note | Multiple project IDs — permanent notes are reusable |
| `mocs` | Text | literature-note, permanent-note | Link to parent MOC |
| `sources` | List | permanent-note | Citekeys of supporting literature |
| `citekey` | Text | literature-note | BBT citekey — stable link to Zotero and `.bib` file |

> **Rule:** Use `project` (Text, singular) for single-project fields.
> Use `projects` (List, plural) for multi-project fields.
> Dataview queries for Text use '=', for List use `contains()`.

## 6. The Reading-to-Note Pipeline

```
1. Discover paper (Google Scholar / Semantic Scholar)
        │
        ▼
2. Import to Zotero via browser connector
        │  BBT assigns citekey automatically
        ▼
3. Read on e-Reader (Zotero Android or iOS)
        │  Highlight only — use color semantics below
        ▼
4. Annotate on iPad or laptop (Zotero iOS / Desktop)
        │  Add typed comments: NOTE: / Q: / LINK: prefix
        ▼
5. Import to Obsidian
        │  Ctrl+P → "Zotero Integration: Literature Note"
        │  Creates 002_Literature Notes/{{citekey}}.md
        ▼
6. Write synthesis sections
        │  Summary, Key Contributions, Methodology, Findings
        │  Connections: link to related [[notes]] and [[MOCs]]
        ▼
7. Extract permanent notes
        │  One atomic claim per note → 003_Permanent Notes/
        │  Link back to literature note as evidence
        ▼
8. Update idea notes
        │  If the paper supports an existing idea, link it
        │  under "Evidence & Literature So Far"
        ▼
9. Tag and link to MOC
        │  Add topic/ tags → appears in MOC Dataview query
        │  Set project: field if tied to active project
        ▼
10. Git auto-commits (every 30 min)
```

### Highlight color Semantics (Zotero)

Consistent colors make annotation import meaningful.

| color | Label | Use for |
|---|---|---|
| 🟡 Yellow | `Key-Claim` | Main argument, central contribution |
| 🔵 Blue | `Method` | Approach, technique, experimental design |
| 🟢 Green | `Evidence` | Data, results, supporting findings |
| 🔴 Red | `Critique` | Limitation, disagreement, gap |
| 🟣 Purple | `Definition` | Term or concept being defined |
| 🟠 Orange | `Follow-Up` | Needs further reading, unresolved question |

These map automatically to Obsidian callout labels via the Nunjucks template.

### Annotation Comment Prefixes (typed in Zotero)

```
NOTE:   your own thought or observation
Q:      question to chase in another paper
LINK:   connection to another paper or idea
```

These render under the `↳` arrow in the imported literature note callout blocks.

## 7. Zotero Integration

### Import Format Settings

```
Name:             Literature Note
Output Path:      002_Literature Notes/{{citekey}}.md
Image Output:     _attachments/{{citekey}}/
Image Base Name:  image
Template File:    _templates/tpl-literature-note.md
```

### Re-importing a Paper

The `{% persist %}` blocks in `tpl-literature-note.md` protect your written
synthesis sections from being overwritten on re-import. Only the Annotations
section updates — and only with annotations added since the last import, stamped
with the import date.

**Never** choose "overwrite" when the plugin asks on re-import. The persist
system handles the merge safely.

### Zotero Must Be Running

The integration reads Zotero's local SQLite database via port `23119`.
Zotero must be open on the same machine when you trigger an import.
This means literature note imports happen on the laptop or desktop only —
*not on mobile devices*.

### Data Explorer

Run `Ctrl+P` → "Zotero Integration: Data Explorer" while Zotero is open.
This shows every variable available to the template for the currently selected
Zotero item. Use it to debug template rendering issues.

## 8. Daily & Weekly Rhythms

### Daily (10–15 min)

- Daily note auto-creates on startup via Periodic Notes
- Capture observations and ideas in **Ideas & Observations**
- Link any paper opened today: `[[vaswani2017attention]]`
- Sketch quick diagrams in the Mermaid scratchpad block
- Tag any idea worth following up with `[[005_Ideas/idea-name]]`

### Weekly Review (20–30 min)

Open or create the weekly review note via Periodic Notes.
Work through this sequence in order:

1. **Process the Inbox** — every note in `000_Inbox/` gets promoted,
   linked, deferred, or deleted. Target: empty Inbox.
2. **Import pending literature notes** — any papers annotated in Zotero
   this week that haven't been imported yet.
3. **Check project pulse** — one sentence per active project:
   where did it move, where is it stuck.
4. **Review idea pipeline** — open `005_Ideas/_ideas-index.md`.
   Any ideas ready to promote to a project?
5. **Check MOC dashboard** — open `006_MOC/_moc-dashboard.md`.
   Any topic tags that now warrant a new MOC?
6. **Set next week's focus** — three intentions, not a task list.

## 9. MOC Management

### How MOCs Stay Current Automatically

MOCs use Dataview queries to surface notes by `topic/` tag.
**You never manually add notes to a MOC.** Instead:

1. Tag any note with `topic/your-topic` in its frontmatter tags
2. The MOC's Dataview query picks it up automatically
3. The MOC stays current without any editing

### Creating a New MOC

Create a new MOC when a `topic/` tag appears on four or more notes.
The `_moc-dashboard.md` in `006_MOC/` surfaces this automatically during
weekly review.

```
Ctrl+P → "Templater: Open Insert Template Modal"
→ Select tpl-moc.md
→ Save to 006_MOC/MOC - [Topic Name].md
```

### Linking Notes to a MOC

At note creation time, the template prompts you to link to a MOC.
The chosen MOC name is written into the `mocs:` frontmatter field.

For existing notes, use the QuickAdd macro `Link to MOC` (`Ctrl+Shift+M`).
It opens a MOC picker and injects the link without leaving the current note.

### MOC File Naming

Always prefix with `MOC - `:

```
MOC - Transformer Architectures.md
MOC - Evaluation Metrics.md
MOC - Causal Inference.md
```

This keeps them visually grouped in the file list and findable as a set
via Omnisearch.

## 10. Project Workflow

### Starting a Project

1. Create a subfolder under `004_Projects/`: `004_Projects/Project-Name/`
2. Create `_overview.md` inside it
3. Apply `tpl-project-overview.md` via Templater
4. Set `project-id` in the frontmatter — this is the stable key all other
   notes use in their `project:` field. **Never change it after creation.**
5. Set `priority: 1` if this is the most active project (adjust others accordingly)

### Linking Notes to a Project

In any literature note, set:
```yaml
project: "Project-Name"   ← must match project-id exactly
```

In any permanent note, set:
```yaml
projects:
  - Project-Name
  - Other-Project    ← permanent notes can belong to multiple projects
```

The project overview's Dataview queries surface all linked notes automatically.

### Project Limit

**Maximum three active projects** (`status: active` or `status: writing`).
If you want a fourth, one of the existing three must move to `paused`
or `complete` first.

### Completing a Project

1. Change `status: complete` in `_overview.md`
2. Move the entire project folder from `004_Projects/` to `007_Archive/`
3. Do not move the literature or permanent notes — they stay in their folders
4. The archived project's Dataview queries still work from the Archive

## 11. Tagging System

Tags are hierarchical using the `/` separator. Use Tag Wrangler to rename or
merge tags. Use Tag Folder in the sidebar to browse the hierarchy.

### Tag Hierarchy

```
# Note type — always include one
literature-note
permanent-note
idea
project
moc
daily-note
weekly-review
folder-note

# Research domain — apply to literature and permanent notes
topic/nlp
topic/transformers
topic/evaluation-metrics
topic/causal-inference
topic/machine-learning

# Methodology
method/qualitative
method/quantitative
method/survey
method/meta-analysis
method/experimental

# Processing flags — mirrors status field for tag-based filtering
status/needs-revisit
status/processing
```

### Rules

- Every note gets exactly one `type` tag matching its `type:` property.
- Every literature and permanent note gets at least one `topic/` tag.
- `method/` tags are optional but useful for methodology-focused MOCs.
- Do not create `status/` tags for every status value — only `needs-revisit`
  is worth tagging since it makes papers retrievable via Tag Folder quickly.

## 12. Git & Sync

### Obsidian Git Configuration

```
Backup interval:       30 minutes
Auto pull interval:    30 minutes
Commit message:        vault: {{date}} — {{numFiles}} files
Pull on startup:       enabled
Push on backup:        enabled
Pull before push:      enabled
```

### What Is and Isn't Committed

Committed:
```
All note content (.md files)
.obsidian/plugins/
.obsidian/themes/
.obsidian/snippets/
.obsidian/types.json       ← property type definitions
.obsidian/app.json         ← core settings
.obsidian/hotkeys.json
.obsidian/community-plugins.json
```

Not committed (`.gitignore`):
```
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/cache
_attachments/**/*.pdf
*.pdf
*.epub
.DS_Store
Thumbs.db
```

### Manual Git Operations

Obsidian Git plugin toolbar buttons handle day-to-day operations.
For manual control, use the Source Control pane (`Ctrl+P` → "Obsidian Git:
Open Source Control View") or the terminal.

### Backup Redundancy

The Gitea repo is the primary backup. For secondary redundancy:
- Enable Gitea repo mirroring to push to a second remote (Codeberg or private GitHub)
- For the Zotero database separately: add `~/.zotero/` to your system backup rotation

## 13. Cross-Device Notes

| Device         | Obsidian                 | Zotero         | Primary use                                 |
| -------------- | ------------------------ | -------------- | ------------------------------------------- |
| Linux PC       | ✅ Full desktop           | ✅ Full desktop | Note synthesis, literature import, writing  |
| macOS          | ✅ Full desktop           | ✅ Full desktop | Same as Linux                               |
| iPad           | ✅ iOS app + Working Copy | ✅ iOS app      | Typing annotations, reviewing notes, Canvas |
| Android Tablet | ❌ Not used               | ✅ Android app  | Reading and highlighting PDFs only          |

### iPad Git Sync

Obsidian iOS uses **Working Copy** as the git backend:
1. Working Copy clones the Gitea repo
2. Obsidian iOS vault is set to the Working Copy folder
3. Obsidian Git plugin handles commits and push/pull from inside Obsidian

Commit from the iPad before switching to the desktop to avoid conflicts.

### e-Reader (Android Tablet)

The Boox runs Zotero Android only. After a reading session:
1. Annotations sync to Zotero automatically (requires WiFi)
2. Open Zotero on the desktop to confirm sync
3. Open the paper in Zotero desktop, add typed comments
4. Then trigger the literature note import in Obsidian

## 14. LaTeX Handoff

The `.bib` file is auto-exported by Better BibTeX in Zotero.

**Export path:** `~/research/library.bib`
**Export format:** Better BibTeX
**Keep updated:** enabled — updates automatically on every Zotero change

In any LaTeX document:
```latex
\bibliography{/home/user/research/library.bib}
\cite{vaswani2017attention}   % uses BBT citekey directly
```

In VS Code with LaTeX Workshop, `\cite{}` autocomplete reads `library.bib`
and suggests citekeys as you type.

### Obsidian → LaTeX Workflow

Obsidian is the drafting and thinking surface.
LaTeX is where the final paper is written.

The handoff process:
1. Use the project Canvas to finalise argument structure
2. Use the project outline in `_overview.md` to confirm section order
3. Open your permanent notes and literature notes in Obsidian split-pane
4. Write the LaTeX document in VS Code with notes as reference
5. Citekeys in your literature notes match `\cite{}` keys exactly — no lookup needed

## 15. Dataview Reference

Dataview queries are used throughout this vault to create live indexes.
All queries follow the same clause order:

```
TABLE/LIST/TASK/CALENDAR [fields]
FROM [source]
WHERE [condition]
SORT [field] ASC/DESC
LIMIT [n]
```

### Most-Used Queries

**Processing queue:**
```dataview
TABLE authors, year, journal
FROM "002_Literature Notes"
WHERE status = "unread" OR status = "annotated"
SORT year DESC
```

**Project bibliography:**
```dataview
TABLE authors, year, status
FROM "002_Literature Notes"
WHERE project = "your-project-id"
SORT year ASC
```

**Idea pipeline:**
```dataview
TABLE status, confidence, length(file.inlinks) AS "evidence"
FROM "005_Ideas"
WHERE status != "abandoned"
SORT length(file.inlinks) DESC
```

**Recent activity:**
```dataview
TABLE file.mtime AS "edited"
FROM "002_Literature Notes" OR "003_Permanent Notes"
WHERE file.mtime >= date(today) - dur(7 days)
SORT file.mtime DESC
```

**Orphaned notes (no MOC link):**
```dataview
LIST
FROM "003_Permanent Notes"
WHERE !mocs OR mocs = ""
SORT file.ctime ASC
LIMIT 20
```

### Key Rules

- Use `file.tags` not `tags` for tag-based WHERE conditions
- Use `contains(projects, "id")` for List fields, '=' for Text fields
- Date fields must be `YYYY-MM-DD` format for comparisons to work
- Folder paths in FROM must be quoted: `FROM "002_Literature Notes"`
- Use `length(file.inlinks)` to measure how connected a note is

## Quick Reference — Hotkeys

| Action | Hotkey |
|---|---|
| Open daily note | `Ctrl+Shift+D` |
| Create literature note from Zotero | `Ctrl+P` → Zotero Integration |
| Create permanent note | `Ctrl+Shift+N` |
| Create idea note | `Ctrl+Shift+I` |
| Link note to MOC | `Ctrl+Shift+M` |
| Full-text search (Omnisearch) | `Ctrl+Shift+O` |
| Open graph view | `Ctrl+Shift+G` |
| Git commit and push | `Ctrl+Shift+S` |
| Command palette | `Ctrl+P` |
