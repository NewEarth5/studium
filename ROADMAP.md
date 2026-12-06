# Roadmap

Adopted 2026-12-06 (replaces the former `TODO.txt`). Revised 2026-12-06
after the roadmap brainstorm.

Working name: **studium** (prefix `stu`), free on CTAN as a package id and
as a file name on 2026-12-06. Final choice before 0.8.0.

## Goals

Every feature is judged against three goals:

1. **Faster to write and read**: short, predictable commands, little boilerplate.
2. **One change, whole document**: every look decision lives in one place
   (options, styles, values file, symbols file).
3. **Scientific conventions by default**: the default output follows the
   usual rules (ISO 80000, SI brochure, ISO 7144, APA/IEEE habits), with a
   document-wide key to change each of them.

## Bundle layout after 0.8.0

One CTAN package holding every file; any module can be loaded alone. Three
levels at most: the main package loads groups, groups load leaf modules.
Shared machinery lives in internal base files that users do not load
directly.

| File | Level | Contains | Loads |
|---|---|---|---|
| `studium.sty` | main | `modules={...}` option (default: all), `\stusetup` | core + chosen groups/leaves |
| `studium-core.sty` | base | keys, styles, messages, words and translations, sizes, dates, utilities | nothing heavy, no layout |
| `studium-floatbase.sty` | base (internal) | placement keys, caption format, source line, numbering, lists, float sizes | core, caption |
| `studium-floats.sty` | group | figure + table | the two leaves below |
| `studium-figure.sty` | leaf | figures, subfigures, image include | floatbase, graphicx, subcaption (svg on demand) |
| `studium-table.sty` | leaf | tables, table notes | floatbase, array, tabularx, booktabs, xcolor[table], multirow, threeparttable |
| `studium-columns.sty` | leaf | independent and flowing columns | floatbase, varwidth, multicol |
| `studium-data.sty` | leaf | tables and plots from CSV files | table, figure, pgfplots, csvsimple-l3 |
| `studium-code.sty` | leaf | listings, pseudocode, inline code | floatbase, minted or listings |
| `studium-math.sty` | leaf | equations, notation commands, "where" lists | core, amsmath, mathtools |
| `studium-theorem.sty` | leaf | theorem-like environments | core, amsthm |
| `studium-refs.sty` | leaf | `\sturef`, cleveref setup | core, cleveref |
| `studium-bib.sty` | leaf | bibliography categories and styles | core, biblatex |
| `studium-units.sty` | leaf | values file, unit systems, conversion | core, siunitx |
| `studium-chem.sty` | leaf | chemistry | core, chemmacros, mhchem |
| `studium-glossary.sty` | leaf | glossary, acronyms, nomenclature (symbol, definition, unit) | core, glossaries-extra |
| `studium-callout.sty` | leaf | callout boxes | core, tcolorbox |
| `studium-check.sty` | leaf | document checks | core |
| `studium-title.sty` | leaf | title data, revisions, PDF metadata | core |
| `studium-report.cls` | class | standard scientific report | `studium` |
| `studium-kreport.cls` | class | presentation report (scrreprt) | `studium` |
| `studium-thesis.cls` | class | thesis | `studium` |
| `studium-beamer.cls` | class | beamer theme | core, title, refs, code, math, units, glossary |

Rule for further splits: split where the dependencies differ. Code that has
no dependency of its own (captions, subfigure widths, numbering) goes into an
internal base file, not into a public module.

Rule for classes: **package = content** (objects, references, units,
values, glossary, theorems, checks), available in every class. **Class =
page, structure and look**, with its own rules and features.

---

## 0.7.5 (in progress)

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

