# Roadmap

Adopted 2026-12-06 (replaces the former `TODO.txt`). Revised 2026-12-06
after the roadmap brainstorm.

Name: **studium** (prefix `stu`), chosen at 0.8.0.

Revised 2026-12-07 after brainstorm rounds 7–22: only the items Alex
confirmed were added; open questions are in the project's proposals.

## Goals

Every feature is judged against three goals:

1. **Faster to write and read**: short, predictable commands, little boilerplate.
2. **One change, whole document**: every look decision lives in one place
   (options, styles, values file, symbols file).
3. **Scientific conventions by default**: the default output follows the
   usual rules (ISO 80000, SI brochure, ISO 7144, APA/IEEE habits), with a
   document-wide key to change each of them.

## Rules for every feature

- **Order of settings**, lowest to highest: class defaults < profile < class
  options < `\stusetup` < named style < command keys. Written in the manual
  and tested.
- **Pages printed by keys**: a key turns a generated page on (confidentiality
  notice, back cover, ...); a command only places it by hand elsewhere.
- **Keys holding several values use named sub-keys**
  (`epigraph={text=..., author=...}`), never bare brace pairs.
- **Problems are reported through one issue interface** in `studium-core`
  (kind, text, page): the log always, the draft recap page from 0.8.8.
- **"Did you mean ...?"** for every misspelt name (keys, labels, values,
  symbols, people, series), from one shared function.
- **Each new class** comes with its own l3build configuration, a smoke test
  loading every module, and a demo document, in the version that creates it.
- **Load and compile time** measured each version with the `perf/` script.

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
| `studium-refs.sty` | leaf | `\sturef`, zref-clever setup, cross-document references | core, zref-clever |
| `studium-bib.sty` | leaf | bibliography categories and styles | core, biblatex |
| `studium-units.sty` | leaf | values file, unit systems, conversion | core, siunitx |
| `studium-chem.sty` | leaf | chemistry | core, chemmacros, mhchem |
| `studium-glossary.sty` | leaf | glossary, acronyms, nomenclature (symbol, definition, unit) | core, glossaries-extra |
| `studium-callout.sty` | leaf | callout boxes | core, tcolorbox |
| `studium-check.sty` | leaf | document checks | core |
| `studium-title.sty` | leaf | title data, revisions, PDF metadata | core |
| `studium-index.sty` | leaf | index (`\stuterm`) | core, imakeidx |
| `studium-contrib.sty` | leaf | contributions table | core, title, tikz |
| `studium-report.cls` | class | standard scientific report | `studium` |
| `studium-thesis.cls` | class | thesis | `studium` |
| `studium-kreport.cls` | class | presentation report (scrreprt) | `studium` |
| `studium-beamer.cls` | class | beamer + the studium theme | core, title, refs, code, math, units, glossary |
| `beamerthemestudium.sty` | theme | the same look for `\documentclass{beamer}` | core, title |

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
| 0.8.0 | Rename and split into modules; faster commands and clearer messages; issue core |
| 0.8.1 | Standard floats and references |
| 0.8.2 | Standard sectioning in the report class; dependencies only when needed |
| 0.8.3 | Named styles, conventions, fonts and colours in one place, localisation, profiles |
| 0.8.4 | Tables, figures and code |
| 0.8.5 | Independent columns, data files and plots |
| 0.8.6 | Mathematics, theorems, values, glossary and nomenclature; thesis class created |
| 0.8.7 | Bibliography, title data, contributions, index, report and thesis front matter |
| 0.8.8 | Checks, draft mode, counts, large documents, callouts; kreport class created |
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

- [x] Hooks for overrides
  - [x] Hook names fixed once: `stu/<object>/before`, `stu/<object>/after`, `stu/caption`, `stu/titlepage`, ...
  - [x] Listed in the manual and tested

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

- [x] Hooks for overrides

- [x] LPPL 1.3c notice

---

