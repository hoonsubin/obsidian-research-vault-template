---
title: <% tp.date.now("YYYY-MM-DD") %>
aliases: []
created: <% tp.file.creation_date() %>
last-updated: <% tp.file.creation_date() %>
week: "[[<% tp.date.now("YYYY-[W]WW") %>]]"
tags:
  - daily-note
projects-touched:
papers-read:
ideas-touched:
---

<< [[<% tp.date.now("YYYY-MM-DD", -1) %>]] | [[<% tp.date.now("YYYY-MM-DD", 1) %>]] >>

# <% tp.file.title %>

```meta-bind-button
label: "📚 New Literature"
id: btn-add-lit-note
hidden: true
style: primary
action:
  type: command
  command: "obsidian-zotero-desktop-connector:zdc-exp-Literature Note"
```
```meta-bind-button
label: "🟢 New Permanent Note"
id: btn-add-perma-note
hidden: true
style: primary
action:
  type: templaterCreateNote
  templateFile: "_templates/tpl-permanent-note.md"
  folderPath: "003_Permanent Notes"
```
```meta-bind-button
label: "💡 New Idea"
id: btn-add-idea-note
hidden: true
style: primary
action:
  type: templaterCreateNote
  folderPath: "005_Ideas"
  templateFile: "_templates/tpl-idea.md"
```
```meta-bind-button
label: "🗺️ New MOC"
id: btn-add-moc
hidden: true
style: primary
action:
  type: templaterCreateNote
  templateFile: "_templates/tpl-moc.md"
  folderPath: "006_MOC"
```
```meta-bind-button
label: "📖 New Wiki"
id: btn-add-wiki-note
hidden: true
style: primary
action:
  type: templaterCreateNote
  templateFile: "_templates/tpl-concept.md"
  folderPath: "007_Wiki"
```

<% tp.web.daily_quote() %>

`BUTTON[btn-add-lit-note]` | `BUTTON[btn-add-perma-note]` | `BUTTON[btn-add-idea-note]` | `BUTTON[btn-add-moc]` | `BUTTON[btn-add-wiki-note]`

---

## 🎯 Active Context

> [!info]- How to use this section
> This section auto-populates. It shows your active projects and the papers you haven't fully processed yet. Use it to orient yourself before writing today's tasks.

**Active projects**

```dataview
TABLE WITHOUT ID "[[" + file.name + "]]" AS "Project", status, deadline
FROM "004_Projects"
WHERE type = "project" AND status = "active"
SORT last-updated DESC
```

**Literature in progress**

```dataview
TABLE WITHOUT ID "[[" + file.name + "]]" AS "Paper", status, year
FROM "002_Literature Notes"
WHERE type = "literature-note" AND status != "processed"
SORT file.mtime DESC
LIMIT 7
```

---

## What are my plans for today?

- [ ] task1

---

## 📖 Reading Notes

> [!faq]- FAQ
> Notes taken while reading a paper — cite inline with `[[citekey]]`. Focus on claims, not summaries: what surprised you? What contradicts something you already believe? What links to another note?

## 💡 Ideas & Thinking

> [!faq]- FAQ
> Free write. Don't filter. Link anything with a note already: `[[like this]]`. If an idea feels like it deserves its own note, hit 💡 above and promote it.

- #idea/emerging 

- #idea/question 

## 🧩 New Terms

> [!faq]- FAQ
> Terms you want to track. Format: **term** — one-line working definition, `[[citekey]]`. Promote to the Wiki with the 📖 button above.

## 📚 Resources Found

> [!faq]- FAQ
> Any useful resources you found today that should be noted here so there's a historical reference.


## 🗒️ Scratchpad

> [!faq]- FAQ
> Mermaid sketches, rough outlines, half-baked logic — anything visual or structural that doesn't fit the sections above.

```mermaid
mindmap
        root((mindmap))
          Origins
            Long history
            Popularisation
              British popular psychology author Tony Buzan
          Research
            On effectiveness<br/>and features
            On Automatic creation
              Uses
                  Creative techniques
                  Strategic planning
                  Argument mapping
          Tools
            Pen and paper
            Mermaid
```