- [ ] Values and units
  - [ ] Values file: `\stuvalue{<name>}{<number>}{<unit>}[uncertainty=, symbol=, name=]`, loaded with `\stuvalues{<file>}`
  - [ ] Numbers only; a text value gives an error
  - [ ] Recall: `\val{g}`, `\valnum{g}`, `\valunit{g}`, `\val[uncertainty]{g}`
  - [ ] Computed values: `expr={m * g}` with `\fpeval`
  - [ ] Imperial units declared as siunitx units (work in `\qty` and `S` columns)
  - [ ] Unit systems: document option `units=SI|imperial|<custom>`, per-command `system=`, for values from the file and values typed directly
  - [ ] `\stunewunitsystem{<name>}{<unit> = {<target>, <factor>[, offset=]}, ...}`; compound units converted unit by unit; temperature offsets only for lone units, `difference` key for temperature differences
  - [ ] `display=converted|original|both`; rounding to the input's significant figures, `precision=` override
  - [ ] Simplified siunitx interface

- [ ] Hooks for overrides
  - [ ] Hook names fixed once: `stu/<object>/before`, `stu/<object>/after`, `stu/caption`, `stu/titlepage`, ...
  - [ ] Listed in the manual and tested

- [x] LPPL 1.3c notice ("or any later version") and copyright line at the top of every source file

### Report class

- [x] Make commands consistent
  - [x] Optional first argument that is a clist
  - [x] Label as a key of the clist
  - [x] Same place for mandatory and optional arguments across all commands
  - [x] `*` for no toc/lof/lot/lol on all relevant commands

- [x] Class options
  - [x] Change every package's default options with `<package>={<options>}`
  - [x] Annex sectioning per level: `sectioning={..., annex={part=..., ...}}`

- [ ] Layout options
  - [ ] Interline spacing (default, double, or a dimension)
  - [ ] Paper size
  - [ ] Margins
  - [ ] One-sided or two-sided
  - [ ] Print or screen mode
  - [ ] Page numbering: `pagenumbering={front=roman, main=arabic, annex=per-annex|continue|alph, bib=continue}`
    - [ ] Front matter in lowercase roman (title page counts as i, not printed)
    - [ ] Annexes as `A-1`, `A-2` (annex letter, dash, arabic page)
    - [ ] Bibliography continues the main matter numbering

- [x] Improve robustness
  - [x] Self-sustaining class
  - [x] Error and warning messages
  - [x] Every command key validated

- [ ] Hooks for overrides

- [x] LPPL 1.3c notice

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

- [ ] Named styles
  - [ ] `\stunewstyle{<name>}{<keys>}`, used with `style=<name>` on every command
  - [ ] Order: object default style, then `style=`, then the command's own keys
  - [ ] Default styles per object type replace scattered defaults (`\stusetup{figure={...}}` edits the `figure` style)

- [ ] Standard LaTeX underneath
  - [ ] Floats on `figure`/`table` and `\caption`, the caption package for the look; listing float with newfloat
  - [ ] Standard `\listoffigures`, `\listoftables`, list of listings
  - [ ] Reference names from the counter (`\@currentcounter`), labels kept as typed
  - [ ] Equations on the standard `equation` counter (`\eqref` and `align` work)
  - [ ] Labels compatible with cleveref

- [ ] Conventions as document-wide defaults
  - [ ] Caption position by type: `caption={position={table=above, figure=below, program=above}}`, per command `caption-position=`
  - [ ] References: `ref={name=full|abbrev, capitalise=true|false|start}` ("Figure 3", "Fig. 3"), non-breaking space, per command override
  - [ ] Decimal separator and digit grouping from the document language (siunitx `locale`)
  - [ ] Upright units and constants, italic variables
  - [ ] Units in table headers and axis labels in one form: `units-label=slash|parens|brackets` ("Time / s", "Time (s)", "Time [s]"), default slash (ISO 80000-1)

- [ ] Table engine
  - [ ] booktabs required; `\toprule`, `\midrule`, `\bottomrule`, `\cmidrule` keep their names and take thickness and colour from the table style

- [ ] `alt=` key on figures, stored for tagging

### Report class

