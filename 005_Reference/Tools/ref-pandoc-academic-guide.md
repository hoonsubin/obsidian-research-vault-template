---
title: "Pandoc Markdown for Academic Writing: A Comprehensive Syntax Guide"
author:
last-updated: 2026-04-21
tags:
  - ref/tool
---

# Introduction

Pandoc Markdown is a superset of standard CommonMark/GitHub Markdown extended with
constructs specifically designed for academic and scientific publishing. When converted
to LaTeX via Pandoc, every syntax element below maps directly to a corresponding LaTeX
command or environment. This guide covers every construct relevant to academic writing,
from YAML frontmatter to raw LaTeX passthrough blocks.

The core principle: **write content in Markdown, configure output in YAML, and delegate
all typesetting to LaTeX**. Pandoc is the bridge between the two layers.

---

# 1. YAML Frontmatter

The YAML block opens and closes with `---` and must be the very first thing in the file.
It is the control panel for the entire document — metadata, layout, bibliography,
fonts, and LaTeX package injection all live here.

## 1.1 Essential Metadata

```yaml
---
title: "Full Paper Title: With Subtitle if Needed"
author:
  - "Author One"
  - "Author Two"
date: "April 2026" # or use \today for LaTeX compile-time date
abstract: |
  Multi-line abstract text goes here.
  Use the pipe (|) for block scalars.
keywords: [keyword1, keyword2, keyword3]
lang: en
---
```

## 1.2 Document Class and Layout

```yaml
---
documentclass: scrartcl # article | book | report | scrartcl | memoir
classoption:
  - a4paper
  - 12pt
  - twoside
geometry:
  - left=25mm
  - right=25mm
  - top=30mm
  - bottom=30mm
  - headsep=15mm
fontsize: 12pt
linestretch: 1.5 # line spacing (1.5 = one-and-a-half)
indent: true # paragraph indentation
pagestyle: headings # empty | plain | headings | fancy
---
```

## 1.3 Font Configuration (XeLaTeX / LuaLaTeX)

```yaml
---
mainfont: "TeX Gyre Termes" # serif body font
sansfont: "Helvetica Neue"
monofont: "JetBrains Mono"
mathfont: "STIX Two Math"
fontenc: T1 # for pdflatex
---
```

## 1.4 Bibliography

```yaml
---
bibliography: references.bib # path to .bib file
biblatex: true # use BibLaTeX + biber (for LaTeX output)
# — OR for non-LaTeX output —
csl: apa.csl # Citation Style Language file
link-citations: true # hyperlink inline citations to bibliography
reference-section-title: "References"
nocite: "@*" # include all .bib entries (full bibliography)
---
```

## 1.5 Table of Contents

```yaml
---
toc: true # generate table of contents
toc-depth: 3 # heading levels to include (1–6)
lof: true # list of figures
lot: true # list of tables
---
```

## 1.6 LaTeX Preamble Injection

Inject arbitrary LaTeX into the preamble without touching the template:

```yaml
---
header-includes:
  - \usepackage{booktabs}
  - \usepackage{amsmath}
  - \usepackage{cleveref}
  - \usepackage{float}
  - \floatplacement{figure}{H}
  - |
    \usepackage[
      style=apa,
      backend=biber,
      maxcitenames=2
    ]{biblatex}
---
```

## 1.7 Custom Template Variables

When using a custom `--template`, you can define arbitrary YAML fields and reference
them as `$fieldname$` in the template:

```yaml
---
supervisor: "Prof. Dr. Jane Smith"
institution: "University of Vienna"
chair: "Department of Management"
---
```

---

# 2. Document Structure

## 2.1 Headings

```markdown
# Level 1 — \section{} in article / \chapter{} in book

## Level 2 — \subsection{}

### Level 3 — \subsubsection{}

#### Level 4 — \paragraph{}

##### Level 5 — \subparagraph{}
```

### Heading Attributes

```markdown
# Unnumbered Section {.unnumbered}

# Section With Explicit Label {#sec:intro}

# Unnumbered and Unlisted {.unnumbered .unlisted}
```

Cross-reference a section label with `@sec:intro` (requires `pandoc-crossref`).

## 2.2 Paragraphs and Line Breaks

```markdown
A blank line separates paragraphs. No special syntax needed.

A backslash at the end of a line\
forces a line break within the same paragraph.

Two spaces at the end of a line  
also forces a line break (less recommended — invisible).
```

## 2.3 Horizontal Rules

