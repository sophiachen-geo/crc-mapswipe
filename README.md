# Designing Humanitarian Mapping Projects in Canada

*A methodological and technical guide to creating MapSwipe and HOT Tasking Manager projects.*
Canadian Red Cross — Missing Maps.

The guide is published as a website on GitHub Pages. Chapters are Markdown pages. Worked examples are
Jupyter notebooks: readers see the code and its results on the site, and can run them in Colab, in Binder
or on their own computer.

**Site:** https://sophiachen-geo.github.io/crc-mapswipe/ (live once Pages is switched on, see [Publishing](#publishing))

## What's in the Repo

```
_quarto.yml                    site settings and sidebar (= reading order)
index.qmd                      title page and Introduction
guide/                         chapters 1–5, Steps 0–2, 10 and 11
guide/step-3/                  Step 3 overview and one page per Step A–I
running.qmd                    "How to run the code" page for readers
tutorials/*.ipynb              runnable worked examples, saved WITH their outputs
_filters/run-buttons.lua       adds the Colab / Binder / Download buttons to each notebook page
styles.scss                    site styling
requirements.txt               packages the notebooks need (used by Binder and local installs)
.github/workflows/publish.yml  builds the site and deploys it to GitHub Pages
```

## Editing a Chapter

Each chapter is a `.qmd` file: ordinary Markdown with a short header.

```
---
title: "Step F: Empty Land"
subtitle: "Where Would Mapping Activities Be Unlikely to Identify Relevant Features?"
---
```

- `##` headings become entries in the page's "On this page" menu.
- Titles and headings use title case, with a colon (not a dash) between a step number and its name, e.g. `Step F: Empty Land`.
- Boxes: `::: {.callout-note}` … `:::` (also `callout-tip`, `callout-warning`). The first `##` line inside sets the box title.
- Link to another chapter by its file, e.g. `[Step 2](../step-2-mapping-gap-analysis.qmd)`. Quarto turns it into the right web link.
- A new chapter must also be added to the sidebar in `_quarto.yml`.

## Adding a Runnable Notebook

1. Create a notebook in `tutorials/`, for example `tutorials/03-completeness.ipynb`.
2. Make the **first cell a Raw cell** with the page title and summary:
   ```
   ---
   title: "Example 3: Measuring Estimated Completeness"
   description: "One sentence on what the reader will do."
   ---
   ```
3. Write it as steps: a Markdown cell with a `## Step N: …` heading and a short explanation,
   then the code.
4. Make the notebook **runnable on its own**. Colab and Binder open one notebook at a time,
   so load data from a URL or recreate it in the notebook. Don't rely on another notebook's variables.
5. Add any new packages to `requirements.txt`. If Colab might not have a package, add a
   `%pip install -q <package>` cell near the top (see Example 2, Step 0).
6. **Restart the kernel, Run All, and save.** The site shows the outputs saved in the notebook.
   The build does not re-run anything.
7. Add the notebook to the sidebar in `_quarto.yml` under `Worked examples`.

The Colab, Binder and Download buttons appear on every notebook page automatically.
A chapter can link to a notebook the same way it links to another chapter, e.g. `[Example 1](../tutorials/01-tile-grid.ipynb)`.

### Optional Cell Settings

Put these comment lines at the very top of a code cell:

| Line | Effect on the site |
|---|---|
| `#\| code-fold: true` | Code collapsed behind a "Code" toggle (good for chart styling or setup) |
| `#\| code-summary: "…"` | Label on that toggle |
| `#\| output: false` | Hides the cell's output (e.g. noisy install logs) |
| `#\| echo: false` | Shows only the output, not the code |
| `#\| fig-alt: "…"` | Alt text for a chart, read by screen readers |

## Previewing Locally

Install [Quarto](https://quarto.org/docs/get-started/), then from the repo folder run:

```bash
quarto preview
```

This opens the site in your browser and reloads it whenever you save a file.

## Publishing

`.github/workflows/publish.yml` runs on every push to `main`. It renders the site with Quarto
and deploys it to GitHub Pages. Pull requests get a build check only, which catches broken pages before merging.

**One-time setup:** go to the repository's **Settings → Pages**, and under *Build and deployment → Source*
choose **GitHub Actions**. Then push to `main` (or open the **Actions** tab and run *Publish site*).

The Colab and Binder buttons open the notebooks on the `main` branch. They work once the notebooks are on `main`
and the repository is public. To point them at a different branch or repository, change `run-buttons:` in `_quarto.yml`.
