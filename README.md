# Econ 566 — Term Paper

**Replace this file with a paragraph describing your own project: the question, the policy, and the
data.** One paragraph is enough. It is the first thing read when the repository is opened.

---

## Getting started

1. Click **Use this template → Create a new repository** at the top of the template repository page.
2. Name it `econ566-yourlastname`, and set visibility to **Private**. This matters: your meeting
   transcripts will be stored here.
3. Go to **Settings → Collaborators → Add people** and add **`danacandersen`**. Do this by
   **September 29**.
4. Clone it to your computer. [GitHub Desktop](https://desktop.github.com) is the easiest route and
   avoids the command line entirely.
5. Compile `paper/paper.tex` before changing anything, so you know your setup works.

## What is in here

```
paper/       paper.tex and references.bib — the manuscript
code/        analysis scripts
data/        data, or a note saying where it came from
meetings/    transcripts of topic meetings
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

Three passes after bibtex. The repeated runs are how LaTeX resolves citations, cross-references, and
page numbers. Most editors (TeXstudio, VS Code with LaTeX Workshop, TeXShop) do this for you with one
button.

If you have not installed LaTeX yet, get [MacTeX](https://tug.org/mactex/) or
[TeX Live](https://tug.org/texlive/). It is a large download and then everything works offline.

## Committing

**Commit as you go, not at the end.** The history of this repository is part of what is evaluated:
it shows how the paper developed across the term. A repository where everything appears the day
before the deadline will be read in that light.

Aim for something small after each working session. Good commit messages are short and factual:

```
Added first-stage regression
Rewrote introduction
Fixed sample restriction in cleaning script
Notes from Oct 20 meeting
```

With GitHub Desktop: write the summary, click **Commit to main**, then **Push origin**. The push is
what makes it visible.

## A note on data

Large files do not belong in Git. If your raw data is more than about 50 MB, commit the script that
downloads or builds it instead, and describe the source in `data/README.md`. Anything you can
regenerate from code does not need to be stored.

Everything reported in the paper should trace back to code in this repository.
