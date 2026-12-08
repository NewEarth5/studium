# studium / studium-report

`studium.sty` is a LaTeX package for reports (numbered figures, tables,
programs and equations with automatic labels, typed cross-references,
localised words). `studium-report.cls` is a report class built on it (title
pages, adaptive sectioning, annexes, table of contents and lists,
bibliography by category).

Current version: **0.8.1** (in development on the `v0.8.1` branch; last
release 0.8.0, 2026-12-08). See [CHANGELOG.md](CHANGELOG.md) and the roadmap in
[ROADMAP.md](ROADMAP.md).

## Requirements

- LaTeX 2022-06-01 or newer, with TeX Live or MiKTeX. The reference test
  results are generated with the latest TeX Live (see "Testing").
- Compile with `-shell-escape` (minted, and the svg package when `.svg`
  images are used), with Pygments (`pygmentize`, or `latexminted` from
  TeX Live 2024 on) and Inkscape for `.svg` images.
- biber for the bibliography.

```
pdflatex -shell-escape report
biber report
pdflatex -shell-escape report
```

Since 0.7.0 the document is usually final after these two LaTeX runs
(one more when the bibliography categories are listed in the table of
contents, or when a page number in the front matter changes); latexmk and
LaTeX Workshop rerun LaTeX by themselves when needed.

## Using it

Copy `studium.sty`, the `studium-*.sty` modules and `studium-report.cls` next
to your document, or install
them once for all documents with `l3build install` (copies them into your
personal TEXMF tree). Then:

```latex
\documentclass[text={lang=french}]{studium-report}
```

The user manual is `studium-doc.tex` (`l3build doc studium-doc` typesets it
into `demo/studium-doc.pdf`). Every command also has a demo in `demo/`
(`l3build doc` typesets them all). `documentation.txt` is the older,
plain-text reference. Only the
commands starting with `stu` (and the words `\stu...name`) are meant for
documents: see "Naming conventions" at the top of `studium-core.sty`.

`\usepackage{studium}` loads every module (`modules={figure, math}` loads
some); each module also works alone, for example `\usepackage{studium-table}`.
See "Modules" in the user manual.

## Repository layout

| Path | Content |
|---|---|
| `studium.sty`, `studium-*.sty`, `studium-report.cls` | the sources (main package, modules, class) |
| `*.cwl` | TeXstudio completion files |
| `build.lua`, `config-*.lua` | l3build configuration (tests, demos) |
| `testfiles*/` | tests: `.lvt` = test input, `.tlg` = expected log |
| `support/` | files copied next to every test (images, code, bibliography, helper macros) |
| `studium-doc.tex` | the user manual (`l3build doc studium-doc`) |
| `demo/` | one demo document per command (`mydemo.sty` formats them) |
| `perf/` | load and compile time per version (`perf.py`, results in `perf/results/`), whole-report benchmark (`report.py`) |
| `l3build-normalise.lua` | makes the test logs independent of TeX Live/MiKTeX, the OS and minted's version |
| `.github/workflows/` | continuous integration |

## Testing

See [DEVELOPMENT.md](DEVELOPMENT.md) for how l3build works. In short:

```
l3build check                  # every test of every configuration
l3build check -c build         # only the quick single-run tests
l3build check -c config-multirun cls-annex-long   # one test (give its configuration)
l3build saveall                # regenerate every expected result
l3build doc                    # build the user manual and the demos
python3 perf/perf.py --record  # load and demo times of this version
python3 perf/report.py .       # whole-report benchmark (needs perf/report.tex)
```

### Where the reference results come from

The expected logs (`.tlg`) contain messages of other packages, which change
from one TeX Live release to the next. There is therefore one reference:
**the latest TeX Live, on GitHub Actions**. When the tests fail there for a
reason that is not a bug (a package update), run the *Save expected
results* workflow (Actions tab → Run workflow): it regenerates every `.tlg`
and opens a pull request; read its diff and merge it.

Locally, `l3build saveall` does the same on your machine (all
configurations, or `-c <config>` for one). With MiKTeX, local results can
still differ slightly from the TeX Live reference when a package version
differs; see DEVELOPMENT.md, "Windows and MiKTeX".

## Licence

Copyright (C) 2026 Alexandre Lindsey.

This work may be distributed and/or modified under the conditions of the
[LaTeX Project Public License](https://www.latex-project.org/lppl.txt),
either version 1.3c of this license or (at your option) any later version.
It has the LPPL maintenance status "maintained"; the Current Maintainer is
Alexandre Lindsey. The work consists of `studium.sty`, `studium-*.sty`, `studium-report.cls`,
`studium.cwl`, `studium-report.cwl`, `studium-doc.tex` and `documentation.txt`; the demos, tests
and build files of the repository are under the same license.