- [ ] Sectioning on the standard commands (class)
  - [ ] `\part`, `\chapter`, `\section`, ... keep their syntax (`*`, `[short]`, `{title}`); an optional argument containing `=` is read as keys: `\chapter[label=intro, toc={Short}]{Title}`
  - [ ] Built on the original commands (`\NewCommandCopy`), so `.toc`, PDF bookmarks, `\chaptermark`, hyperref and tagging keep working
  - [ ] Look with titlesec/titletoc (or `\@startsection`), no hand-made `\vspace` headings
  - [ ] Numbering from the highest level used: `structure=auto|part|chapter|section` (default auto); the source scan only for auto
  - [ ] Remove `\mypart`, `\mychapter`, ... (no deprecation needed before 1.0)
  - [ ] Standard `\tableofcontents` and lists with the same look and keys (`*` = no TOC line, `label=`)
  - [ ] Annexes on `\appendix`: letters, page numbering as chosen in 0.7.5
  - [ ] `\frontmatter`, `\mainmatter`, `\backmatter` (book names); automatic switch when the user does not write them

- [ ] Dependencies only when needed
  - [ ] `code=minted|listings|auto` (auto: minted when shell-escape is on, otherwise listings)
  - [ ] svg, chemmacros, mhchem, bbm, upgreek only with their module or option
  - [ ] babel not loaded when babel or polyglossia already is; language from the class options
  - [ ] biblatex style as an option; `\addbibresource` left to the user or a key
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
  - [ ] `siunitx` compatibility with the S column type
  - [ ] N and U column types (right and left aligned) wrapping `\num` and `\unit`
  - [ ] Better colour controls, with no colours as the default
  - [ ] `firstrow` consistent with multicolumns and multirows (real row number, pattern kept)
  - [ ] Easy line styles between rows and columns (dotted, dashed, ...)
  - [ ] Built with array, tabularx, booktabs, colortbl, multirow, arydshln, xltabular
  - [ ] Clearer overfull row warnings
  - [ ] Table notes: `note={...}` (general "Note.") and `notes={a=..., b=...}` with `\tnote{a}`; markers `alph|num|symbol`; threeparttable(x)

- [ ] Source line on figures and tables
  - [ ] `source={...}`, `source-type=original|adapted|reprinted|data` (translated prefixes)
  - [ ] Document keys `source={position=below|caption, font=, prefix=}`
  - [ ] Never in the list of figures; under the table after the notes

- [ ] Tables and plots from data files
  - [ ] `\stutable[file=<csv>, columns={...}]{<caption>}`
  - [ ] `\stuplot[file=<csv>, x=, y=, xlabel=, ylabel=]{<caption>}` in the document's style (fonts, units labels from `units-label`)

- [ ] Columns (replaces "page split into columns")
  - [ ] Independent columns `stucolumns`, `\stunextcolumn` between columns
    - [ ] Objects inside keep number, caption, label, list entry
    - [ ] `position=t|b|h` moves the object to the top/bottom of its own column; `p` warns and falls back to `h`
    - [ ] `widths={60,40}`, `widths=auto` (natural width, varwidth), mixed; `height=` optional with an overflow warning
    - [ ] Nesting
  - [ ] Flowing columns `stuflow` (multicol): text runs across columns
    - [ ] Objects placed `h`, or `t`/`b` of the whole block
    - [ ] `columns=n` or `widths={...}`, `width=` (default text width)
  - [ ] Subfigures and sub-tables work inside both column types (a subfigure group is one object of its column; columns do not replace subfigures)

- [ ] Figures of any content
  - [ ] TikZ, pgfplots, `\includepdf` pages, text
  - [ ] Make `\stuinclude` compatible with `\includepdf`

- [ ] Notation commands
  - [ ] `\vect`, `\mat`, `\tensor`, `\unitvect` with one look setting (`vector=bold|arrow|underline`)
  - [ ] ISO 80000-2 upright `\diff`, `\e`, `\i`, `\j`, `\transp`, `\conj`
  - [ ] `\abs`, `\norm`, `\set`, `\eval` with auto-sized delimiters