## 0.8.0 Rename and split (breaking, done once before 1.0)

### Package

- [x] Naming
  - [x] Confirm the name (CTAN package id and file search) and the prefix
  - [x] Rename files, `\stu...` commands, keys, messages, hooks, colours (`studium-...`), internals (`\__studium_...`), counters
  - [ ] Commands that replace a LaTeX command keep the LaTeX name (`\chapter`, `figure`); only new commands get the prefix
  - [x] Update tests, demos, `.cwl` files, README and CHANGELOG
  - [ ] One `\val[<keys>]{<name>}` with `num`, `unit`, `name`, `pm` replaces `\valnum`, `\valunit`, `\val[uncertainty]`
  - [ ] Minimum LaTeX raised to 2024-06 (TeX Live 2024, current MiKTeX); the "Oldest LaTeX" CI job moves to TeX Live 2024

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

- [ ] Issue core in `studium-core`: `\__stu_issue:nnn {<kind>}{<text>}{<page>}` used by every module to report problems (log only until 0.8.8); one shared "did you mean" function (edit distance) for keys, labels and later values, symbols, people and series
- [ ] Performance script in `perf/`: load time of `studium` with all modules and compile time of the demos, recorded each version

### Report class

- [x] Renamed `studium-report.cls`; loads `studium`

---

## 0.8.1 Standard floats and references

### Package

- [ ] Floats on `figure`/`table` and `\caption`, the caption package for the look; listing float with newfloat
- [ ] Standard `\listoffigures`, `\listoftables`, list of listings
- [ ] Equations on the standard `equation` counter (`\eqref` and `align` work)
- [ ] Reference names from the counter (`\@currentcounter`), labels kept as typed
- [ ] `studium-refs` built on zref-clever (replaces cleveref); `\sturef` a thin wrapper around `\zcref`; `labelhook` so every `\label` is also a zref label
- [ ] Sub-floats labelled the LaTeX way: each subfigure/sub-table carries its own `label=` key, so reordering sub-floats keeps every reference pointing at the same content
- [ ] Multiple references and ranges for every reference type: `\sturef{a,b,c}` gives "Figures 2, 4 and 5", consecutive ones "Figures 2 to 4", mixed types grouped ("Figure 2 and Table 1")
- [ ] Reference names set once: `ref={name=full|abbrev, capitalise=true|false|start}` ("Figure 3", "Fig. 3"), non-breaking space, per-command override
- [ ] `\Sturef{...}` at the start of a sentence: capitalised and never abbreviated
- [ ] Position-aware references: `\sturef[where]{...}` and document-wide `ref={where=auto}` ("Figure 3 on the next page", "Figure 3 on page 12", nothing extra on the same page)
- [ ] Cross-document references: `\sturef[doc=<name>]{...}` reads the labels of another document from its `.aux` (slides to thesis, main report to annex volume), e.g. "(thesis, Table 4.2)"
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
  - [ ] `stuannex` is the studium annex in every class, built on `\appendix` + the class's chapter or section level (`\appendix` + `\chapter` keeps working)
  - [ ] Every annex starts on a new page by default (`annex={newpage=true}`)
- [ ] Chapter heading styles in every class: `chapter-style=classic|bar|number|minimal` (report and thesis default `classic`, kreport `bar`); more styles as named styles, without touching titlesec
- [ ] `\markboth` in headings so `\leftmark`/`\rightmark` work

### Package and class

- [ ] Dependencies only when needed
  - [ ] `code=minted|listings|auto` (auto: minted when it can run, i.e. minted 3 under the default restricted shell-escape or full shell-escape; otherwise listings, with one warning saying how to get minted or silence it)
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
  - [ ] Order: object default style, then `style=`, then the command's own keys (see the order of settings in the rules)
  - [ ] Built internally on LaTeX's template system (`\NewTemplateType`, `\DeclareInstance`); `\stunewstyle` stays the user interface
  - [ ] Default styles per object type replace scattered defaults (`\stusetup{figure={...}}` edits the `figure` style)