```markdown
---

---

---
```

All three produce `\rule` or `\hrule` in LaTeX output.

---

# 3. Inline Formatting

```markdown
_italic text_ → \textit{}
**bold text** → \textbf{}
**_bold italic_** → \textbf{\textit{}}
~~strikethrough~~ → \sout{} (requires ulem package)
`inline code` → \texttt{}
[Small caps]{.smallcaps} → \textsc{}
[Underline]{.underline} → \underline{}
```

Superscript and subscript (requires `superscript` Pandoc extension):

```markdown
H~2~O → H\textsubscript{2}O
x^2^ → x\textsuperscript{2}
```

---

# 4. Mathematics

Pandoc passes all LaTeX math through verbatim. Any `amsmath` environment works.

## 4.1 Inline Math

```markdown
The equation $E = mc^2$ describes mass-energy equivalence.

The standard deviation is $\sigma = \sqrt{\frac{1}{N}\sum_{i=1}^N (x_i - \mu)^2}$.
```

## 4.2 Display (Block) Math

```markdown
$$
\int_0^\infty e^{-x^2}\,dx = \frac{\sqrt{\pi}}{2}
$$
```

## 4.3 Numbered Equations with pandoc-crossref

```markdown
$$
y = \beta_0 + \beta_1 x_1 + \beta_2 x_2 + \varepsilon
$$ {#eq:regression}

As shown in @eq:regression, the model includes two predictors.
$$
```

## 4.4 Multi-line Aligned Equations

```markdown
$$
\begin{aligned}
  f(x) &= (x+1)^2 \\
       &= x^2 + 2x + 1
\end{aligned}
$$
```

## 4.5 Theorem Environments (Raw LaTeX)

Standard Markdown cannot express theorem environments — use raw LaTeX passthrough:

````markdown
```{=latex}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}{Lemma}
\newtheorem{definition}{Definition}
```

```{=latex}
\begin{theorem}
For all integers $n > 2$, there are no positive integer solutions to
$x^n + y^n = z^n$.
\end{theorem}
```
````

---

# 5. Citations and Bibliography

Requires a `.bib` file and either `--citeproc` (any output) or `--biblatex` (LaTeX only).

## 5.1 Citation Syntax

```markdown
Parenthetical citation:
This effect was documented [@smith2023].

Multiple citations:
[@smith2023; @jones2022; @doe2021]

With page locator:
[@smith2023, p. 45]
[@smith2023, pp. 33–35]
[@smith2023, ch. 2]

With prefix and suffix:
[see @smith2023, pp. 12–15, for a detailed treatment]

Author-in-text (maps to \textcite in BibLaTeX):
@smith2023 argues that this is the case.

Suppress author (year only, maps to \autocite\*):
This was shown [-@smith2023].

Combine author-in-text with locator:
@smith2023 [p. 45] makes this explicit.
```

## 5.2 Bibliography Placement

Place the bibliography exactly where you want it:

```markdown
# References

::: {#refs}
:::
```

Without this div, Pandoc appends the bibliography at the document end.

## 5.3 Nocite (Include Uncited Sources)

```yaml
---
nocite: |
  @smith2023, @jones2022
---
```

Include every entry in the `.bib` file:

```yaml
nocite: "@*"
```

## 5.4 BibLaTeX-Specific Commands (Raw Inline LaTeX)

When `--biblatex` is used, force specific BibLaTeX commands:

```markdown
`\parencite{smith2023}`{=latex} → (Smith, 2023)
`\textcite{smith2023}`{=latex} → Smith (2023)
`\footcite{smith2023}`{=latex} → footnote citation
`\citetitle{smith2023}`{=latex} → title only
`\citeyear{smith2023}`{=latex} → year only
`\citeauthor{smith2023}`{=latex} → author only
```

---

# 6. Figures

## 6.1 Basic Figure

```markdown
![Caption text for the figure.](figures/plot.pdf)
```

## 6.2 Figure with Width Control

```markdown
![Caption text.](figures/plot.pdf){width=80%}
![Caption text.](figures/plot.pdf){width=12cm}
```

## 6.3 Cross-Referenced Figure (pandoc-crossref)

```markdown
![Results by treatment group.](figures/results.pdf){#fig:results width=90%}

As shown in @fig:results, the treatment effect is significant.
```

Renders to `\ref{fig:results}` in LaTeX output.

## 6.4 Figure Placement

Control float placement via `header-includes`:

