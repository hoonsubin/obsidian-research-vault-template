---
type: literature-note
citekey: "{{citekey}}"
title: "{{title}}"
authors: "{{authors}}"
year: {{date | format("YYYY")}}
journal: "{{publicationTitle}}"
doi: "{{DOI}}"
zotero: "{{desktopURI}}"
status: unread
projects: []
last-updated: <% tp.file.creation_date() %>
created: "{{importDate | format("YYYY-MM-DD")}}"
aliases: []
tags:
  - literature-note
  - flashcards/literature
{% for t in tags %}  - "topic/{{t.tag | lower | replace(' ', '-')}}"
{% endfor %}
---

# {{title}}

> [!abstract]- Abstract
> {{abstractNote}}

**Authors:** {{authors}} · **Year:** {{date | format("YYYY")}} · **Journal:** {{publicationTitle}}
**DOI:** [{{DOI}}](https://doi.org/{{DOI}}) · **Zotero:** [Open in Zotero]({{desktopURI}})

---

## Summary
> [!faq]- FAQ
> 3–5 sentences in your own words. Write this AFTER reading.


{% persist "summary" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Key Contributions
> [!faq]- FAQ
> What does this paper add that did not exist before?

{% persist "contributions" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Methodology
> [!faq]- FAQ
> How was the work done? What assumptions are baked in?

{% persist "methodology" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Findings
> [!faq]- FAQ
> Main results. Be specific — numbers and comparisons matter.

{% persist "findings" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Limitations & Critiques
> [!faq]- FAQ
> What did the authors not address? What would you push back on?

{% persist "limitations" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Connections
> [!faq]- FAQ
> Link to related literature notes, permanent notes, MOCs, or ideas.

{% persist "connections" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Questions & Follow-Ups
> [!faq]- FAQ
> Things to chase down, or open questions this paper raised. Use the tagged paragraph for ideas and questions that should be captured later.

{% persist "follow-ups" %}{% if isFirstImport %}

{% endif %}
{% endpersist %}

---

## Flashcards

> [!tip]- How to add flashcards
> Add 1-3 flashcards for key findings, methodology, or limitations to review later.
> Format: `Q: question :: A: answer`
> These will appear in your weekly spaced repetition review.

Q: What is the main finding of {{title}}? :: A: [The core result or contribution]

Q: What methodology did the authors use? :: A: [Key approach or technique]

Q: What is the main limitation of this work? :: A: [Gap or weakness you noticed]

{% persist "questions" %}{% if isFirstImport %}
- #idea/emerging 
- #idea/question 
{% endif %}
{% endpersist %}

---

## Annotations
{% persist "annotations" %}
{% set newAnnotations = annotations | filterby("date", "dateafter", lastImportDate) %}
{% if newAnnotations.length > 0 %}
### Imported {{importDate | format("YYYY-MM-DD")}}
{% for a in newAnnotations %}
{% if a.annotatedText %}
{% if a.colorCategory == "Yellow" %}{% set label = "Key-Claim" %}
{% elif a.colorCategory == "Red" %}{% set label = "Critique" %}
{% elif a.colorCategory == "Green" %}{% set label = "Evidence" %}
{% elif a.colorCategory == "Blue" %}{% set label = "Method" %}
{% elif a.colorCategory == "Purple" %}{% set label = "Definition" %}
{% elif a.colorCategory == "Orange" %}{% set label = "Follow-Up" %}
{% else %}{% set label = "Highlight" %}
{% endif %}
> [!quote]+ {{label}} — p. {{a.page}}
> {{a.annotatedText}}
{% if a.comment %}
>
> **↳** {{a.comment}}
{% endif %}
{% endif %}
{% endfor %}
{% endif %}
{% endpersist %}