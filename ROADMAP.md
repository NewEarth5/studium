# Roadmap

Adopted 2026-12-06 (replaces the former `TODO.txt`).

Working name: **studium** (prefix `stu`), free on CTAN as a package id and
as a file name on 2026-12-06. Final choice before 0.8.0.

## Bundle layout after 0.8.0

Three levels at most: the main package loads groups, groups load leaf
modules, every leaf can also be loaded alone. Shared machinery lives in
internal base files that users do not load directly.

| File | Level | Contains | Loads |
|---|---|---|---|
| `studium.sty` | main | `modules={...}` option (default: all), `\stusetup` | core + chosen groups/leaves |
| `studium-core.sty` | base | keys, messages, words and translations, sizes, utilities | nothing heavy, no layout |
| `studium-floatbase.sty` | base (internal) | placement keys, caption format, numbering, lists, float sizes | core, caption |
| `studium-floats.sty` | group | figure + table | the two leaves below |
| `studium-figure.sty` | leaf | figures, subfigures, image include | floatbase, graphicx, subcaption (svg on demand) |
| `studium-table.sty` | leaf | tables | floatbase, array/tabularray, xcolor[table], multirow |
| `studium-code.sty` | leaf | listings, pseudocode, inline code | floatbase, minted or listings |
| `studium-math.sty` | leaf | equations, theorem-like environments | core, amsmath, amsthm |
| `studium-refs.sty` | leaf | `\sturef`, cleveref setup | core, cleveref |
| `studium-bib.sty` | leaf | bibliography categories | core, biblatex |
| `studium-units.sty` | leaf | siunitx additions, imperial units | core, siunitx |
| `studium-chem.sty` | leaf | chemistry | core, chemmacros, mhchem |
| `studium-glossary.sty` | leaf | glossary, acronyms, symbols | core, glossaries |
| `studium-title.sty` | leaf | title data, PDF metadata | core |
| `studium-report.cls` | class | layout, sectioning, title page | `studium` |
| `studium-beamer.cls` | class | beamer theme | core, title, refs, code, math, units |
| `studium-kreport.cls` | class | scrreprt-based report | `studium` |

Rule for further splits: split where the dependencies differ (a table
module loads table packages, a figure module loads graphics packages).
Code that has no dependency of its own (captions, subfigure widths,
numbering) goes into an internal base file, not into a public module.

---

## 0.7.5 (in progress)

Unchanged from the former TODO.txt except where marked.

### Package

- [x] Better and more consistent size controls
  - [x] Make the default size of commands a package option (text, none, a dimension, etc.)
  - [x] Make all sizes a percentage of `\textwidth` (width) or `\textheight` (height) for figures, subfigures, tables, listings, etc.
  - [x] Make the size base of a command an option in the clist to override the package default
  - [x] Commands with several sizes (subfigures, tables, etc.): sizes add up to 100% of the usable space after padding when the base is text

- [x] Make commands consistent
  - [x] Optional first argument that is a clist
  - [x] Label as a key of the clist
  - [x] Same place for mandatory and optional arguments across all commands
  - [x] Trailing optional argument (position) only read when it touches the closing brace (a `[` starting the next line is text)
  - [x] `*` for no toc/lof/lot/lol on all relevant commands

- [x] Package options
  - [x] Change every package's default options with `<package>={<options>}`
  - [x] Make hyperref options actually affect the document
  - [x] `\mypackagesetup{...}` to set the same keys after loading

- [x] Improve robustness
  - [x] Self-sustaining package (no exterior includes), unused imports removed (bbm, enumitem, mhchem, multirow, upgreek kept until the 0.8.0 module split, decided 2026-12-06)
  - [x] Error and warning messages
  - [x] Every command key validated, with an error or warning
  - [x] Error message when mypseudocode is used without clrscode3e
  - [x] `\NeedsTeXFormat` set to the oldest LaTeX actually tested (e-type expl3 functions need a 2023 kernel), with an l3build config that tests it (CI job "Oldest LaTeX": the demos typeset with TeX Live 2023)

- [ ] Improve unit and value typesetting
  - [ ] An equivalent of siunitx (or an addition to it) for imperial units
  - [ ] Improve/simplify the siunitx interface
  - [ ] Unit standard setting (imperial or metric) with automatic conversion, unit mapping tables and rounding settings
- [ ] Hooks for overrides

- [ ] LPPL 1.3c notice ("or any later version") and copyright line at the top of every source file

### Report class

- [x] Make commands consistent
  - [x] Optional first argument that is a clist
  - [x] Label as a key of the clist
  - [x] Same place for mandatory and optional arguments across all commands
  - [x] `*` for no toc/lof/lot/lol on all relevant commands