```yaml
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H} # H = here, exactly
    # h = approximately here
    # t = top of page
    # b = bottom of page
    # p = separate float page
```

## 6.5 Multi-Panel Figure (Raw LaTeX)

````markdown
```{=latex}
\begin{figure}[H]
  \centering
  \begin{subfigure}{0.48\textwidth}
    \includegraphics[width=\linewidth]{figures/panel_a.pdf}
    \caption{Panel A: Control group}
    \label{fig:panel-a}
  \end{subfigure}
  \hfill
  \begin{subfigure}{0.48\textwidth}
    \includegraphics[width=\linewidth]{figures/panel_b.pdf}
    \caption{Panel B: Treatment group}
    \label{fig:panel-b}
  \end{subfigure}
  \caption{Comparison of control and treatment conditions.}
  \label{fig:comparison}
\end{figure}
```
````

---

# 7. Tables

## 7.1 Pipe Table (Recommended)

```markdown
| Variable  |   N |  Mean |   SD |  Min |   Max |
| :-------- | --: | ----: | ---: | ---: | ----: |
| Age       | 120 |  34.2 |  8.4 |   18 |    67 |
| Income    | 118 | 52400 | 1200 | 8000 | 98000 |
| Education | 120 |  14.3 |  2.1 |    8 |    22 |

: Descriptive statistics for the sample. {#tbl:descriptive}
```

Alignment: `:---` = left, `---:` = right, `:---:` = center.

## 7.2 Cross-Referenced Table

```markdown
: Sample characteristics by group. {#tbl:sample}

| Group     |   N | Mean Age |
| :-------- | --: | -------: |
| Control   |  60 |     33.1 |
| Treatment |  60 |     35.3 |

Results are reported in @tbl:sample.
```

## 7.3 Grid Table (Complex Headers)

Grid tables support multi-line cells and merged headers:

```markdown
+---------------+---------------+--------------------+
| Fruit | Price | Advantages |
+===============+===============+====================+
| Bananas | $1.34 | - built-in wrapper |
| | | - bright color |
+---------------+---------------+--------------------+
| Oranges | $2.10 | - cures scurvy |
+---------------+---------------+--------------------+
```

## 7.4 Publication-Quality Tables

Add `booktabs` to `header-includes` — Pandoc's LaTeX writer automatically uses
`\toprule`, `\midrule`, `\bottomrule` from this package:

```yaml
header-includes:
  - \usepackage{booktabs}
```

## 7.5 Complex Tables (Raw LaTeX)

For tables with multirow/multicolumn cells or `longtable` environments:

````markdown
```{=latex}
\begin{table}[H]
\centering
\caption{ISO 56002 and ISO 30401 clause dependency mapping.}
\label{tbl:iso-mapping}
\begin{tabularx}{\textwidth}{lXX}
\toprule
\textbf{Phase} & \textbf{ISO 56002 Clause} & \textbf{ISO 30401 Dependency} \\
\midrule
Plan  & 4.1 Context     & \S4.4 KMS scope       \\
Do    & 8.3 Innovation  & \S6.3 Knowledge flows \\
Check & 9.1 Monitoring  & \S9.1 KM evaluation   \\
Act   & 10.2 Improvement & \S10 Improvement      \\
\bottomrule
\end{tabularx}
\end{table}
```
````

---

# 8. Footnotes

## 8.1 Inline Footnote

```markdown
This is a claim that needs clarification.^[This is the footnote text,
which can be as long as needed and will appear at the bottom of the page.]
```

## 8.2 Reference-Style Footnote

```markdown
This is the main text.[^fn1]

[^fn1]:
    This is the footnote content. It can span multiple lines
    if the continuation lines are indented by four spaces.
    It can also include **formatting** and `code`.
```

---

# 9. Lists

## 9.1 Unordered Lists

```markdown
- First item
- Second item
- Third item with a longer description that continues
  on the next line, indented to align with the text above
```

## 9.2 Ordered Lists

```markdown
1. First step
2. Second step
3. Third step

(a) Lettered item
(b) Second lettered item

i. Roman numeral
ii. Second roman numeral
```

## 9.3 Definition Lists

```markdown
Knowledge Management
: The systematic process of creating, capturing, distributing,
and effectively using organizational knowledge.

Innovation Management
: A structured approach to steering the innovation process from
idea generation through to implementation.
```

## 9.4 Tight vs. Loose Lists

A list is **tight** (no spacing between items) when items have no blank lines between them.
A **loose** list (blank lines between items) wraps each item in a paragraph:

