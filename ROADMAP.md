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
| `studium-columns.sty` | leaf | independent columns | floatbase, varwidth, paracol |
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
| `studium-contrib.sty` | leaf | contributions table | core, title, tikz |
| `studium-report.cls` | class | standard scientific report | `studium` |
| `studium-thesis.cls` | class | thesis | `studium` |
| `studium-kreport.cls` | class | presentation report (scrreprt) | `studium` |
| `studium-beamer.cls` | class | beamer theme | core, title, refs, code, math, units, glossary |

Rule for further splits: split where the dependencies differ. Code that has
no dependency of its own (captions, subfigure widths, numbering) goes into an
internal base file, not into a public module.

Rule for classes: **package = content** (objects, references, units,
values, glossary, theorems, checks), available in every class. **Class =
page, structure and look**, with its own rules and features.

## Version plan

| Version | Theme |
|---|---|
| 0.7.5 | Sizes, consistent commands, options, robustness, values and units, page numbering (in progress) |
| 0.8.0 | Rename and split into modules; faster commands and clearer messages |
| 0.8.1 | Standard floats and references |
| 0.8.2 | Standard sectioning in the report class; dependencies only when needed |
| 0.8.3 | Named styles, conventions, localisation, profiles; thesis class created |
| 0.8.4 | Tables, figures and code |
| 0.8.5 | Independent columns, data files and plots |
| 0.8.6 | Mathematics, theorems, glossary and nomenclature |
| 0.8.7 | Bibliography, title data, contributions, front matter; kreport class created |
| 0.8.8 | Checks, draft mode, counts, large documents, callouts |
| 0.8.9 | Beamer class; every class tested with every module |
| 0.9.0 | User manual, README, editor support |
| 0.9.5 | Tagged PDF and accessibility |
| 1.0.0 | CTAN |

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

- [x] Values and units
  - [x] Values file: `\stuvalue[uncertainty=, symbol=, name=]{<name>}{<number or expression>}{<unit>}`, loaded with `\stuvalues{<file>}` (`\myvalue`, `\myvalues` until 0.8.0)
  - [x] Numbers only; a text value gives an error
  - [x] Recall: `\val{g}`, `\valnum{g}`, `\valunit{g}`, `\val[uncertainty]{g}`
  - [x] Computed values: the number argument is an expression (`{m * g}`) evaluated with `\fpeval`
  - [x] Imperial units declared as siunitx units (work in `\qty` and `S` columns)
  - [x] Unit systems: document option `units=SI|imperial|<custom>`, per-command `system=`, for values from the file and values typed directly
  - [x] `\stunewunitsystem{<name>}{<unit> = {<target>, <factor>[, offset=]}, ...}`; compound units converted unit by unit; temperature offsets only for lone units, `difference` key for temperature differences
  - [x] `display=converted|original|both`; rounding to the input's significant figures, `precision=` override
  - [x] Simplified siunitx interface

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

- [x] Layout options
  - [x] Interline spacing (default, double, or a dimension)
  - [x] Paper size
  - [x] Margins
  - [x] One-sided or two-sided
  - [x] Print or screen mode
  - [x] Page numbering: `pagenumbering={front=roman, main=arabic, annex=per-annex|continue|alph, bib=continue}`
    - [x] Front matter in lowercase roman (title page counts as i, not printed)
    - [x] Annexes as `A-1`, `A-2` (annex letter, dash, arabic page)
    - [x] Bibliography continues the main matter numbering

- [x] Improve robustness
  - [x] Self-sustaining class
  - [x] Error and warning messages
  - [x] Every command key validated

- [ ] Hooks for overrides

- [x] LPPL 1.3c notice

---

## 0.8.0 Rename and split (breaking, done once before 1.0)

### Package

- [x] Naming
  - [x] Confirm the name (CTAN package id and file search) and the prefix
  - [x] Rename files, `\stu...` commands, keys, messages, hooks, colours (`studium-...`), internals (`\__studium_...`), counters
  - [ ] Commands that replace a LaTeX command keep the LaTeX name (`\chapter`, `figure`); only new commands get the prefix
  - [x] Update tests, demos, `.cwl` files, README and CHANGELOG

