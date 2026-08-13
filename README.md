# Econ 566 — Term Paper

**Replace this file with a paragraph describing your own project: the question, the policy, and the
data.** One paragraph is enough. It is the first thing read when the repository is opened.

---

## Getting started

1. Click **Use this template → Create a new repository** at the top of the template repository page.
2. Name it `econ566-yourlastname`, and set visibility to **Private**.
3. **Confirm it is private.** Open your repository's main page and check that the word **Private**
   appears next to its name. If it says Public, go to **Settings → General → Danger Zone → Change
   visibility**. A repository created from a public template does not always come out private.
4. Go to **Settings → Collaborators → Add people** and add **`danacandersen`**, by the date on the
   course page. Adding me sends an invitation I have to accept, and invitations expire after seven
   days. Check back a day or two later: if it still says *Pending invite*, email me.
5. Clone it to your computer. [GitHub Desktop](https://desktop.github.com) is the easiest route and
   avoids the command line entirely.
6. Compile `paper/paper.tex` before changing anything, so you know your setup works.

## What is in here

```
paper/       paper.tex and references.bib — the manuscript
code/        analysis scripts
data/        data, or a note saying where it came from
AI_USE.md    your statement on AI use — update it as you work
```

## Compiling the paper

From inside `paper/`:

```
pdflatex paper
bibtex   paper
pdflatex paper
pdflatex paper
```

Three LaTeX passes in total: one before BibTeX and two after. The repeated runs are how LaTeX
resolves citations, cross-references, and page numbers. Most editors (TeXstudio, VS Code with LaTeX
Workshop, TeXShop) do this for you with one button.

If you have not installed LaTeX yet, get [MacTeX](https://tug.org/mactex/) or
[TeX Live](https://tug.org/texlive/). It is a large download and then everything works offline. If
you cannot get a local installation working, use Overleaf's free tier to write and download the
`.tex` into your repository folder as you go — but do that regularly rather than at the end, so the
history reflects your work. Do not spend more than an evening fighting an installation; email me.

**Commit the compiled `paper.pdf` along with the source.** Both are wanted: the PDF is what gets
read, the source is what makes it reproducible.

If you change `\bibliographystyle` to a journal style such as `aer.bst`, **commit the `.bst` file
too**, or the bibliography will not build on anyone else's machine.

## Generating tables from your analysis

`code/make_table.R` shows the mechanic worth adopting: the script writes a `.tex` table, and
`paper/paper.tex` pulls it in with

```latex
\IfFileExists{tables/results.tex}{\input{tables/results}}{}
```

Change the analysis and the paper updates, instead of leaving a stale number behind. Run it once to
see it work:

```r
install.packages(c("here", "modelsummary", "tinytable"))
source("code/make_table.R")
```

Everything reported in the paper should trace back to code in this repository.

## Committing

**Commit as you go, not at the end.** Aim for something small after each working session. Good commit
messages are short and factual:

```
Added first-stage regression
Rewrote introduction
Fixed sample restriction in cleaning script
```

With GitHub Desktop: write the summary, click **Commit to main**, then **Push origin**. The push is
what makes it visible.

## A note on data

Large files do not belong in Git. If your raw data is more than about 50 MB, commit the script that
downloads or builds it instead, and describe the source in `data/README.md`.

**GitHub refuses any single file over 100 MB, and deleting it afterwards does not fix it** — the file
stays in the history and your pushes keep failing. Never add a file that large. If you already have
and your pushes are rejected, email me before trying to repair it yourself.