```markdown
Tight list (no blank lines):

- Item one
- Item two

Loose list (blank lines between items — each item becomes a paragraph):

- Item one with more text that benefits from paragraph spacing

- Item two with its own paragraph context
```

---

# 10. Block Quotations

```markdown
> "The aim of innovation is not a static conversion of input into output
> but a dynamic transmutation of ignorance into knowledge and of impotence
> into power."
>
> — Peter Drucker, _Landmarks of Tomorrow_ (1959)
```

Nested blockquotes:

```markdown
> Outer blockquote.
>
> > Inner nested blockquote.
```

---

# 11. Code Blocks

## 11.1 Fenced Code Block

````markdown
```python
def calculate_cohens_d(group1, group2):
    pooled_std = ((group1.std()**2 + group2.std()**2) / 2) ** 0.5
    return (group1.mean() - group2.mean()) / pooled_std
```
````

## 11.2 With Line Numbers and Caption (Listings)

Pass `--listings` to Pandoc and use `header-includes: - \usepackage{listings}`:

````markdown
```{#lst:analysis .python caption="Cohen's d calculation"}
def cohens_d(g1, g2):
    return (g1.mean() - g2.mean()) / pooled_std(g1, g2)
```
````

---

# 12. Cross-References (pandoc-crossref)

Install `pandoc-crossref` and add `--filter pandoc-crossref` to your build command.

## 12.1 Reference Syntax

```markdown
@fig:label → Figure 1
@tbl:label → Table 1
@eq:label → Equation 1
@sec:label → Section 1
@lst:label → Listing 1
```

## 12.2 Section Cross-Reference

```markdown
## Methodology {#sec:methodology}

As described in @sec:methodology, the approach is...
```

Enable automatic section labeling in YAML:

```yaml
autoSectionLabels: true
```

## 12.3 Multiple References

```markdown
See @fig:results and @fig:diagnostics for the visual summary.
See @tbl:sample, @tbl:descriptive, and @tbl:regression for all tables.
```

## 12.4 pandoc-crossref YAML Configuration

```yaml
---
figureTitle: "Figure"
tableTitle: "Table"
listingTitle: "Listing"
figPrefix: "Fig."
eqnPrefix: "Eq."
tblPrefix: "Table"
secPrefix: "Section"
lstPrefix: "Listing"
autoSectionLabels: true
chapters: false # set true for book class (chapter-prefixed numbering)
---
```

---

# 13. Raw LaTeX Passthrough

## 13.1 Block Passthrough

For any LaTeX construct Markdown cannot express:

````markdown
```{=latex}
\begin{theorem}
Every bounded sequence in $\mathbb{R}^n$ has a convergent subsequence.
\end{theorem}
```
````

````markdown
```{=latex}
\begin{tikzpicture}
  \node[rectangle, draw] (A) {ISO 56002};
  \node[rectangle, draw, right=of A] (B) {ISO 30401};
  \draw[->] (A) -- node[above]{depends on} (B);
\end{tikzpicture}
```
````

## 13.2 Inline Passthrough

```markdown
Insert a page break here: `\newpage`{=latex}

Use a specific command: `\textsc{small caps}`{=latex}

Horizontal space: `\hspace{2cm}`{=latex}
```

## 13.3 Conditional Raw LaTeX (HTML-safe)

Raw blocks are silently **dropped** for non-LaTeX output formats. This means a
single `.md` file can produce both a clean HTML page and a typeset PDF — raw LaTeX
blocks appear only in the PDF pipeline.

---

# 14. Divs and Spans (Custom Environments)

Pandoc's fenced divs (`:::`) can map to LaTeX environments via custom templates or filters.

## 14.1 Abstract

```markdown
::: {.abstract}
This paper investigates the structural gap between ISO 56002 and ISO 30401.
:::
```

## 14.2 Custom Environment via Raw LaTeX

```markdown
::: {#refs}
:::
```

This specific div tells Pandoc where to place the bibliography.

## 14.3 Inline Span Attributes

```markdown
[highlighted text]{.mark}
[custom class text]{.myclass}
[text with id]{#myid}
```

---

# 15. Links and Cross-References

## 15.1 Hyperlinks

```markdown
[Link text](https://pandoc.org)

[Link with title](https://pandoc.org "Pandoc Homepage")

<https://pandoc.org> (autolink — URL becomes clickable)
```

## 15.2 Internal Document Links