- [ ] Class options
  - [x] Change every package's default options with `<package>={<options>}`
  - [ ] Annex sectioning per level: `sectioning={..., annex={part=..., ...}}`

- [ ] Layout options
  - [ ] Interline spacing (default, double, or a dimension)
  - [ ] Paper size
  - [ ] Margins
  - [ ] One-sided or two-sided
  - [ ] Print or screen mode

- [x] Improve robustness
  - [x] Self-sustaining class
  - [x] Error and warning messages
  - [x] Every command key validated

- [ ] Hooks for overrides

- [ ] LPPL 1.3c notice

---

## 0.8.0 Foundations (breaking, done once before 1.0)

### Package

- [ ] Naming
  - [ ] Confirm the name (CTAN package id and file search) and the prefix
  - [ ] Rename files, `\stu...` commands, keys, messages, colours (`studium-...`), internals (`\__studium_...`), counters
  - [ ] Commands that replace a LaTeX command keep the LaTeX name (`\chapter`, `figure`); only new commands get the prefix
  - [ ] Update tests, demos, `.cwl` files, README and CHANGELOG

- [ ] Create the files of [Bundle layout](#bundle-layout-after-080)
  - [ ] Every leaf loads alone (`\usepackage{studium-table}` works without `studium.sty`), with one l3build test per leaf loaded alone
  - [ ] Groups (`studium-floats`) only load their leaves; no groups of groups
  - [ ] Commands of a module that is not loaded give an error naming the module
  - [ ] Same version and date in every file; `\RequirePackage{studium-core}[<date>]` catches mixed versions; l3build `tag` updates them all
  - [ ] Module settings through `\stusetup{<module>={...}}` rather than load options (no option clashes)

- [ ] Standard LaTeX underneath
  - [ ] Floats on `figure`/`table` and `\caption`, the caption package for the look; listing float with newfloat
  - [ ] Standard `\listoffigures`, `\listoftables`, list of listings
  - [ ] Reference names from the counter (`\@currentcounter`), labels kept as typed
  - [ ] Equations on the standard `equation` counter (`\eqref` and `align` work)
  - [ ] Labels compatible with cleveref

### Report class

- [ ] Sectioning on the standard commands (class)
  - [ ] `\part`, `\chapter`, `\section`, ... keep their syntax (`*`, `[short]`, `{title}`); an optional argument containing `=` is read as keys: `\chapter[label=intro, toc={Short}]{Title}`
  - [ ] Built on the original commands (`\NewCommandCopy`), so `.toc`, PDF bookmarks, `\chaptermark`, hyperref and tagging keep working
  - [ ] Look with titlesec/titletoc (or `\@startsection`), no hand-made `\vspace` headings
  - [ ] Numbering from the highest level used: `structure=auto|part|chapter|section` (default auto); the source scan only for auto
  - [ ] Remove `\mypart`, `\mychapter`, ... (no deprecation needed before 1.0)
  - [ ] Standard `\tableofcontents` and lists with the same look and keys (`*` = no TOC line, `label=`)
  - [ ] Annexes on `\appendix`: letters, page numbering a, b, ...

- [ ] Dependencies only when needed
  - [ ] `code=minted|listings|auto` (auto: minted when shell-escape is on, otherwise listings)
  - [ ] svg, chemmacros, mhchem, bbm, upgreek only with their module or option
  - [ ] babel not loaded when babel or polyglossia already is; language from the class options
  - [ ] biblatex style as an option (numeric, authoryear, ieee, apa, ...); `\addbibresource` left to the user or a key
  - [ ] geometry and the `\hypersetup` look moved to the class; hyperref loaded as late as possible
  - [ ] `\pagenumbering` no longer redefined

---

## 0.8.5 Features

### Package

- [ ] Program include works as intended
  - [ ] Colours
  - [ ] Line numbers
  - [ ] Inline code `\stucode[<language>]{...}`

- [ ] Tables easier to read and write
  - [ ] Column type that always takes a percentage of the width
  - [ ] Have `siunitx` compatibility with S column type
  - [ ] Create N and U column types that are right and left aligned respectively, and wrap in `siunitx`'s `\num` and `\unit`
  - [ ] Better colour controls, with no colours as the default
  - [ ] `firstrow` consistent with multicolumns and multirows (real row number, pattern kept)
  - [ ] Easy line styles between rows and columns (dotted, dashed, ...)
  - [ ] Built with tabularray, tabularx, array, arydshln, etc.
  - [ ] Clearer overfull row warnings
  - [ ] Create custom \toprule, \midrule, and \bottomrule to make their differences clearer

- [ ] Page split into columns with figures, text, etc. on either side
  - [ ] Environment that splits a page (no page break inside)
  - [ ] Everything behaves correctly inside (except footnotes)
  - [ ] Floats stay inside their column
  - [ ] Nesting or n columns with sizes
  - [ ] Replaces mysub and mysubfigure: the figure command works inside it

- [ ] Figures of any content
  - [ ] TikZ, pgfplots, `\includepdf` pages, text
  - [ ] Make `\stuinclude` compatible with `\includepdf`

- [ ] Bibliography
  - [ ] Remove empty bib warnings
  - [ ] Easier custom reference types
  - [ ] Easier custom reference categories
  - [ ] Several `.bib` files support

- [ ] Glossary and acronyms
  - [ ] Environment with a sub-element per entry
  - [ ] List of symbols / nomenclature
  - [ ] Make it have a `.bib` style implementation?

- [ ] Theorem-like environments
  - [ ] definition, theorem, lemma, example, remark, proof
  - [ ] localised
  - [ ] numbered like other objects

- [ ] Draft mode
  - [ ] label names in the margin
  - [ ] DRAFT watermark
  - [ ] `\stutodo{...}` that adds red text to the location and can have a list of TODOs?
  - [ ] optional line numbers

- [ ] Public word interface `\stusetword[<language>]{<word>}{<text>}`
  - [ ] add languages
  - [ ] changes words

- [ ] Organisation profiles
  - [ ] `profile=<name>` loads `studium-<name>.cfg`
  - [ ] logo, unit or company name, colours, words, title page defaults
  - [ ] a template `.cfg`
  - [ ] ULiege as its own profile, without logo files that cannot be relicensed

### Report class

- [ ] List-of separators between parts/chapters (spacing, names or nothing)

- [ ] Title page
  - [ ] Uses the title data of `studium-title` (also fills pdftitle/pdfauthor)
  - [ ] Custom role names (professor, assistant, supervisor, manager, ...), gender, etc.
  - [ ] Background image option (`\stubgimage{}`)
  - [ ] Spacing scales with paper size
  - [ ] Style 1 cut-off for long lists ("et al.")

- [ ] Front matter
  - [ ] acknowledgements
  - [ ] dedication
  - [ ] declaration of authorship
  - [ ] keywords
  - [ ] second-language abstract
  - [ ] list of abbreviations
  - [ ] executive summary

- [ ] Localisation
  - [ ] indentation
  - [ ] decimal separator
  - [ ] SI defaults

- [ ] Sectioning
  - [ ] keep headings off the bottom of a page with a minimum of lines after them (mostly done by 0.8.0)
  - [ ] class option?

- [ ] Page numbering continues across annexes inserted in the middle

- [ ] Presentation (may be moved to `studium-kreport.cls`)
  - [ ] Main and secondary colour options (defaults = current look)
  - [ ] Header and footer on every page, with commands for part/chapter name and number, page number
  - [ ] `\markboth` in headings so `\leftmark`/`\rightmark` work (free from 0.8.0)

- [ ] Word or page count report:
  - [ ] In the log
  - [ ] Recap/stats page command only visible in draft mode
  - [ ] Different stats with and without listofs, titlepage, abstract, introduction, conclusion? (may need to add custom \conclusion), annexes, bibliography, etc. 

---

## 0.9.0 Documentation and metadata

- [ ] User manual `studium-doc.tex` -> `studium-doc.pdf` (l3doc or a plain class), built by `l3build doc`

- [ ] README.md for users: purpose, author and contact, licence, requirements, install

- [ ] One `.cwl` per module

- [ ] Remove documentation.txt (replaced by the manual)

- [ ] Engine support list

- [ ] Tagged PDF (needs the standard sectioning and floats of 0.8.0)

- [ ] Accessibility (PDF/UA-2)

## 0.9.5 New classes `[NEW]`

- [ ] `studium-beamer.cls`
  - [ ] beamer + core, title, refs, code, math, units (objects as non-floating blocks)
  - [ ] title slide from the title data
  - [ ] profile colours

- [ ] `studium-kreport.cls`
  - [ ] scrreprt + the same modules
  - [ ]`\RedeclareSectionCommand`, scrlayer-scrpage, tocbasic
  - [ ] makes nicer reports to "sell"

- [ ] `studium-thesis.cls`
  - [ ] thesis + the same modules?
  - [ ] adds and respects all of the thesis guidelines

## 1.0.0 CTAN

- [ ] `uploadconfig` in build.lua (pkg, version, author, `license = "lppl1.3c"`, summary, ctanPath, repository, bugtracker)

- [ ] `l3build ctan`: zip with top directory `studium`, README, sources, PDF manual; no `.git`, `.github`, `.vscode`, `build/`; LF line endings

- [ ] Upload with `l3build upload`, always from the same email address

- [ ] TeX Live and MiKTeX pick it up from CTAN

---

## Supported languages

english, german, french, dutch, spanish, italian, portuguese, russian