- [ ] "where" lists after equations
  - [ ] `stuwhere` environment with `\sym{<symbol>}{<description>}{<unit>}`
  - [ ] `where={style=block|inline, unit=parens|brackets|comma|none, show=all|new|none}`, document wide or per list
    - [ ] `show=all`: every symbol printed
    - [ ] `show=new`: only symbols not yet explained earlier in the document (the list disappears, "where" included, when nothing is new)
    - [ ] `show=none`: nothing printed, the symbols only go to the nomenclature
  - [ ] Every `\sym` adds its symbol to the nomenclature (`add=false` turns it off)
  - [ ] `\sym{F}` alone fetches description and unit from the nomenclature
  - [ ] `\sym[key=<entry>]` uses an existing nomenclature entry by its key, when the key differs from the printed symbol (e.g. `key=f-res` for $F_\mathrm{res}$)

- [ ] Uncertainties: one format `uncertainty=compact|separate`, used by `\val` and S columns

- [ ] Bibliography
  - [ ] Remove empty bib warnings
  - [ ] Easier custom reference types
  - [ ] Easier custom reference categories
  - [ ] Several `.bib` files support
  - [ ] Style presets: IEEE, APA 7, Harvard, Vancouver, ISO 690

- [ ] Glossary, acronyms and nomenclature
  - [ ] glossaries-extra underneath, `\printunsrtglossary` (no external tool); studium sorts entries itself (accent folding); optional `engine=bib2gls`
  - [ ] Terms, acronyms, nomenclature (symbol, definition, unit) in every class
  - [ ] `\stusymbol{F}{force}{\newton}[group=latin]`, grouped lists (Latin, Greek, subscripts, constants)
  - [ ] Acronyms expanded at first use
  - [ ] Entries in a file, same idea as the values file

- [ ] Theorem-like environments
  - [ ] definition, theorem, lemma, corollary, example, remark, proof (amsthm)
  - [ ] Localised names
  - [ ] Numbered like other objects; `label=` and `title=` keys; `\sturef` names them
  - [ ] `\stunewtheorem{<name>}{style=plain|definition|remark}` for user types
  - [ ] Boxed look in kreport and beamer, plain in report

- [ ] Checks (independent of draft mode)
  - [ ] `check=true|false|{<check>=false, ...}`; warnings in the log, on the recap page in draft mode
  - [ ] `unreferenced`, `unused-labels`, `missing-refs`, `alt-text`, `lonely-child`, `unused-acronyms`, `caption-period`, `caption-position`, `float-distance`, `todo`
  - [ ] Values whose `symbol=` is missing from the nomenclature; `\tnote` without a note
  - [ ] `symbol-unit`: the same symbol used with two different units (on by default)
  - [ ] `symbol-description`: the same symbol used with two different descriptions (off by default, can be noisy)

- [ ] Draft mode
  - [ ] Label names in the margin
  - [ ] DRAFT watermark
  - [ ] `\stutodo{...}` in red, with a list of TODOs
  - [ ] Optional line numbers
  - [ ] Recap page: check results, TODOs, counts

- [ ] Word and page counts
  - [ ] Page counts per region (front, main, annexes, bibliography), exact on every engine
  - [ ] LuaLaTeX: exact count of typeset words, per section
  - [ ] pdfLaTeX/XeLaTeX: texcount when shell-escape is on, otherwise page counts only and a note
  - [ ] Keys to include/exclude front matter, annexes, bibliography, captions
  - [ ] In the log and on the draft recap page

- [ ] Splitting large documents: `\stuinput{<file>}` that also compiles alone (subfiles-like)

- [ ] Quotes: csquotes `\enquote` set up per language

- [ ] Public word interface `\stusetword[<language>]{<word>}{<text>}`
  - [ ] Add languages
  - [ ] Change words

- [ ] Organisation profiles
  - [ ] `profile=<name>` loads `studium-<name>.cfg`
  - [ ] Logo, unit or company name, colours, words, title page defaults
  - [ ] A template `.cfg`
  - [ ] ULiege as its own profile, without logo files that cannot be relicensed

### Report class