```markdown
See the [Methodology section](#sec:methodology) for details.

[Jump to Table 1](#tbl:descriptive)
```

## 15.3 Hyperref Configuration (YAML)

```yaml
---
colorlinks: true
linkcolor: blue
citecolor: blue
urlcolor: teal
---
```

---

# 16. Images with Captions

## 16.1 Captioned Figure

A Markdown image with alt text renders as a LaTeX `figure` environment with a caption
when the image is alone in a paragraph:

```markdown
![This caption appears below the figure in the PDF.](figures/diagram.pdf)
```

## 16.2 Uncaptioned Image (Inline)

To suppress the figure environment and render the image inline without a caption,
wrap it in a span or remove the alt text:

```markdown
![ ](figures/logo.png){width=3cm}
```

---

# 17. The Complete Build Pipeline

## 17.1 Markdown → LaTeX (BibLaTeX workflow)

```bash
pandoc paper.md \
  --from=markdown \
  --to=latex \
  --standalone \
  --template=my-template.tex \
  --biblatex \
  --toc \
  --filter pandoc-crossref \
  --output=paper.tex
```

## 17.2 LaTeX → PDF (compile with biber)

```bash
latexmk -xelatex paper.tex
```

## 17.3 Markdown → PDF (CiteProc, one step)

```bash
pandoc paper.md \
  --citeproc \
  --bibliography=references.bib \
  --csl=apa.csl \
  --toc \
  --filter pandoc-crossref \
  --pdf-engine=xelatex \
  --output=paper.pdf
```

## 17.4 Multi-File Document

Concatenate multiple Markdown files in order:

```bash
pandoc frontmatter.md introduction.md methodology.md \
       results.md discussion.md conclusion.md \
  --from=markdown \
  --to=latex \
  --template=my-template.tex \
  --biblatex \
  --toc \
  --filter pandoc-crossref \
  --output=full-paper.tex
```

## 17.5 Makefile for Automation

```makefile
SRC     = main.md content.md
TMPL    = expose-template.tex
BIB     = references.bib
OUT_TEX = output/paper.tex
OUT_PDF = output/paper.pdf

PANDOC_FLAGS = \
    --from=markdown \
    --to=latex \
    --template=$(TMPL) \
    --biblatex \
    --toc \
    --filter pandoc-crossref

.PHONY: all tex pdf clean

all: pdf

tex: $(OUT_TEX)

$(OUT_TEX): $(SRC) $(TMPL)
    pandoc $(SRC) $(PANDOC_FLAGS) --output=$@

pdf: $(OUT_TEX)
    latexmk -xelatex -output-directory=output $(OUT_TEX)

clean:
    latexmk -C -output-directory=output
    rm -f $(OUT_TEX)
```

---

# 18. Quick Reference Card

| Element          | Pandoc Markdown Syntax   | LaTeX Output                        |
| :--------------- | :----------------------- | :---------------------------------- |
| Bold             | `**text**`               | `\textbf{text}`                     |
| Italic           | `*text*`                 | `\textit{text}`                     |
| Small caps       | `[text]{.smallcaps}`     | `\textsc{text}`                     |
| Inline code      | `` `code` ``             | `\texttt{code}`                     |
| Footnote         | `text^[note]`            | `\footnote{note}`                   |
| Inline math      | `$x^2$`                  | `$x^2$`                             |
| Display math     | `$$…$$`                | `\[…\]`                           |
| Section          | `## Title {#sec:id}`     | `\subsection{Title}\label{sec:id}`  |
| Figure           | `![cap](file){#fig:id}`  | `\begin{figure}…\label{fig:id}`   |
| Table caption    | `: Caption {#tbl:id}`    | `\caption{Caption}\label{tbl:id}`   |
| Cross-ref        | `@fig:id`                | `\ref{fig:id}`                      |
| Citation         | `[@citekey]`             | `\autocite{citekey}`                |
| Author-in-text   | `@citekey`               | `\textcite{citekey}`                |
| Suppress author  | `[-@citekey]`            | `\autocite*{citekey}`               |
| Raw LaTeX block  | ` ```{=latex} `          | verbatim passthrough                |
| Raw LaTeX inline | `` `\cmd`{=latex} ``     | verbatim passthrough                |
| Bibliography     | `::: {#refs}`            | `\printbibliography` (via CiteProc) |
| Page break       | `` `\newpage`{=latex} `` | `\newpage`                          |
| Hard line break  | `\` at end of line       | `\\`                                |