- [x] Create the files of [Bundle layout](#bundle-layout-after-080) (each module is filled in the version that brings its features)
  - [x] Every leaf loads alone (`\usepackage{studium-table}` works without `studium.sty`), with one l3build test per leaf loaded alone
  - [x] Groups (`studium-floats`) only load their leaves; no groups of groups
  - [x] Commands of a module that is not loaded give an error naming the module
  - [x] Same version and date in every file; `\RequirePackage{studium-core}[<date>]` catches mixed versions; l3build `tag` updates them all
  - [ ] Module settings through `\stusetup{<module>={...}}` rather than load options (no option clashes)
  - [ ] Class `modules=` key: each class declares the modules it needs, and class options stop reaching every module (loading only floats, math, refs, bib, units: about -15% per run)
  - [x] Dependencies kept until now (bbm, enumitem, mhchem, multirow, upgreek) moved to the module that needs them
  - [ ] Fix: placement `H` without the code module (only minted loaded the float package, so `[H]` gave "Unknown float option `H'"): `studium-floatbase` loads float; l3build test with `[H]` for each float module loaded alone (figure, table, code)

- [ ] Faster commands (patch ready in the optimisation proposal, about -24% on the document body)
  - [ ] No regular expression compiled per call: `\sturef` type prefix, `\stucleanline`/`\stucleanfirstline`, significant figures; the regexes still needed are compiled once
  - [ ] `\sturef` exact label lookup first, prefix scan only when needed

- [ ] Clearer messages (patch ready in the optimisation proposal; test `pkg-ux-messages`)
  - [ ] Unknown option in any key family: error naming the command, "Did you mean ...?" and the list of valid options
  - [ ] Empty mandatory argument: error instead of empty output
  - [ ] Missing image or program file: error and a framed placeholder, so compilation goes on
  - [ ] Invalid size or placement: error naming the value and what is accepted
  - [ ] Decimal comma accepted in `\stuvalue` and `\stuqty` (`3,14`)
  - [ ] `\sturef`: warning for an unknown type prefix (lists the known ones), "Did you mean ...?" for a near label
  - [ ] Fix: the 17 "Options ignored" warnings on every document (empty option list taken as unknown options)
  - [ ] Fix: `\stucleanline` crash on robust commands (`\textbf`)
  - [ ] Fix: `\stuprogram` reports an unknown option twice
  - [ ] List the new messages in documentation.txt

### Report class

- [x] Renamed `studium-report.cls`; loads `studium`

---

## 0.8.1 Standard floats and references

### Package

- [ ] Floats on `figure`/`table` and `\caption`, the caption package for the look; listing float with newfloat
- [ ] Standard `\listoffigures`, `\listoftables`, list of listings
- [ ] Equations on the standard `equation` counter (`\eqref` and `align` work)
- [ ] Reference names from the counter (`\@currentcounter`), labels kept as typed, compatible with cleveref
- [ ] Sub-floats labelled the LaTeX way: each subfigure/sub-table carries its own `label=` key, so reordering sub-floats keeps every reference pointing at the same content
- [ ] Multiple references and ranges for every reference type: `\sturef{a,b,c}` gives "Figures 2, 4 and 5", consecutive ones "Figures 2 to 4", mixed types grouped ("Figure 2 and Table 1")
- [ ] Reference names set once: `ref={name=full|abbrev, capitalise=true|false|start}` ("Figure 3", "Fig. 3"), non-breaking space, per-command override
- [ ] Equation groups: sub-equations (2a, 2b) as a key on equation environments

---

## 0.8.2 Standard sectioning and dependencies

### Report class

- [ ] Sectioning on the standard commands
  - [ ] `\part`, `\chapter`, `\section`, ... keep their syntax (`*`, `[short]`, `{title}`); an optional argument containing `=` is read as keys: `\chapter[label=intro, toc={Short}]{Title}`
  - [ ] Built on the original commands (`\NewCommandCopy`), so `.toc`, PDF bookmarks, `\chaptermark`, hyperref and tagging keep working
  - [ ] Look with titlesec/titletoc (or `\@startsection`), no hand-made `\vspace` headings
  - [ ] Numbering from the highest level used: `structure=auto|part|chapter|section` (default auto); the source scan only for auto
  - [ ] Remove `\mypart`, `\mychapter`, ... (no deprecation needed before 1.0)
  - [ ] Keep headings off the bottom of a page with a minimum of lines after them
- [ ] Standard `\tableofcontents` and lists with the same look and keys (`*` = no TOC line, `label=`)
- [ ] `\frontmatter`, `\mainmatter`, `\backmatter` (book names); automatic switch when the user does not write them
- [ ] Annexes on `\appendix` and `stuannex`: letters, page numbering as chosen in 0.7.5; numbering continues across annexes inserted in the middle
- [ ] `\markboth` in headings so `\leftmark`/`\rightmark` work

### Package and class

- [ ] Dependencies only when needed
  - [ ] `code=minted|listings|auto` (auto: minted when shell-escape is on, otherwise listings)
  - [ ] svg, chemmacros, mhchem, bbm, upgreek only with their module or option
  - [ ] svg with `inkscapeversion` set, so `inkscape -V` is not run at every compile when Inkscape is missing
  - [ ] Listing boxes without tcolorbox `skins`/TikZ (plain `colback`/border design), and the listing stack (tcolorbox, minted, fvextra) only with the code module
  - [ ] biblatex only when a bibliography is used (`bibliography=false` or the bib module not loaded)
  - [ ] babel not loaded when babel or polyglossia already is; language from the class options
  - [ ] biblatex style as an option; `\addbibresource` left to the user or a key
  - [ ] geometry and the `\hypersetup` look moved to the class; hyperref loaded as late as possible
  - [ ] `\pagenumbering` no longer redefined

---

## 0.8.3 Styles, conventions and localisation

### Package

- [ ] Named styles
  - [ ] `\stunewstyle{<name>}{<keys>}`, used with `style=<name>` on every command
  - [ ] Order: object default style, then `style=`, then the command's own keys
  - [ ] Default styles per object type replace scattered defaults (`\stusetup{figure={...}}` edits the `figure` style)

- [ ] Conventions as document-wide defaults
  - [ ] Caption position by type: `caption={position={table=above, figure=below, program=above}}`, per command `caption-position=`
  - [ ] Decimal separator and digit grouping from the document language (siunitx `locale`)
  - [ ] Upright units and constants, italic variables
  - [ ] Units in labels in one form: `units-label=slash|parens|brackets` ("Time / s", "Time (s)", "Time [s]"), default slash (ISO 80000-1)

- [ ] Dates: `date={style=iso|long|short}` for every date printed (title page, revisions, `\studate{2027-01-10}`), per language

- [ ] Abbreviations `\eg`, `\ie`, `\etal`, `\cf` in one style (italic or not, comma after or not), translated

- [ ] Quotes: csquotes `\enquote` set up per language

- [ ] Public word interface `\stusetword[<language>]{<word>}{<text>}`
  - [ ] Add languages
  - [ ] Change words

- [ ] Organisation profiles (every class)
  - [ ] `profile=<name>` loads `studium-<name>.cfg`
  - [ ] Logo, unit or company name, colours, words, title page defaults
  - [ ] A `.cfg` can override any setting of the class it is loaded with
  - [ ] A template `.cfg`
  - [ ] ULiege as its own profile, without logo files that cannot be relicensed

### Report class

- [ ] Localisation: indentation, decimal separator, SI defaults per language

### Thesis class (new)

- [ ] `studium-thesis.cls` created from the report class code (own file, own rules)
- [ ] Two-sided by default, chapters open on the right, binding offset
- [ ] Per-institution rules through profiles (margins, title page fields)

---

## 0.8.4 Tables, figures and code

### Package

- [ ] Tables easier to read and write
  - [ ] Classic engine: array, tabularx, booktabs, colortbl, multirow, arydshln, xltabular
  - [ ] booktabs required; `\toprule`, `\midrule`, `\bottomrule`, `\cmidrule` keep their names and take thickness and colour from the table style
  - [ ] Column type that always takes a percentage of the width
  - [ ] `siunitx` compatibility with the S column type
  - [ ] N and U column types (right and left aligned) wrapping `\num` and `\unit`
  - [ ] Unit headers `\stuhead{Density}{\kilogram\per\cubic\metre}` following `units-label`; in tables, `units-label={table=row}` puts the units on the row below the header
  - [ ] Better colour controls, with no colours as the default
  - [ ] `firstrow` consistent with multicolumns and multirows (real row number, pattern kept)
  - [ ] Easy line styles between rows and columns (dotted, dashed, ...)
  - [ ] Clearer overfull row warnings
  - [ ] Table notes: `note={...}` (general "Note.") and `notes={a=..., b=...}` with `\tnote{a}`; markers `alph|num|symbol`; threeparttable(x)

- [ ] Source line on figures and tables
  - [ ] `source={...}`, `source-type=original|adapted|reprinted|data` (translated prefixes)
  - [ ] Document keys `source={position=below|caption, font=, prefix=}`
  - [ ] Never in the list of figures; under the table after the notes

- [ ] Figures of any content
  - [ ] TikZ, pgfplots, `\includepdf` pages, text
  - [ ] Make `\stuinclude` compatible with `\includepdf`
  - [ ] `alt=` key on figures, stored for tagging

- [ ] Program include works as intended
  - [ ] Colours
  - [ ] Line numbers
  - [ ] Inline code `\stucode[<language>]{...}`

---

## 0.8.5 Independent columns, data files and plots

### Package

- [ ] Independent columns `stucolumns`, `\stunextcolumn` between columns
  - [ ] Objects inside keep number, caption, label, list entry
  - [ ] Box mode (one page, the default): `widths={60,40}`, `widths=auto` (natural width, varwidth), mixed; `height=` optional with an overflow warning; objects placed `t`/`b`/`h` within their own column
  - [ ] Page mode (`mode=page`, paracol): columns continue over several pages; objects inside are real floats of their column (`h`, `t`, `b`, `p`, `H`); fixed width ratios only
  - [ ] Nesting: box-mode columns inside any column (box or page mode); page mode only at the top level (paracol cannot be nested)
  - [ ] Subfigures and sub-tables work inside columns (a subfigure group is one object of its column; columns do not replace subfigures)

- [ ] Tables and plots from data files
  - [ ] `\stutable[file=<csv>, columns={...}]{<caption>}`
  - [ ] `\stuplot[file=<csv>, x=, y=, xlabel=, ylabel=]{<caption>}` in the document's style (fonts, unit labels from `units-label`)
  - [ ] Colour-blind-safe palette that still reads in grayscale (markers and line styles differ per series), set once: `plot={palette=okabe-ito, print=grayscale}`
  - [ ] Same series, same look in every plot: a series named `series=steel` gets a style the first time it appears and keeps it in later plots (stored in the aux file); `\stunewseries{steel}{colour=, marker=, line=}` fixes it by hand

---

## 0.8.6 Mathematics, theorems, glossary and nomenclature

### Package

- [ ] Notation commands
  - [ ] `\vect`, `\mat`, `\tensor`, `\unitvect` with one look setting (`vector=bold|arrow|underline`)
  - [ ] ISO 80000-2 upright `\diff`, `\e`, `\i`, `\j`, `\transp`, `\conj`
  - [ ] `\abs`, `\norm`, `\set`, `\eval` with auto-sized delimiters

- [ ] Uncertainties
  - [ ] One format `uncertainty=compact|separate`, used by `\val` and S columns
  - [ ] Values from data: `\stuvalue{rho}[data={998, 997, 999}]{<unit>}` computes the mean and standard uncertainty

- [ ] Theorem-like environments
  - [ ] definition, theorem, lemma, corollary, example, remark, proof (amsthm)
  - [ ] Localised names
  - [ ] Numbered like other objects; `label=` and `title=` keys; `\sturef` names them
  - [ ] `\stunewtheorem{<name>}{style=plain|definition|remark}` for user types

- [ ] Glossary, acronyms and nomenclature (in every class)
  - [ ] glossaries-extra underneath, `\printunsrtglossary` (no external tool); studium sorts entries itself (accent folding); optional `engine=bib2gls`
  - [ ] Terms, acronyms, nomenclature (symbol, definition, unit)
  - [ ] `\stusymbol{F}{force}{\newton}[group=latin]`, grouped lists (Latin, Greek, subscripts, constants)
  - [ ] Acronyms expanded at first use
  - [ ] Entries in a file, same idea as the values file
  - [ ] Values link to nomenclature symbols (`symbol=`)

- [ ] "where" lists after equations
  - [ ] `stuwhere` environment with `\sym{<symbol>}{<description>}{<unit>}`
  - [ ] `where={style=block|inline, unit=parens|brackets|comma|none, show=all|new|none}`, document wide or per list
    - [ ] `show=all`: every symbol printed
    - [ ] `show=new`: only symbols not yet explained earlier in the document (the list disappears, "where" included, when nothing is new)
    - [ ] `show=none`: nothing printed, the symbols only go to the nomenclature
  - [ ] Every `\sym` adds its symbol to the nomenclature (`add=false` turns it off)
  - [ ] `\sym{F}` alone fetches description and unit from the nomenclature
  - [ ] `\sym[key=<entry>]` uses an existing nomenclature entry by its key, when the key differs from the printed symbol

### Report and thesis classes

- [ ] Nomenclature and list of abbreviations in the front matter

---

## 0.8.7 Bibliography, title data, contributions and front matter

### Package

- [ ] Bibliography
  - [ ] Remove empty bib warnings
  - [ ] Easier custom reference types
  - [ ] Easier custom reference categories
  - [ ] Several `.bib` files support
  - [ ] Style presets: IEEE, APA 7, Harvard, Vancouver, ISO 690

- [ ] Title data (`studium-title`)
  - [ ] One set of title data used by every class (also fills pdftitle/pdfauthor)
  - [ ] Revisions `\sturevision{<version>}{<date>}{<changes>}[author=]`; latest version in `\stuversion`, `\stuversiondate` and the PDF metadata; `\sturevisiontable` with order and columns as keys

- [ ] Contributions (`studium-contrib`, every class)
  - [ ] On sectioning commands: `\chapter[contrib={lead=JD, support=AL}]{...}`
  - [ ] As tasks: `\stucontribution{<task>}{lead=..., equal=..., support=..., review=...}`
  - [ ] `\stucontributiontable` prints three groups, each separated by a `\midrule`: sectioning contributions, task contributions, CRediT roles; `groups={sections, tasks, credit}` chooses which ones
  - [ ] Depth of the table set once (`contrib={depth=part|chapter|section|subsection}`) with a per-table `depth=` override
  - [ ] People from the title data (initials typed once)
  - [ ] Roles `\stunewrole{<role>}{name=, symbol=}`; defaults lead (filled dot), equal (half-filled dot), support (empty dot), review (dashed dot); legend under the table
  - [ ] CRediT roles: `\stucredit{software={lead=MK}, ...}` (or `credit={...}` on sections), printed as the third group, only the CRediT roles in use, names translated
  - [ ] Symbols drawn with TikZ (class colours in kreport)
  - [ ] Summary per person `\stucontributionsummary{<person>}{<text>}`, under the table or as a last column
  - [ ] Works anywhere, including in `stuannex`

### Report class

- [ ] Title page
  - [ ] Uses the title data
  - [ ] Custom role names (professor, assistant, supervisor, manager, ...), gender, etc.
  - [ ] Spacing scales with paper size
  - [ ] Style 1 cut-off for long lists ("et al.")
- [ ] Front matter: acknowledgements, keywords

### Thesis class

- [ ] Declaration of authorship, dedication, acknowledgements
- [ ] Jury/committee and supervisors page, custom role names
- [ ] Abstract in two languages, keywords
- [ ] Revision table
- [ ] Bibliography per chapter as an option; publications list; CV page

### Kreport class (new)

- [ ] `studium-kreport.cls`: presentation report, "to sell", on scrreprt + the same modules
- [ ] `\RedeclareSectionCommand`, scrlayer-scrpage, tocbasic
- [ ] Colour scheme: main, accent and contrast colours (optional second accent), set by hand or derived from the main colour with `method=complementary|split-complementary|analogous|triadic|monochrome`; the contrast colour follows the method (a very light tint of the accent hue, or very dark with `contrast=dark`); text colour on each one picked from its luminance (readable contrast)
- [ ] Profile colours, logos
- [ ] Themes: `theme=<name>` sets fonts (serif or sans), colour scheme and heading style; profiles can pick a theme
- [ ] Document status in the header: DRAFT, FOR REVIEW, FINAL, CONFIDENTIAL, with version and date from the revisions
- [ ] Header and footer on every page with part/chapter name and number, page number, logo
- [ ] Title page background image `\stubgimage{}`, fancy title page styles, back cover
- [ ] Chapter heading styles
- [ ] List-of separators between parts/chapters (spacing, names or rules)
- [ ] Revision table, document control page (version, status, confidentiality)
- [ ] Executive summary

---

## 0.8.8 Checks, draft mode, counts, callouts

### Package

- [ ] Checks (independent of draft mode)
  - [ ] `check=true|false|{<check>=false, ...}`; warnings in the log, on the recap page in draft mode
  - [ ] `unreferenced`, `unused-labels`, `missing-refs`, `lonely-child`, `unused-acronyms`, `caption-period`, `caption-position`, `float-distance`, `todo`
  - [ ] `alt-text` (off by default)
  - [ ] Values whose `symbol=` is missing from the nomenclature; `\tnote` without a note
  - [ ] `symbol-unit`: the same symbol used with two different units (on by default)
  - [ ] `symbol-description`: the same symbol used with two different descriptions (off by default)
  - [ ] Limits (every class): `limits={abstract-words=300, main-pages=80, keywords=6}` warn when a limit is exceeded, using the word and page counts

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

- [ ] Callout boxes (`studium-callout`)
  - [ ] `stucallout` environment, types note, finding, warning, tip, summary; titles translated
  - [ ] `\stunewcallout{<type>}{title=, colour=}` for new types
  - [ ] Breakable across pages

### Report and thesis classes

- [ ] Plain callouts (black frame, no colour); plain theorems

### Kreport class

- [ ] Callouts and boxed theorems in the class colours

---

## 0.8.9 Beamer class; every class with every module

### Beamer class (new)

- [ ] `studium-beamer.cls`: beamer + core, title, refs, code, math, units, glossary
- [ ] Same commands as in the reports (`\stufigure`, `\stutable`, `\val`, units, `\sturef`), objects as non-floating blocks numbered like the report, values from the same values file
- [ ] Columns on slides with `stucolumns` (box mode)
- [ ] Title slide from the title data, section slides
- [ ] Profile colours, footline with progress
- [ ] Callouts and boxed theorems in the profile colours
- [ ] Slide numbers "n / total" not counting appendix and backup slides; `\stubackup` starts a backup section
- [ ] Short citations on slides (author-year footnotes) with a final references slide; document option `citations=footnote|inline`
- [ ] Aspect ratio 16:9 by default, 4:3 option; object sizes in % of the slide
- [ ] Handout mode and notes

### All classes

- [ ] Every package module tested in every class (l3build tests per class and module group)
- [ ] Faster test suite (7.5-8 min now, mostly the 3-run multirun configuration): `checkruns = 2` where the third run never changes the log, fewer duplicated font tests

---

## 0.9.0 Documentation and editor support

- [ ] User manual `studium-doc.tex` -> `studium-doc.pdf` (l3doc or a plain class), built by `l3build doc`
- [ ] README.md for users: purpose, author and contact, licence, requirements, install
- [ ] One `.cwl` per module
- [ ] VS Code snippets for LaTeX Workshop next to the `.cwl` files
- [ ] Template files (`template-report.tex`, `template-thesis.tex`, `template-kreport.tex`, `template-beamer.tex`) in the CTAN zip
- [ ] Remove documentation.txt (replaced by the manual)
- [ ] Engine support list
- [ ] Faster compiles guide: precompiled preamble with `mylatexformat` (about -1 s per run), with a latexmk rule and a LaTeX Workshop recipe; loading only the modules a document needs

## 0.9.5 Accessibility

- [ ] Tagged PDF (needs the standard sectioning and floats of 0.8.x), using the `alt=` texts
- [ ] Accessibility (PDF/UA-2)
- [ ] PDF/A output in every class: `\DocumentMetadata{pdfstandard=a-2b}` in the templates, a `pdfa` check that warns when it is asked for but missing, XMP metadata filled from the title data

## 1.0.0 CTAN

- [ ] `uploadconfig` in build.lua (pkg, version, author, `license = "lppl1.3c"`, summary, ctanPath, repository, bugtracker)
- [ ] `l3build ctan`: one zip with top directory `studium` holding every module, README, sources, PDF manual; no `.git`, `.github`, `.vscode`, `build/`; LF line endings
- [ ] Upload with `l3build upload`, always from the same email address
- [ ] TeX Live and MiKTeX pick it up from CTAN

---

## Supported languages

english, german, french, dutch, spanish, italian, portuguese, russian