- [ ] Conventions as document-wide defaults
  - [ ] Caption position by type: `caption={position={table=above, figure=below, program=above}}`, per command `caption-position=`
  - [ ] Decimal separator and digit grouping from the document language (siunitx `locale`)
  - [ ] Upright units and constants, italic variables
  - [ ] Units in labels in one form: `units-label=slash|parens|brackets` ("Time / s", "Time (s)", "Time [s]"), default slash (ISO 80000-1)
  - [ ] Significant figures: values printed with siunitx `round-mode=figures` by default; `numbers={max-figures=4}` warns when a typed number has more figures

- [ ] Fonts in one place: `fonts={caption=, chapter=, section=, pagehead=, source=, ...}` in `\stusetup`; the class `font` option takes the same list, one entry per element

- [ ] Colour scheme keys in core (every class): main, accent and contrast colours, used for links in screen mode and by every class; derivation from the main colour (methods of the kreport item) in pure l3color/l3fp; lightness and saturation fixed by default, adjustable with `accent-lightness=` and `contrast-lightness=`

- [ ] Dates: `date={style=iso|long|short}` for every date printed (title page, revisions, `\studate{2027-01-10}`), per language

- [ ] Abbreviations `\eg`, `\ie`, `\etal`, `\cf` in one style (italic or not, comma after or not), translated

- [ ] Quotes: csquotes `\enquote` set up per language

- [ ] Public word interface `\stusetword[<language>]{<word>}{<text>}`
  - [ ] Add languages
  - [ ] Change words

- [ ] Organisation profiles (every class)
  - [ ] `profile=<name>` loads `studium-<name>.cfg`
  - [ ] Words, unit or company name, colours (title page fields and logos added with the title data in 0.8.7)
  - [ ] A `.cfg` can override any setting of the class it is loaded with
  - [ ] A template `.cfg`
  - [ ] ULiege as its own profile, without logo files that cannot be relicensed

### Report class

- [ ] Localisation: indentation, decimal separator, SI defaults per language
- [ ] Print and screen modes completed
  - [ ] screen: internal links and citations in a dark shade of the main colour, URLs in dark blue; symmetric margins; no blank pages
  - [ ] print: every link black; binding offset; blank pages so chapters open on the right when two-sided
  - [ ] Each colour still changeable with `hyperref={...}`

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
  - [ ] Tables not split across pages by default (`table={split=false}`); a table too long for a page gives a warning suggesting `long` (xltabular) or an annex
  - [ ] Table notes: `note={...}` (general "Note.") and `notes={a=..., b=...}` with `\tnote{a}`; markers `alph|num|symbol`; threeparttable(x)

- [ ] Source line on figures and tables
  - [ ] `source={...}`, `source-type=original|adapted|reprinted|data` (translated prefixes)
  - [ ] Document keys `source={position=below|caption, font=, prefix=}`
  - [ ] Never in the list of figures; under the table after the notes

- [ ] Figures of any content
  - [ ] TikZ, pgfplots, `\includepdf` pages, text
  - [ ] Make `\stuinclude` compatible with `\includepdf`
  - [ ] Landscape pages in every class: `landscape` key on figures and tables, `stulandscape` environment for any content; the object gets its own rotated page (pdflscape), header and footer stay in the portrait position
  - [ ] `alt=` key on figures, stored for tagging
  - [ ] Side captions: `caption-position=side` (caption beside the figure)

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
  - [ ] Same series, same look in every plot: a series named `series=steel` keeps its style in every plot; order from `\stuseriesorder{...}` in the preamble when given, otherwise from the previous run (aux file), so moving a figure does not swap styles; `\stunewseries{steel}{colour=, marker=, line=}` fixes it by hand
  - [ ] `\stuplot[<keys>]{<series>}{<data>}` adds the legend entry from the series name; plain `\addplot` keeps working
  - [ ] Legend only with more than one series; no plot title key (the caption is the title)
  - [ ] Series types: `type=data` (markers only), `type=theory` (solid line), `type=fit` (dashed line, `model=linear` computed by pgfplots, equation in the legend)
  - [ ] Plot caching: `plots/cache=true` with memoize, recompiling only plots whose code or series styles changed

