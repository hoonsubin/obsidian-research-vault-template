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
created: "{{importDate | format("YYYY-MM-DD")}}"
aliases: []
tags:
  - literature-note
{% for t in tags %}  - "{{t.tag}}"
{% endfor %}
---

# {{title}}

> [!abstract]- Abstract
> {{abstractNote}}

**Authors:** {{authors}} · **Year:** {{date | format("YYYY")}} · **Journal:** {{publicationTitle}}
**DOI:** [{{DOI}}](https://doi.org/{{DOI}}) · **Zotero:** [Open in Zotero]({{desktopURI}})

---

## Summary
{% persist "summary" %}{% if isFirstImport %}
> [!faq]- FAQ
> 3–5 sentences in your own words. Write this AFTER reading.

{% endif %}
{% endpersist %}

---

## Key Contributions
{% persist "contributions" %}{% if isFirstImport %}
> [!faq]- FAQ
> What does this paper add that did not exist before?

{% endif %}
{% endpersist %}

---

## Methodology
{% persist "methodology" %}{% if isFirstImport %}
> [!faq]- FAQ
> How was the work done? What assumptions are baked in?

{% endif %}
{% endpersist %}

---

## Findings
{% persist "findings" %}{% if isFirstImport %}
> [!faq]- FAQ
> Main results. Be specific — numbers and comparisons matter.

{% endif %}
{% endpersist %}

---

## Limitations & Critiques
{% persist "limitations" %}{% if isFirstImport %}
> [!faq]- FAQ
> What did the authors not address? What would you push back on?

{% endif %}
{% endpersist %}

---

## Connections
{% persist "connections" %}{% if isFirstImport %}
> [!faq]- FAQ
> Link to related literature notes, permanent notes, MOCs, or ideas.

{% endif %}
{% endpersist %}

---

## Questions & Follow-Ups
{% persist "questions" %}{% if isFirstImport %}
> [!faq]- FAQ
> Things to chase down, or open questions this paper raised.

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