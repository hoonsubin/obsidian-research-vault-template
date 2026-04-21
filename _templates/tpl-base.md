<%*
const noteType = await tp.system.suggester(["Idea", "AI Artifact", "Other Note"], ["idea", "artifact", "other"], false, "What is the type of this note?")
const title = await tp.system.prompt("What is the name of this note?");
-%>
---
title: <% title %>
created: <% tp.file.creation_date() %>
last-updated: <% tp.file.creation_date() %>
type: <% noteType %>
status:
aliases: []
tags:
---

# <% title %>

> Add your content here