---

## 0.8.6 Mathematics, theorems, values, glossary and nomenclature

### Package

- [ ] Notation commands
  - [ ] `\vect`, `\mat`, `\tensor`, `\unitvect` with one look setting (`vector=bold|arrow|underline`)
  - [ ] ISO 80000-2 upright `\diff`, `\e`, `\i`, `\j`, `\transp`, `\conj`
  - [ ] `\abs`, `\norm`, `\set`, `\eval` with auto-sized delimiters

- [ ] Uncertainties
  - [ ] One format `uncertainty=compact|separate` (default separate, ±), used by `\val` and S columns
  - [ ] Numbers rounded to their uncertainty by default (siunitx `round-mode=uncertainty`), one key to turn it off
  - [ ] Values from data: `\stuvalue{rho}[data={998, 997, 999}]{<unit>}` computes the mean and standard uncertainty

- [ ] Values files completed
  - [ ] CSV values files (`name,value,unit,uncertainty,symbol,description,source`), read like `.tex` ones, chosen by extension; several files allowed; `values={path=<folder>}` default folder (like images, code and sources)
  - [ ] Duplicate value name: error by default, `override` key to replace on purpose
  - [ ] Computed values rounded to the fewest significant figures of their inputs; `figures=` override
  - [ ] Computed value without unit: warning
  - [ ] Regression test for significant figures of typed numbers (trailing zeros kept, `8.20` has three)
  - [ ] `\stulistofvalues`: list of the values used in the document (symbol, value, uncertainty, unit, source), for a "data and constants" annex

- [ ] Equation numbering: `equations={side=right|left, format=(1)|[1]|1}` document wide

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
  - [ ] Short form `\stuwhere{F, L, E, I}` for symbols already in the nomenclature
  - [ ] `where={values=true}` adds the value from the values file ("F is the weight of the beam (121.6 N)")
  - [ ] `where={style=block|inline, unit=parens|brackets|comma|none, show=all|new|none}`, document wide or per list
    - [ ] `show=all`: every symbol printed
    - [ ] `show=new`: only symbols not yet explained earlier in the document (the list disappears, "where" included, when nothing is new)
    - [ ] `show=none`: nothing printed, the symbols only go to the nomenclature
  - [ ] Every `\sym` adds its symbol to the nomenclature (`add=false` turns it off)
  - [ ] `\sym{F}` alone fetches description and unit from the nomenclature
  - [ ] `\sym[key=<entry>]` uses an existing nomenclature entry by its key, when the key differs from the printed symbol

### Report and thesis classes

- [ ] Nomenclature and list of abbreviations in the front matter

### Thesis class (new)

- [ ] `studium-thesis.cls` created from the report class code (own file, own rules)
- [ ] Two-sided by default, chapters open on the right, binding offset
- [ ] Per-institution rules through profiles (margins, title page fields)
- [ ] Thesis l3build configuration, smoke test and demo

---

## 0.8.7 Bibliography, title data, contributions and front matter

### Package

- [ ] Bibliography
  - [ ] Remove empty bib warnings
  - [ ] Easier custom reference types
  - [ ] Easier custom reference categories
  - [ ] Several `.bib` files support
  - [ ] Style presets: IEEE, APA 7, Harvard, Vancouver, ISO 690, each verified in TeX Live and MiKTeX before it is offered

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
  - [ ] Summary per person `\stucontributionsummary{<person>}{<text>}`, under the table or as a last column; generated summary of each person's roles with `summary=numbers|titles` (section numbers or titles)
  - [ ] Works anywhere, including in `stuannex`

