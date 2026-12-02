# University of Galway Quarto poster template

A simple [Quarto](https://quarto.org) template for **A1 portrait PDF posters** in University of Galway colours. It's built for interim reports on health data science projects, written in R Markdown style and rendered from RStudio with one click.

| Worked example (`poster-example.qmd`) | Starting template (`poster-template.qmd`) |
|:----------------------------------:|:----------------------------------:|
| ![](images/preview-example.png) | ![](images/preview-template.png) |

The example uses NHANES data to outline a diabetes risk-prediction project. It shows:

- ggplot2 figures in the University palette,
- **gtsummary** and **gt** tables,
- a participant flowchart made with the **flowchart** package (tidyverse-style pipes),
- numbered equations written in LaTeX maths syntax,
- citations, a reference list and footnotes,
- a declaration of generative AI use (GAIDeT).

------------------------------------------------------------------------

## 1. Getting started

**You need:** R (4.3 or later), RStudio (2024.12 or later), and Quarto 1.6 or later. RStudio includes Quarto. You do **not** need LaTeX, because Quarto creates the PDF with [Typst](https://typst.app), which comes with Quarto.

1.  Download this repository: click **Code ▸ Download ZIP** on GitHub and unzip it. If you use Git, you can clone it instead.
2.  Open `galway-quarto-poster.Rproj` in RStudio.
3.  Open `install-packages.R` and click **Source**. You only need to do this once.
4.  Open `poster-example.qmd` and click **Render**. The A1 PDF opens when it's ready.
5.  Rename `poster-template.qmd` to your tailored file name (e.g. `msc-hds-poster-aoife-amit.qmd`) and start editing.

## 2. What's in the folder

```         
├── poster-template.qmd     ← start here: a skeleton poster with guidance
├── poster-example.qmd      ← worked example (NHANES diabetes model)
├── references.bib          ← your references (BibTeX)
├── csl/                    ← citation styles: vancouver.csl (default), harvard.csl
├── R/poster-helpers.R      ← Galway colours, theme_poster(), gt_poster(), fc_poster()
├── images/logo.png         ← REPLACE with the official University logo
├── install-packages.R      ← installs the R packages
└── _extensions/galway-poster/   ← the poster design (you shouldn't need to edit it)
```

## 3. Changing the poster settings (the YAML header)

All settings are at the top of the `.qmd` file:

``` yaml
title: "Your project title goes here"
subtitle: "Interim report - MSc Health Data Science"
author:
  - name: Student 1 Name
    affiliation: School of Mathematical and Statistical Sciences, University of Galway
  - name: Student 2 Name
    affiliation: School of Mathematical and Statistical Sciences, University of Galway
format: galway-poster-typst      # do not change
poster:
  logo: images/logo.png
  size: a1                       # a0, a1, a2, a3 ...
  landscape: false               # true for landscape
  fontsize: 24pt                 # body text size
  column-gutter: 1.8cm           # gap between columns
  footer: "MSc Health Data Science · Interim report · Month Year"
  contact: "your.email@universityofgalway.ie"
  # header-colour: maroon        # optional colour changes, see palette below
  # accent-colour: magenta
  # heading-colour: deep
bibliography: references.bib
csl: csl/vancouver.csl           # or csl/harvard.csl
```

When authors have different affiliations, numbers are added automatically.

**Paper size:** A1 portrait is the default. For A0, use `size: a0` and `fontsize: 30pt` (roughly ×1.25 for everything).

## 4. Columns

The poster has **2 equal columns** by default. Each `::: {.column}` block is one column:

``` markdown
:::: {.columns}

::: {.column width="50%"}
## Background
Left column text...
:::

::: {.column width="50%"}
## Results
Right column text...
:::

::::
```

- **Number of columns:** add or remove `::: {.column}` blocks (e.g. three blocks give three columns).
- **Relative widths:** change the `width` values. `60%`/`40%`, `3`/`2` and `3fr`/`2fr` all give a 3:2 split. Leave `width` out for equal columns.
- **Full-width sections:** put content outside any `:::: {.columns}` block.
- You can use several column blocks one after another. The example ends with a 40%/60% row for *Next steps* and *References*.
- Gap between columns: `column-gutter` in the YAML, or for one block only: `:::: {.columns gutter="3cm"}`.

> **Leave a blank line before and after every `:::` line**, otherwise the layout breaks.

## 5. Markdown cheat-sheet

| You want | Write |
|------------------------------------|------------------------------------|
| Section heading | `## Methods` |
| Sub-heading | `### Data source` |
| Bold / italic | `**bold**`, `*italic*` |
| Citation | `[@steyerberg2014]`, or several: `[@R; @tidyverse]` |
| Reference list | `::: {#refs}` then `:::` on the next line (where the list should go) |
| Footnote | `text^[The footnote text.]` or `text[^1]` with `[^1]: The note.` elsewhere |
| Inline maths | `$p_i$`, `$\hat{\beta}$`, `$\alpha = 0.05$` |
| Numbered equation | `$$ y = \beta_0 + \beta_1 x $$ {#eq-model}` |
| Refer to it | `@eq-model`, `@fig-flow`, `@tbl-desc` |
| Highlight box | `::: {.keybox title="Key message"}` … `:::` (add `colour="aqua"` to change colour) |
| Inline R result | `` `r nrow(data)` `` |
| AI declaration | `::: {.ai-declaration}` … `:::` (small text; see section 6) |

### Figures and tables

Give each code chunk a `label` that starts with `fig-` or `tbl-`, and a caption:

```` markdown
```{r}
#| label: fig-prev
#| fig-cap: "Diabetes prevalence by age group."
#| fig-height: 6
ggplot(data, aes(x, y)) + geom_point() + scale_colour_galway()
```
````

- Figures fill the column width. Change their shape with `fig-height` (in inches; the width is 10). Text size in a figure is set by `theme_poster(base_size = 22)`.
- End any **gt** or **gtsummary** table with `|> gt_poster()` to give it the poster styling.
- End a **flowchart** pipeline with `|> fc_poster() |> fc_draw()`. If boxes look crowded, use `fc_poster(text_size = 16)` or a taller `fig-height`.
- Code is hidden on the poster by default. Add `#| echo: true` to a chunk to show its code.

## 6. Declaration of generative AI use

Every poster should include a short declaration of whether and how generative AI was used. You should discuss all use of generative AI with your supervisor.

1.  Fill in the [GAIDeT Declaration Generator](https://panbibliotekar.github.io/gaidet-declaration) and copy the text it produces.
2.  Paste it into the `ai-declaration` block in your `.qmd`:

``` markdown
::: {.ai-declaration}
Paste your GAIDeT declaration here [@gaidet2026].
:::
```

It is printed in small grey text under the heading *Declaration of generative AI use*:

- **Outside the columns** (as in `poster-template.qmd`), it is pinned to the **bottom-left** of the poster, just above the footnotes. It takes 48% of the poster width.
- **Inside a `::: {.column}` block** (as in `poster-example.qmd`, under *Next steps*), it is printed at that point in the column.

Optional settings: `width="60%"`, or a different heading with `title="AI use statement"`. Cite the taxonomy with `[@gaidet2026]`; the entry is already in `references.bib`.

## 7. University of Galway brand colours

These are available as `galway_colours` in R (e.g. `galway_colours["ocean"]`), based on [University of Galway official brand guidelines](https://www.universityofgalway.ie/internal/marketing/brand/). In the YAML, use the names in the right-hand column.

| Colour             | Hex       | YAML name   |
|--------------------|-----------|-------------|
| Galway Maroon      | `#a80050` | `maroon`    |
| Galway Deep Maroon | `#84003d` | `deep`      |
| Galway Magenta     | `#e6007e` | `magenta`   |
| Ocean blue         | `#0080a3` | `ocean`     |
| Aqua marine        | `#00b1ba` | `aqua`      |
| Spring green       | `#00bf6f` | `green`     |
| Orange             | `#f58e2f` | `orange`    |
| Yellow             | `#ffc72b` | `yellow`    |
| Violet             | `#753abd` | `violet`    |
| Ash                | `#5e514d` | `ash`       |
| Sandstone          | `#c4c0b7` | `sandstone` |

## 8. Troubleshooting

- **The poster runs onto a second page.** Shorten the text, reduce `fig-height` on some figures, or reduce `fontsize` slightly. A poster should be mostly visual anyway.
- **The layout looks wrong or `:::` appears on the poster.** Check for blank lines around every `:::` line, and that every opening `::::`/`:::` has a matching closing one.
- **`could not find function "gt_poster"`.** Make sure the setup chunk includes `source("R/poster-helpers.R")`.
- **A citation shows as `?key`.** The key isn't in `references.bib`, or it's misspelt.
- **Error about `format: galway-poster-typst`.** The `_extensions` folder must be in the same folder as your `.qmd`.
- **Old Quarto.** Check with `quarto::quarto_version()` in R, or *Help ▸ About RStudio*. Update RStudio or install Quarto from <https://quarto.org>.

## 9. Credits and licences

- Typeface: [Inter](https://rsms.me/inter/) by Rasmus Andersson, bundled under the SIL Open Font License (see `_extensions/galway-poster/fonts/OFL.txt`).
- Citation styles from the [Citation Style Language](https://citationstyles.org) project, under CC BY-SA 3.0.
- Colour values from the [University of Galway brand guidelines](https://www.universityofgalway.ie/internal/marketing/brand/). The University name, logo and brand are the University's own. Follow the University's brand guidelines when you use them.
- Example data: the `NHANES` R package (Pruim), derived from the US National Health and Nutrition Examination Survey.
