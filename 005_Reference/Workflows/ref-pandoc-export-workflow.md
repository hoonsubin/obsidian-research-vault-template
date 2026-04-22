---
type: folder-note
created: 2026-04-21
last-updated: 2026-04-21
status: stable
tags:
  - reference/workflows
---

# Pandoc Export Workflow

> Step-by-step guide for exporting Obsidian research notes to LaTeX, PDF, or DOCX using pandoc.
> Covers the two-link citation convention, BBT setup, and the full command reference.

---

## One-Time Setup

### 1. Install Pandoc

```bash
# Ubuntu / Debian
sudo apt install pandoc

# macOS (Homebrew)
brew install pandoc

# Check version (2.17+ recommended; 3.x preferred)
pandoc --version
```

### 2. Configure Better BibTeX: Vault-Local Export

BBT already exports to `~/research/library.bib`. Add a **second** auto-export to keep a vault-local copy pandoc can use portably:

1. Open Zotero → Edit → Preferences → Better BibTeX → Automatic Export
2. Click **Add** → select your Zotero library
3. Set **Format:** Better BibTeX
4. Set **Path:** `<vault-root>/.pandoc/library.bib`
5. Enable **Keep updated**

This means `.pandoc/library.bib` updates automatically on every Zotero change, stays inside the vault, and is committed to git (so it works across machines).

### 3. Verify the Defaults File

The vault ships with `.pandoc/defaults.yaml` pre-configured. Confirm the bibliography path in that file matches your vault's location:

```bash
# Run from vault root to test a note
pandoc --defaults .pandoc/defaults.yaml README.md -o /tmp/test.tex && echo "OK"
```

---

## The Two-Link Convention

**This is the single most important concept for pandoc interoperability.**

Obsidian uses wikilinks for navigation. Pandoc uses `[@citekey]` for citations. These are different tools for different jobs — use both:

| Syntax | Job | Visible in |
|---|---|---|
| `[@vaswani2017attention]` | Cite the paper → reference list entry | Pandoc Reference List plugin, pandoc output |
| `[[vaswani2017attention]]` | Navigate to your literature note | Obsidian only (stripped during pandoc export) |

**In practice**, write citations like this in any note that will be exported:

```markdown
Transformers introduced scaled dot-product attention as the primary
mechanism for sequence modelling [@vaswani2017attention]. This was
subsequently extended to cross-lingual transfer [@devlin2019bert].

For my full notes on the attention paper, see [[vaswani2017attention]].
```

Pandoc sees: two `[@citekey]` citations → processes them → inserts the reference list.
Pandoc strips: `[[vaswani2017attention]]` → plain text "vaswani2017attention" (via `wikilinks.lua`).

**What goes wrong without this:** If you use only `[[citekey]]` wikilinks, pandoc cannot identify citations. Your exported document will have no reference list and all in-text citations will appear as plain filenames.

---

## Export Commands

Run all commands from the **vault root** directory.

### To LaTeX (.tex)

```bash
pandoc --defaults .pandoc/defaults.yaml \
  006_Projects/my-project/draft.md \
  -o 006_Projects/my-project/draft.tex
```

### To PDF (requires LaTeX distribution)

```bash
pandoc --defaults .pandoc/defaults.yaml \
  006_Projects/my-project/draft.md \
  --pdf-engine=xelatex \
  -o 006_Projects/my-project/draft.pdf
```

### To DOCX (for co-authors / journal submission)

```bash
pandoc --defaults .pandoc/defaults.yaml \
  006_Projects/my-project/draft.md \
  -o 006_Projects/my-project/draft.docx
```

### With a Different Citation Style

```bash
pandoc --defaults .pandoc/defaults.yaml \
  --csl .pandoc/chicago.csl \
  draft.md -o draft.tex
```

Drop any `.csl` file into `.pandoc/` and reference it with `--csl`.

### Combining Multiple Notes into One Document

```bash
# Concatenate notes in argument order, then export
pandoc --defaults .pandoc/defaults.yaml \
  004_Permanent Notes/claim-one.md \
  004_Permanent Notes/claim-two.md \
  006_Projects/my-project/draft.md \
  -o paper.tex
```

---

## Frontmatter Pandoc Uses

Add these YAML fields to a project draft note to control the export:

```yaml
---
title: "My Paper Title"
author: "Your Name"
date: 2026-04-21
abstract: "One paragraph summary of the paper."
bibliography: .pandoc/library.bib   # override default if needed
csl: .pandoc/apa.csl
---
```

Pandoc reads these from the note's frontmatter and passes them to the LaTeX template. Other Obsidian-specific fields (`type`, `status`, `projects`, etc.) are silently ignored.

---

## Workflow: From Argument Outline to LaTeX

```
1. Finalize argument structure in project Canvas
       │
       ▼
2. Write the argument outline in the project folder note
   Use [@citekey] citations throughout (NOT [[citekey]])
       │
       ▼
3. Expand each section into a draft.md in the project folder
   Continue using [@citekey] citations
   Keep [[wikilinks]] only for navigation to your notes
       │
       ▼
4. Export to LaTeX:
   pandoc --defaults .pandoc/defaults.yaml draft.md -o paper.tex
       │
       ▼
5. Open paper.tex in VS Code / Overleaf
   Apply journal document class, figure placements, etc.
   Run BibTeX if needed (pandoc already resolved the citations)
```

---

## Troubleshooting

**Reference list is empty in output**
→ You used `[[citekey]]` wikilinks instead of `[@citekey]` citations.
→ Check that `library.bib` exists at `.pandoc/library.bib` and contains the relevant entries.
→ Run: `grep "vaswani2017attention" .pandoc/library.bib` to confirm.

**"library.bib not found" error**
→ BBT vault-local export is not configured yet. See Setup step 2.
→ Fallback: use `--bibliography ~/research/library.bib` on the command line.

**Wikilinks appearing as raw `[[...]]` in output**
→ The Lua filter is not loading. Confirm the path in `defaults.yaml` matches `filters/wikilinks.lua`.
→ Check pandoc version: `pandoc --version` (Lua filters require 2.11+).

**Pandoc ignores YAML frontmatter**
→ Ensure the note starts with `---` on the very first line (no blank lines before it).
→ The `from: markdown+yaml_metadata_block` extension in defaults.yaml enables this.

**Citations appear in wrong style**
→ Check `csl:` in `defaults.yaml` or override with `--csl path/to/style.csl`.
→ Additional CSL files: download from [Zotero Style Repository](https://www.zotero.org/styles).