- [ ] Index (`studium-index`, every class): imakeidx run automatically, `\stuterm{<term>}` prints and indexes, sub-entries and "see" references, translated title, glossary entries optionally indexed (`glossary={index=true}`); on by default in the thesis

- [ ] Profiles: title page fields and logos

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
- [ ] Bibliography per chapter as an option; CV page
- [ ] Epigraphs `\stuepigraph[author=]{<quote>}` (or `\chapter[epigraph={text=, author=}]`) and chapter summaries `\stuchaptersummary{...}` (boxed, translated title, one switch to hide them all)
- [ ] Confidentiality and embargo: `confidential={company=, until=, readers=, contact=}` gives a notice page after the title page, a footer line on every page, an optional watermark and the PDF metadata
- [ ] Index on by default (`studium-index`)
- [ ] Back cover (`backcover=true`, or `\stubackcover` to place it): title, author, degree and year, abstract, keywords, logos, institution from the title data; on an even page in print mode; `backcover={abstract=main|second|both}`

---

## 0.8.8 Checks, draft mode, counts, callouts; kreport class

### Package

- [ ] Checks (independent of draft mode)
  - [ ] `check=true|false|{<check>=false, ...}`; warnings in the log, on the recap page in draft mode
  - [ ] `unreferenced` (annexes included), `unused-labels`, `missing-refs`, `lonely-child`, `unused-acronyms`, `caption-period`, `caption-position`, `float-distance`, `float-before-ref` (float placed before its first reference), `todo`
  - [ ] Every check registered in `studium-check` with `\stunewcheck{<name>}{...}`; modules only register their own; `check={...}` and the recap page loop over the registry
  - [ ] Checks record from studium's own commands only (`\sturef`, float keys, `\val`, ...), never by redefining `\ref`, `\label` or `\caption`
  - [ ] Values: undefined, unused, duplicate; unknown people or roles in contributions; more series than styles
  - [ ] `contrast`: text colours on their backgrounds (scheme, tables, callouts) below 4.5:1 (WCAG), main colour below 3:1 against white
  - [ ] `equation-punctuation`: an equation followed by lowercase text without a comma or full stop (off by default)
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
  - [ ] Recap page after the last page: check results grouped by kind with counts (by chapter in the thesis), with "did you mean" hints and pages read from the aux file; TODOs; counts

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

### Kreport class (new)

- [ ] `studium-kreport.cls`: presentation report, "to sell", on scrreprt + the same modules
- [ ] `\RedeclareSectionCommand`, scrlayer-scrpage, tocbasic
- [ ] Colour scheme (keys in core since 0.8.3): main, accent and contrast colours (optional second accent), set by hand or derived from the main colour with `method=complementary|split-complementary|analogous|triadic|monochrome`; the contrast colour follows the method (a very light tint of the accent hue, or very dark with `contrast=dark`); text colour on each one picked from its luminance (readable contrast)
- [ ] Profile colours, logos
- [ ] Kreport l3build configuration, smoke test and demo
- [ ] Themes: `theme=<name>` sets fonts (serif or sans), colour scheme and heading style; profiles can pick a theme
- [ ] Document status in the header: DRAFT, FOR REVIEW, FINAL, CONFIDENTIAL, with version and date from the revisions
- [ ] Header and footer on every page with part/chapter name and number, page number, logo
- [ ] Title page styles of its own, on the same title commands and data as the report class (the report class styles are not carried over):
  - [ ] `\stumaketitle[style=block]`: colour block with title, accent line, optional photo, company and date, row of partner logos
  - [ ] `\stumaketitle[style=image]`: full-page photo with a translucent colour band holding the title, logo top right
  - [ ] Background image `\stubgimage{}`; colours from the colour scheme, version from the revisions
