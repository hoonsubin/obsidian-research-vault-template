---
title: 💡 Ideas
tags:
  - idea
aliases:
last-updated: 2026-04-21
---
# 💡 Ideas

```meta-bind-button
label: "💡 New Idea Note"
id: btn-add-idea-note
style: primary
action:
  type: templaterCreateNote
  folderPath: "005_Ideas"
  templateFile: "_templates/tpl-idea.md"
```

Ideas are **research possibilities that have not yet become commitments**. An idea is a hunch, a pattern you've noticed across several papers, a question that keeps surfacing in different contexts, a connection between two fields that nobody seems to have explored.

This folder is your research pipeline. It holds everything that might one day become a project, and also everything that probably won't but deserves space to breathe for a while before you decide.

## How Ideas Are Captured

**Low-friction inline tagging** is your primary capture method. As you encounter fuzzy ideas while reading or thinking, tag them inline in your daily or literature notes — no separate note creation needed.

### Capture tags

- `#idea/emerging` — a hunch or observation you're sitting with; not yet developed
- `#idea/questions` — an open question that keeps surfacing; worth tracking

**Example in a daily note:**
```markdown
## 💡 Ideas & Thinking

- #idea/emerging The tension between ISO 56002's explicit knowledge 
  model and Polanyi's tacit knowledge might point to why KMS implementations 
  fail at the informal layer
  
- #idea/questions Why do most knowledge management standards focus on 
  codification rather than knowledge flow? Is this a design gap or inherent 
  to standardization?
```

**Example in a literature note:**
```markdown
## 🤔 Sparks / Questions

- #idea/emerging This challenges the assumption that knowledge can be 
  cleanly separated from context and practice
- #idea/questions How does this framework account for organizational 
  politics in knowledge adoption?
```

## Promotion: From Tag to Idea Note

Formal idea notes are created **only when a pattern emerges** from your tagged captures. You don't need to create an idea note for every tagged thought.

### Promotion criteria

Create a dedicated idea note when:

1. **Recurring theme** — the same observation or question surfaces in 2+ different notes across different papers or contexts
2. **Growing evidence** — you've found 3+ literature notes that speak to it
3. **Won't leave you alone** — you keep returning to it across multiple daily notes
4. **Clear enough to name** — you can describe it in one sentence

### Weekly extraction process

During your weekly review:

1. Search for `#idea/emerging` and `#idea/questions` across recent daily and literature notes (use the Dataview query below)
2. Scan for **clusters** — ideas that repeat across multiple captures
3. For clustered ideas: copy the tagged lines into a new idea note (use the button above)
4. When creating the note, include:
   - The core observation/question (title)
   - Links to all the daily and literature notes where you tagged it
   - Status: `seed`

**Example promotion:**

If you tagged three separate captures over two weeks about "tacit knowledge and standardization," you'd create:

```markdown
---
title: Idea
status: seed
created: 2026-04-21
---

# Standardization assumes knowledge can be formalized; tacit knowledge resists this

## Sources of this idea
- [[2026-04-18]] (daily note observation)
- [[Polanyi1966]] (literature note spark)
- [[2026-04-15]] (daily note question)

## Evidence so far
- [[Brown1991Situated]] on situated learning
- [[Orr1996Talking]] on communities of practice
```

## How an Idea Grows

Once an idea note exists, it grows through:

1. **Linking** — as you read more papers, add relevant literature links under _Evidence So Far_
2. **Mentioning** — when you refer to the idea in daily notes, use `[[005 Ideas/idea-slug]]` to build backlinks
3. **Status progression** — update the status field as it matures:
   - `seed` — just extracted from tags; still forming
   - `growing` — has supporting literature and clearer shape
   - `project-ready` — has research question, evidence, and deserves a project slot
   - `abandoned` — no longer viable or interesting; kept for reference

## Graduating an Idea to a Project

When an idea reaches `project-ready` and a project slot is available (maximum three active):

1. Create a new project folder in `004_Projects/`
2. Apply the project overview template with the idea's slug as `origin-idea`
3. Move the idea note's evidence links into the project
4. Update the idea note's status to `project-ready` and keep as historical record

---

## All Idea Tags (Weekly Review Dashboard)

This query surfaces every `#idea/emerging` and `#idea/questions` tag across your vault, organized by source. Review this during weekly extraction to identify clusters and promotion candidates.

```dataview
TABLE item.text AS "Content", file.mtime AS "Updated"
FROM (#idea/emerging OR #idea/question) AND -"_templates"
FLATTEN file.lists AS item
WHERE startswith(item.text, "#idea/emerging") OR startswith(item.text, "#idea/question")
	AND regexmatch("#idea/\\w+ .+", item.text)
SORT file.mtime DESC
```

**How to use:** Click on the source note to see all tagged ideas in context, then assess if any clusters are ready for promotion to a dedicated idea note.

---

## Active Ideas

This shows all idea notes that haven't been abandoned or promoted to projects:

```dataview
TABLE status, length(file.inlinks) AS "Links", file.mtime AS "Updated"
FROM "005_Ideas"
WHERE type = "idea" AND status != "abandoned" AND status != "project-ready"
SORT status ASC, file.mtime DESC
```

---

%% Begin Waypoint %%


%% End Waypoint %%
