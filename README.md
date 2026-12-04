# crc-mapswipe

Step-by-step Python tutorials, published as a website on GitHub Pages.
Each tutorial is a Jupyter notebook: readers see the code and its results on the site,
and can run it themselves in Colab, in Binder or on their own computer.

**Site:** https://sophiachen-geo.github.io/crc-mapswipe/ (live once Pages is switched on, see [Publishing](#publishing))

## What's in the repo

```
_quarto.yml                    site settings and sidebar order (= tutorial order)
index.qmd                      home page
running.qmd                    "How to run the code" page for readers
tutorials/*.ipynb              the tutorials, saved WITH their outputs
_filters/run-buttons.lua       adds the Colab / Binder / Download buttons to each tutorial
styles.scss                    site styling
requirements.txt               packages the tutorials need (used by Binder and local installs)
.github/workflows/publish.yml  builds the site and deploys it to GitHub Pages
```

## Adding a tutorial

1. Create a notebook in `tutorials/`, for example `tutorials/03-my-topic.ipynb`.
2. Make the **first cell a Raw cell** with the page title and summary:
   ```
   ---
   title: "3 · My topic"
   description: "One sentence on what the reader will do."
   ---
   ```
3. Write it as steps: a Markdown cell with a `## Step N — …` heading and a short explanation,
   then the code. Each `##` heading becomes an entry in the page's "Steps" menu.
4. Make the notebook **runnable on its own**. Colab and Binder open one notebook at a time,
   so load data from a URL or recreate it in the notebook. Don't rely on another notebook's variables.
5. Add any new packages to `requirements.txt`. If Colab might not have a package, add a
   `%pip install -q <package>` cell near the top (see tutorial 2, Step 0).
6. **Restart the kernel, Run All, and save.** The site shows the outputs saved in the notebook.
   The build does not re-run anything.
7. Add the notebook to the sidebar in `_quarto.yml` under `Tutorials`, and to the table in `index.qmd`.

The Colab, Binder and Download buttons appear on every notebook page automatically.

### Optional cell settings

Put these comment lines at the very top of a code cell:

| Line | Effect on the site |
|---|---|
| `#\| code-fold: true` | Code collapsed behind a "Code" toggle (good for chart styling or setup) |
| `#\| code-summary: "…"` | Label on that toggle |
| `#\| output: false` | Hides the cell's output (e.g. noisy install logs) |
| `#\| echo: false` | Shows only the output, not the code |
| `#\| fig-alt: "…"` | Alt text for a chart, read by screen readers |

In Markdown cells, `::: {.callout-tip}` … `:::` makes a highlighted box (also `callout-note` and `callout-warning`).

## Previewing locally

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