- [ ] Chapter openers: `chapter-opener=band|plain|page`, optional image per chapter (`\chapter[image=...]`), large chapter number, accent line, epigraph, mini table of contents of the chapter
- [ ] Epigraphs and chapter summaries (shared with thesis)
- [ ] Confidentiality and embargo (shared with thesis)
- [ ] Back cover (shared with thesis)
- [ ] List-of separators between parts/chapters (spacing, names or rules)
- [ ] Revision table, document control page (version, status, confidentiality)
- [ ] Executive summary
- [ ] Callouts and boxed theorems in the class colours

---

## 0.8.9 Beamer class; every class with every module

### Beamer class (new)

- [ ] `studium-beamer.cls`: beamer + core, title, refs, code, math, units, glossary
- [ ] The same look as a beamer theme, `\usetheme{studium}`, for `\documentclass{beamer}` users; the class is beamer + theme + modules
- [ ] Beamer l3build configuration, smoke test and demo
- [ ] Same commands as in the reports (`\stufigure`, `\stutable`, `\val`, units, `\sturef`), objects as non-floating blocks numbered like the report, values from the same values file
- [ ] No captions by default (`caption=none`, the number is kept for references); `caption=show` per object or document
- [ ] Columns on slides with `stucolumns` (box mode)
- [ ] Title slide `\stutitleslide[<keys>]` and closing slide `\stuclosingslide[title=, contact=, qr=]` as commands, from the title data and profile (logos, event, date; QR code with qrcode)
- [ ] Outline slides: `outline=each-section|start|none`, current section highlighted, others faded; `outline={subsections=true}`
- [ ] Profile colours; progress in the footline: `progress=bar|dots|both|none` (bar filling in the accent colour, one dot per section, "n / total")
- [ ] Callouts and boxed theorems in the profile colours
- [ ] Slide numbers "n / total" not counting appendix and backup slides; `\stubackup` starts a backup section
- [ ] Short citations on slides (author-year footnotes) with a final references slide; document option `citations=footnote|inline`
- [ ] Aspect ratio 16:9 by default, 4:3 option; object sizes in % of the slide
- [ ] Handout mode
- [ ] Speaker notes: `\note{...}`; `notes=screen` gives double-width pages, slide on the left and notes on the right
- [ ] Step-by-step reveal without beamer's overlay syntax: `reveal` / `reveal=next` (next step), `reveal=same` (same step as the previous object), `reveal=<n>` (fixed step, to stagger); on lists `\begin{itemize}[reveal={1,2,2,3}]`, on plot series `reveal={1,2,2}`, on table rows `reveal=rows`; handouts show the final state
  - [ ] Draft mode shows the step number of each revealed object in the margin

### All classes

- [ ] Every package module tested in every class (l3build tests per class and module group)
- [ ] `reveal=` keys accepted in every class and ignored outside beamer (the final state is printed), so slide content can be pasted into a report
- [ ] Faster test suite (7.5-8 min now, mostly the 3-run multirun configuration): `checkruns = 2` where the third run never changes the log, fewer duplicated font tests

---

## 0.9.0 Documentation and editor support

- [ ] User manual `studium-doc.tex` -> `studium-doc.pdf` (l3doc or a plain class), built by `l3build doc`
- [ ] README.md for users: purpose, author and contact, licence, requirements, install
- [ ] One `.cwl` per module
- [ ] VS Code snippets for LaTeX Workshop next to the `.cwl` files
- [ ] Templates as starter folders (`main.tex`, `values.tex`, `results.csv`, `references.bib`, `figures/`, `annexes/`) for report, thesis, kreport and beamer, in the CTAN zip
  - [ ] A `latexmkrc` (biber, the right number of runs, shell-escape only when minted needs it) and a LaTeX Workshop recipe in `.vscode/settings.json`
- [ ] Object keys (label, style, source, notes, alt, landscape, reveal, placement) documented once, each command listing only its own keys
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
