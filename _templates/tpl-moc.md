<%*
// ─────────────────────────────────────────────────────────────────────────────
// MAP OF CONTENT  ·  tpl-moc.md
//
// ENGINE: Templater plugin
// Trigger: Cmd/Ctrl+P → "Templater: Open Insert Template Modal"
// Save as: 006 MOCs/MOC - [Topic Name].md
//
// Create a MOC when a topic has accumulated ≥5 literature notes or ≥2 permanent
// notes and navigating it by memory alone is becoming difficult.
// ─────────────────────────────────────────────────────────────────────────────
const topic = await tp.system.prompt("Topic name (used in filename and queries):");
const desc  = await tp.system.prompt("One sentence — what is this topic about?");
await tp.file.rename("MOC - " + topic);
const created = tp.date.now("YYYY-MM-DD");
-%>
---
type: moc
topic: "<% topic %>"
created: <% created %>
# parent-moc: ""      ← if this topic sits inside a broader MOC
# child-mocs: []      ← narrower sub-topics that have their own MOC
tags:
  - moc
  - topic/<% topic.toLowerCase().replace(/\s+/g, "-") %>
---

# <% topic %>

> <% desc %>

---

## Foundational Literature
> [!faq]- FAQ
> Papers that defined this topic. Link by citekey. A sentence on each is enough.


---

## Key Concepts
> [!faq]- FAQ
> Links to permanent notes that explain the core ideas in this area.


---

## Methods & Approaches
> [!faq]- FAQ
> How is work in this area typically done? Links to methodology permanent notes.


---

## Open Debates & Tensions
> [!faq]- FAQ
> Contradictions, contested claims, or unsettled questions in this space.


---

## My Notes in This Area

### Literature Notes
```dataview
TABLE authors, year, status
FROM "002_Literature Notes"
WHERE contains(tags, "topic/<% topic.toLowerCase().replace(/\s+/g, "-") %>")
SORT year DESC
```

### Permanent Notes
```dataview
LIST
FROM "003_Permanent Notes"
WHERE contains(tags, "topic/<% topic.toLowerCase().replace(/\s+/g, "-") %>")
SORT file.mtime DESC
```

### Active Projects Drawing on This
```dataview
LIST
FROM "004_Projects"
WHERE contains(tags, "topic/<% topic.toLowerCase().replace(/\s+/g, "-") %>")
```

### Ideas in This Area
```dataview
TABLE status, confidence
FROM "005_Ideas"
WHERE contains(tags, "topic/<% topic.toLowerCase().replace(/\s+/g, "-") %>")
SORT status ASC
```

---

## Gaps & What I Haven't Read Yet
> [!faq]- FAQ
> A running list of papers to find, angles not yet explored, or blind spots you've noticed.