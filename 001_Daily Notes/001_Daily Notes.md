---
title: 📅 Daily Notes
tags:
aliases:
last-updated: 2026-04-21
---
# 📅 Daily Notes

Daily Notes are your **research journal** — a low-friction, high-frequency record of what you read, thought, noticed, and connected on any given day. They are the connective tissue of the vault: not refined enough to be permanent notes, but far more than a to-do list.

The value of daily notes compounds slowly. A single day's note is worth very little on its own. A year of daily notes, consistently linked to literature and permanent notes, becomes an archaeological record of how your thinking developed — invaluable when you need to trace where an idea came from or reconstruct the reasoning behind a past decision.

## What belongs here

- Quick observations that arise while reading a paper, before you've decided if they're worth a permanent note
- Mermaid sketches of relationships you're trying to work out
- Links to literature notes you read or annotated today: `[[vaswani2017attention]]`
- Half-questions you're sitting with: _"Why do all these methods assume stationarity? Is that assumption ever challenged?"_
- Brief log of what you worked on across your projects
- Connections between things that surprised you — especially connections across different papers or topics

## What does not belong here

Daily notes are not the place for polished synthesis. If a thought is developed enough to stand on its own and be useful in two years without context, extract it into a [[004_Permanent Notes|Permanent Note]]. Daily notes are ephemeral scaffolding; permanent notes are the structure.

## Linking convention

When you mention a paper, always link it: `[[zhang2023attention]]`. When you mention an idea, link it: `[[005 Ideas/idea-sparse-attention-in-protein-folding]]`. These links are what make the graph view useful — daily notes become the web that connects everything else together.

## File naming

Notes are named `YYYY-MM-DD.md` and organized into yearly subfolders (`2025/`, `2026/`) automatically by the Periodic Notes plugin. Do not rename or reorganize these manually.

## Tasks

Tasks will be defined within the daily notes. There aren't any complicated taxonomy involved. Just write what you want to do that day into bullet points, and check them when you finish.

### Pending Tasks

```dataview
TASK
FROM "001_Daily Notes"
WHERE !completed AND text != "" AND !startswith(text, "task1")
GROUP BY file.link
SORT file.name DESC
```

---


```dataview
CALENDAR file.ctime
FROM "001_Daily Notes"
```

![[001_Daily Notes/_overview.base|_overview]]


%% Begin Waypoint %%
- [[_overview.base|_overview]]
- [[2026-04-21|2026-04-21]]

%% End Waypoint %%