- [ ] Title page
  - [ ] Uses the title data of `studium-title` (also fills pdftitle/pdfauthor)
  - [ ] Custom role names (professor, assistant, supervisor, manager, ...), gender, etc.
  - [ ] Spacing scales with paper size
  - [ ] Style 1 cut-off for long lists ("et al.")

- [ ] Front matter
  - [ ] Acknowledgements
  - [ ] Keywords
  - [ ] Nomenclature and list of abbreviations

- [ ] Localisation
  - [ ] Indentation
  - [ ] Decimal separator
  - [ ] SI defaults

- [ ] Sectioning
  - [ ] Keep headings off the bottom of a page with a minimum of lines after them (mostly done by 0.8.0)

- [ ] Page numbering continues across annexes inserted in the middle

- [ ] `\markboth` in headings so `\leftmark`/`\rightmark` work (free from 0.8.0)

---

## 0.9.0 Documentation and metadata

- [ ] User manual `studium-doc.tex` -> `studium-doc.pdf` (l3doc or a plain class), built by `l3build doc`
- [ ] README.md for users: purpose, author and contact, licence, requirements, install
- [ ] One `.cwl` per module
- [ ] VS Code snippets for LaTeX Workshop next to the `.cwl` files
- [ ] Template files (`template-report.tex`, `template-thesis.tex`, ...) in the CTAN zip
- [ ] Remove documentation.txt (replaced by the manual)
- [ ] Engine support list
- [ ] Tagged PDF (needs the standard sectioning and floats of 0.8.0), using the `alt=` texts
- [ ] Accessibility (PDF/UA-2)

## 0.9.5 New classes

Shared by every class: all package features (objects, values and units,
nomenclature, glossary, theorems, checks, draft mode, counts).

- [ ] `studium-kreport.cls`: presentation report, "to sell" (moved from the report class)
  - [ ] scrreprt + the same modules; `\RedeclareSectionCommand`, scrlayer-scrpage, tocbasic
  - [ ] Main and secondary colours, profile colours, logos
  - [ ] Header and footer on every page with part/chapter name and number, page number, logo
  - [ ] Title page background image `\stubgimage{}`, fancy title page styles, back cover
  - [ ] Chapter heading styles
  - [ ] List-of separators between parts/chapters (spacing, names or rules)
  - [ ] Executive summary
  - [ ] Callout boxes and boxed theorems in the class colours
  - [ ] Revision table `\sturevision{<version>}{<date>}{<changes>}[author=]`, latest version on the title page, footer and PDF metadata
  - [ ] Document control page (version, status, confidentiality)

- [ ] `studium-thesis.cls`: bachelor, master and PhD theses
  - [ ] Two-sided by default, chapters open on the right, binding offset
  - [ ] Declaration of authorship, dedication, acknowledgements
  - [ ] Jury/committee and supervisors page, custom role names
  - [ ] Abstract in two languages, keywords
  - [ ] Nomenclature and list of abbreviations
  - [ ] Per-institution rules through profiles
  - [ ] Revision table (shared with kreport)
  - [ ] Bibliography per chapter as an option; publications list; CV page

- [ ] `studium-beamer.cls`
  - [ ] beamer + core, title, refs, code, math, units, glossary (objects as non-floating blocks)
  - [ ] Title slide from the title data, section slides
  - [ ] Profile colours, footline with progress
  - [ ] Appendix slides not counted in the total
  - [ ] Handout mode and notes

## 1.0.0 CTAN

- [ ] `uploadconfig` in build.lua (pkg, version, author, `license = "lppl1.3c"`, summary, ctanPath, repository, bugtracker)
- [ ] `l3build ctan`: one zip with top directory `studium` holding every module, README, sources, PDF manual; no `.git`, `.github`, `.vscode`, `build/`; LF line endings
- [ ] Upload with `l3build upload`, always from the same email address
- [ ] TeX Live and MiKTeX pick it up from CTAN

---

## Supported languages

english, german, french, dutch, spanish, italian, portuguese, russian
