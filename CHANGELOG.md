# Changelog

All notable changes to `mypackage.sty` and `myreport.cls` are recorded here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/);
versions follow the roadmap in `ROADMAP.md`. Both files always carry the same
version number.

Sections: **Added** (new features), **Changed** (different behaviour on
purpose), **Fixed** (bugs), **Removed**, **Known issues** (found, not fixed
yet, with the version that should address them).

## [0.8.2] - 2026-12-09

Standard sectioning and dependencies (roadmap 0.8.2). Branch `v0.8.2` started
from `v0.8.1` before 0.8.1 was complete; 0.8.1 was finished on its branch and
merged in, and its section is removed from `ROADMAP.md`.

Same date and version (2026/12/09 V0.8.2) in every package, the class and
the manual.

### Tests: logs on recent LaTeX (MiKTeX)

- `l3build-normalise.lua` (point 8): marks in box dumps (LaTeX 2025 writes
  `\__mark_value:nn`, no legacy `\mark`, a penalty between marks; older
  versions `\prg_do_nothing:` for an empty mark), lineno's
  `\def\@LN@column` writes, glue of a few sp, package versions kept by
  older l3build (`1.9` -> `v...`). A `runsystem(...)` line wrapped inside
  "executed" (MiKTeX's LuaTeX) no longer leaves `xecuted.` in the log.
- `compat-fancyhdr`: the section is on the page after the chapter. On the
  chapter's page, recent LaTeX gives `\rightmark` the chapter's empty right
  mark (the first one on the page), as for report.cls.
- `pkg-hooks`: the equation test starts a new page (the page break depended
  on the LaTeX version).
- `pkg-code-engine`: checks that tcolorbox's skins library is not loaded,
  not TikZ (recent tcolorbox versions load TikZ themselves).

### Standard sectioning commands (roadmap 0.8.2, first part)

- `\part`, `\chapter`, `\section`, `\subsection`, `\subsubsection` are
  studium's: `\stupart`, `\stuchapter`, ... are removed. Same keys as
  before (`label=`, `number=`, `short=`, `name=` for parts) plus `toc=` (the
  same as `short=`); an optional argument without `=` is the short title, as
  in LaTeX (`\section[Short]{Long}`).
- The TOC is LaTeX's `.toc` file: lines `\contentsline{<level>}{\numberline
  {<number>}<title>}`, typeset by `\l@part`, `\l@chapter`, ... in the look
  of studium (the number box `\stu<level>box`). hyperref makes the PDF
  bookmarks from them. The `.stutoc` file is gone.
- `\tableofcontents`, `\listoffigures`, `\listoftables`, `\listofprograms`,
  `\listofequations` replace `\stutableofcontents`, `\stulistoffigures`, ...
  (same starred forms and fixed labels).
- The headings below chapter use LaTeX's `\@startsection` (starred: studium
  keeps its counters, TOC lines and marks): LaTeX's spacing and page-break
  penalties. A heading with less than five lines of room left goes to the
  next page.
- `\thechapter`, `\thesection`, ... are studium's numbers, and LaTeX's
  counters follow studium's (`\value{chapter}`); a `\label` after a
  numbered heading gets its number.
- New class option `structure=auto|part|chapter|section`: the highest level
  (numbering from it) without reading the source.
- The source scan (first run without `.aux`) looks for `\part`, `\chapter`,
  ... and only runs with the class (`\g_studium_sectioning_bool`): a
  document with the package alone keeps its own `\section` numbering.
- Fix: the warning `code-engine-listings` now names the reason (the
  argument was not expanded).
- Tests: every `\stu<level>` and `\stulistof...` renamed; `\SHOWLIST{toc}`
  shows the `.toc` file; `cls-rendering-headings` and `cls-rendering-floats`
  have new box dumps (the headings are built differently).

### Front/back matter, `\appendix`, chapter styles (roadmap 0.8.2, sectioning done)

- `\frontmatter`, `\mainmatter`, `\backmatter` (names of the book class):
  headings of the front and back matter are not numbered but are in the
  TOC (starred anchor `stu<level>*.<n>`); a label on them refers to their
  title. The front matter keeps its page numbering until `\mainmatter`;
  `\backmatter` ends the annexes and continues the main page numbers.
  Documents without them are unchanged (automatic switch as before).
- `\appendix`: the rest of the document is annexes, as the environment
  `stuannex` without an end; the letters continue those of the `stuannex`
  environments before it.
- New class option `annex={newpage=true|false}` (default `true`): whether
  every annex starts a new page. With the per-annex page numbers (A-1,
  B-1, the default) `false` is ignored with the warning
  `annex-newpage-ignored` (a page cannot carry two letters).
- New class option `chapter-style=classic|bar|number|minimal` (default
  `classic`, the look so far).
- The marks of the headings go through `\chaptermark`, `\sectionmark`,
  `\subsectionmark` (number in `\l_studium_mark_number_tl`): a document can
  redefine them. fancyhdr's own definitions (made when it loads) are
  replaced by the class's just after it, so the look does not change.
- Tests: `cls-matter`, `cls-annex-newpage`, `cls-annex-newpage-ignored`,
  `cls-chapter-style` (multirun); `cls-doc-interface` lists the new
  commands and keys.

### Page layout and link look moved to the class (roadmap 0.8.2)

- `studium.sty` no longer loads geometry by itself: only when the key
  `geometry={...}` is given (the class always gives it). The package has no
  geometry default any more (was `a4paper, margin=2.5cm`): the class gives
  the paper (`layout={paper=...}`) and `margin=2.5cm` (before
  `layout={margins=...}` and `geometry={...}`, which win).
- The package has no hyperref default any more (was `linktoc=none`, black
  coloured links): a document with the package alone gets hyperref's own
  look. The class gives `linktoc=none` and the colours of `layout={mode=...}`;
  without `mode=`, black coloured links (as before).
- hyperref and bookmark are loaded after the other packages of studium (only
  zref-clever and zref-xr come after them).
- Tests with the package alone now run on article's default page (letter,
  345pt text width): sizes in their logs changed accordingly
  (`pkg-include`, `pkg-size`, `pkg-program-size`, `pkg-subfigure-*`,
  `pkg-subtable-size`, `pkg-utils`, `pkg-load`, `pkg-article`, the bib
  tests' link borders, `pkg-options-packages`, `pkg-options-preloaded`).

### Code engine and plain listing boxes (roadmap 0.8.2)

- New code setting `code={engine=minted|listings|auto}` (only when
  loading). `minted`: Pygments, as before. `listings`: the listings package
  through tcolorbox's `listings` library, no shell escape; the float
  `listing` (list `.lol`) is then defined by studium. `auto` (default):
  minted when it can run (full shell escape and minted installed, or the
  restricted shell escape with minted 3, whose `latexminted` is allowed
  there); otherwise listings, with the warning `code-engine-listings` that
  says how to get minted (`engine=listings` silences it). The version of
  minted is read from the first lines of `minted.sty`.
- minted (and fvextra) is only loaded with the minted engine; tcolorbox gets
  `breakable` and the engine library (no more `skins`).
- The listing box is a plain tcolorbox (standard engine, no `enhanced`, no
  TikZ overlay): same colours, frame, rounded corners and sizes. The
  background of the line numbers (`numbgcol`) is drawn by each number
  (`\studium@programnumber`), only when it differs from `bgcol`.
- New program key `listings={...}` (options of listings for that listing);
  `minted={...}` only applies to the minted engine. `firstline`/`lastline`
  of either are read for the height estimate.
- New test `pkg-code-engine`.

### svg, bbm and upgreek only when needed (roadmap 0.8.2)

- The svg package is no longer always loaded with the figures: new figure
  setting `figure={svg=auto|true|false}` (only when loading). `auto`
  (default) loads svg when the previous compile included an `.svg` image:
  `\stuinclude` of an `.svg` file writes `\providecommand\studium@svgimages{}`
  to the `.aux` file at the end of the document. The first compile shows a
  placeholder and gives the warning `svg-rerun` ("Rerun to get the svg
  images", which latexmk follows). `true` always loads it, `false` never
  (an `.svg` image is then the error `svg-off`). `svg={...}` stays the
  options of the svg package.
- bbm and upgreek are no longer loaded by `studium-math` (studium uses
  neither): load them yourself. Their keys `bbm=` and `upgreek=` are gone.
  mhchem stays with `studium-chem`; chemmacros is not loaded yet.
- New tests `pkg-svg` and `testfiles-multirun/pkg-svg-rerun`; `pkg-include`
  uses `figure={svg=true}`.

### Bibliography folder (roadmap 0.8.2)

- `paths={sources=...}` and `bib={path=...}` take folders: every `.bib` file
  of a folder is loaded (`\addbibresource[glob]{<folder>/*.bib}`, expanded by
  biber). The default is now the folder `sources/` (was the file
  `sources/sources.bib`, which it still contains). Anything ending in `.bib`
  is a file, as before; only named files are checked by `bib-not-found`.
- New test `pkg-bib-folder` (second file `support/sources/extra.bib`);
  demos `demo-package-options` and `demo-class-options` use `sources/`.

### Polish of the 0.8.2 work

- `studium.cwl`, `studium-report.cwl`: `bibliography=true|false` and
  `bib={path=, style=}` for the editors' completion.
- Warning `bib-not-found` now says that the entries of the missing file are
  missing (several `.bib` files can be given), not that the bibliography is
  empty.
- New test `cls-bib-style` (the class passes `bib={style=...}` on).

### Fix: anchors of starred headings

- A starred heading (`\stuchapter*`, `\stusection*`, ...) has its own PDF
  anchor `stu<level>*.<n>`; it used to repeat the anchor of the numbered
  heading before it (`stuchapter.1`, pdfTeX warning "destination with the
  same identifier"), so links and bookmarks to it went to the wrong place.
- New test `cls-heading-star-anchor`.

### Marks in headings (roadmap 0.8.2, "`\markboth` in headings")

- studium-report headings set the page-style marks: the first level of the
  document (chapter, or section when no chapter is used) sets
  `\markboth{<number> <title>}{}`, the level below `\markright`, as
  report.cls and article.cls do; parts and lower levels set none. The
  `short=` text replaces the title when given. `\leftmark` and `\rightmark`
  now work in fancyhdr headers.
- Test `compat-fancyhdr` now checks both marks (they were empty before).

### biblatex style and files (roadmap 0.8.2, "biblatex style as an option")

- New module key `bib={style=<biblatex style>}` (package and class, only
  when loading; error `option-load-only` after): the same as
  `biblatex={style=...}`, the default stays `numeric`.
- `bib={path=...}` and `paths={sources=...}` take a comma list of `.bib`
  files; each one is added with `\addbibresource` and checked by the first
  `\printbibliography` (warning `bib-not-found` per missing file). Empty:
  no file is added, `\addbibresource` is left to the user.
- New tests `pkg-bib-style`, `pkg-bib-user` (config-bib);
  `cls-doc-interface` lists the key.

### `bibliography=false` (roadmap 0.8.2, "biblatex only when a bibliography is used")

- New package and class option `bibliography=true|false` (only when
  loading, default `true`). `false` removes the module bib from the modules
  to load, even with `modules=all`, so biblatex and csquotes are not loaded
  (about 0.6 s less per compilation).
- studium-report: the biblatex headings are defined only when biblatex is
  loaded; `\stubibliography` gives the error `bibliography-off` without it.
- New test `cls-bibliography-off`; `cls-doc-interface` lists the key.

### `\pagenumbering` no longer redefined (roadmap 0.8.2)

- studium-core no longer replaces `\pagenumbering` to record the style.
  `\studium_if_pagenumbering:n {<style>}` now compares `\thepage` with what
  `\pagenumbering{<style>}` sets (`\csname @<style>\endcsname\c@page`;
  LaTeX's initial `\arabic{page}` counts as arabic), so a `\pagenumbering`
  redefined by another package or class keeps working. All logs unchanged.

### Language and svg dependencies (roadmap 0.8.2, "Dependencies only when needed")

- babel is not loaded when the document loaded babel or polyglossia before
  studium (no option clash, polyglossia works); `lang=` is then ignored with
  the warning `babel-preloaded`.
- Without `lang=`, the languages given as class options
  (`\documentclass[french]{article}`) are babel's: studium passes no
  language (before, `british` was added and became the main language). A
  class option is taken for a language when babel has `<option>.ldf`.
- svg is loaded with `inkscapeversion=1`, so `inkscape -V` is not run at every
  compile (it failed slowly when Inkscape is missing). The key `svg={...}`
  can still set another version.
- New tests `pkg-lang-classoption`, `pkg-babel-preloaded`.

## [0.8.1] - 2026-12-08

Standard floats and references (roadmap 0.8.1).

Same date and version (2026/12/08 V0.8.1) in every package, the class and
the manual.

### cleveref works with studium's labels

- With `cleveref` loaded, the labels made by studium (objects and headings)
  are written with cleveref's type of the matching LaTeX object
  (`figure`, `subfigure`, `table`, `subtable`, `equation`, `part`,
  `chapter`, `section`, `subsection`, `subsubsection`; `appendix`,
  `subappendix`, `subsubappendix` inside `stuannex`), with the numbers of
  the counters that reset them, so `\cref`/`\Cref` give the name and
  group numbers into ranges only within one chapter. `\crefalias` is set
  for every studium counter. New type `program` named program/programs
  unless the document sets `\crefname{program}`.
- LaTeX 2024-11 and later: the kernel's first aid for cleveref rebuilds the
  label data in the hook `label` from `\@currentcounter` (no studium reset
  counters, no appendix types); studium's value is put back after it (hook
  `label`, rule after `firstaid/cleveref`).
- `studium-core.sty`: `\__studium_cref_label:n` (called by
  `\studium_label:nn`), `\__studium_cref_prefix:n`,
  `\__studium_cref_setup:` (hook `package/cleveref/after`, or
  `begindocument/before` when cleveref came first).
- Test `compat-cleveref` rewritten (types written, `\cref`/`\Cref`,
  several labels across chapters, annex, `\sturef`); manual: section
  Cross-references.

### Tests: logs independent of the LaTeX version

- `l3build-normalise.lua` (point 8): after l3build's own normalisation,
  removes what changes between TeX Live 2023 and the current TeX Live /
  MiKTeX: "Label(s) may have changed" warnings, lines with only `)`,
  `\kern 0.0` in box dumps; converts the older `\SHOWFILE` form
  (`(file) line^^M`) to the newer one (`(file)`, `line[nl]`); joins the
  `(LaTeX)` continuation lines and the wrapped help text of key errors.
  All `.tlg` files were converted the same way (no other change).
- `compat-cleveref`: expected log is the current LaTeX's (cleveref sees
  the `stufigure`/`stuchapter` label types but has no format for them).

### Studium floats on LaTeX's counters and files (roadmap 0.8.1)

Alex's question: can studium use LaTeX's counters and files (`.lof` instead
of `.stulof`) and keep its look? Yes. The compromise kept here: the studium
commands keep their names and look, and share LaTeX's counters and files.

- `stufigure` and `stutable` are the counters `figure` and `table` of the
  class (the same registers, as `stuequation` is `equation` since 0.8.1);
  `\thefigure`/`\thetable` are studium's numbers and `\theHfigure`/
  `\theHtable` give unique hyperref anchors.
- Their list lines go to `\jobname.lof` and `\jobname.lot` in LaTeX's
  format (`\contentsline{figure}{\numberline{1.2}...}`) instead of `.stulof`
  and `.stulot`. A plain `figure` with `\caption` is numbered in the same
  sequence and appears in `\stulistoffigures` (studium look:
  `\l@figure` and `\numberline` are set to studium's inside the list);
  `\listoffigures` works too, in the look of the class.
- Programs and equations: `.lop` and `.loe` (were `.stulop`, `.stuloe`).
- New test `cls-standard-lists`; the tests that show a list file read the
  new names.

### Sub-floats numbered 1.4b (roadmap 0.8.1, "Sub-floats labelled the LaTeX way")

- Sub-figures and sub-tables are numbered with the letter right after the
  number of the float: 1.4b (before: 1.4.b), in references and anchors.
- Each sub-figure and sub-table already takes its own `label=` (`fig:<label>`,
  `tab:<label>`), so a reference follows its content when the sub-floats are
  reordered; the automatic `fig:<group>:<letter>` stays for those without one.
- New test `pkg-subfig-number`; logs that show sub-float numbers updated.

### "see" and the prefix inside the link (roadmap 0.8.1)

- `\sturef[prefix=...]` and `\stuseeref`: the prefix and "see" are now part
  of the link. With one label, "see Figure 1.2" is a single link (the
  reference is typeset by `\zcref[nohyperref]` inside `\hyperref`); with
  several, the prefix is linked to the first label, next to the link of its
  name.
- Logs of the reference tests show the link starting before the prefix.

### Equation labels keep their prefix; `stuequation*` never listed (roadmap 0.8.1)

- A `\label` typed inside `stuequation` (also on a line of a group) gets the
  prefix `eq:` like `label=`: `\label{u}` gives `eq:u`; `\label{eq:u}` stays
  as typed. Labels of every object keep their prefix (Alex's decision:
  labels are not kept as typed).
- `stuequation*` is never in the list of equations: `name=` is now the error
  `equation-star-name`, and its anchor `stuequation*.<n>` (only used by its
  list line) is removed.
- New test `pkg-equation-prefix`; `pkg-equation` and `demo-stuequation` no
  longer give `name=` to `stuequation*`.

### Equation groups (roadmap 0.8.1)

- New key `sub` on `stuequation`: amsmath's `subequations` + `align`, one
  number per line (1.2a, 1.2b); `label=` labels the group (1.2), a `\label`
  on a line labels the line, `\notag` skips a line; `name=` gives the group
  one line in the list of equations.
- `stuequation` and `stuequation*` are no longer built on an inner
  environment (`align` collects its body up to `\end{stuequation}`).
- New test `pkg-equation-group` (multirun).

### Equations on the standard counter (roadmap 0.8.1)

- `stuequation` is amsmath's `equation` (around `aligned`), no longer
  `equation*` with `\tag`. The counter `stuequation` is the counter
  `equation` (same register) and `\theequation` is studium's number, so
  `equation`, `align`, `gather` and `stuequation` share one numbering,
  `\eqref` works and anchors are `equation.<number>` (were `AMS.<n>`).
- `label=` is a `\label` inside the equation (type equation for
  zref-clever); a `\label` written in the body works too.
- The counter `equation` is reset with the objects at the highest level;
  zref-clever is told so (`counterresetby`), and the studium levels are
  `counterresetters`, so ranges stay within one chapter (`Figures 1.3 to 2.1`
  can no longer happen).

### Cross-document references (roadmap 0.8.1)

- `ref={docs={<name>=<file>}}` (preamble only) reads the `.aux` file of
  another document with zref-xr (labels imported with the prefix
  `<name>:`); `\sturef[doc=<name>]{...}` gives "(thesis, Table 4.2)",
  several labels and names as usual, without link.
- Unknown document: error with "Did you mean ...?"; `docs=` after the
  preamble: error.
- studium-refs also loads zref-xr (no package key: it has no options).
- New test `pkg-ref-doc` (multirun; the other `.aux` is written by
  `filecontents`).

### Position-aware references (roadmap 0.8.1)

- `\sturef[where]{...}` (also `\Sturef`, `\stuseeref`) adds the page of the
  objects: "Figure 3 on the next page", "on the previous page", "on page 12";
  nothing on the same page, nor when the objects are on different pages.
  `ref={where=auto}` does it for every reference (default `where=none`).
- The page of the reference comes from a zref label written at its place
  (`studium@here@<n>`), compared with the absolute page of the objects.
- New words `\sturefnextpagename`, `\sturefprevpagename`, `\sturefpagename`
  in the eight languages.
- New test `pkg-ref-where` (multirun).

### Reference names and `\Sturef` (roadmap 0.8.1)

- New option `ref={name=full|abbrev, capitalise=true|false|start}` (package,
  class, `\stusetup`): "Figure 3" or "Fig. 3"; names capitalised, in
  lowercase, or only the first one capitalised. Default `name=full,
  capitalise=true` (as before). The same keys on `\sturef`, `\stuseeref` and
  `\Sturef` for one reference. Unknown keys get "Did you mean ...?".
- `\Sturef` for the start of a sentence: first name capitalised, no name
  abbreviated.
- A name and its number are kept together (zref-clever's non-breaking
  `namesep`).
- Abbreviations: "Prog." for programs in English and French, "Рис.",
  "Табл." in Russian; the other ones come from zref-clever.
- zref-clever's `cap` is no longer set globally: `\sturef` passes `cap` and
  `capfirst` to `\zcref` from these keys.
- New test `pkg-ref-names` (multirun); `cls-doc-interface` lists `\Sturef`
  and the new keys (and the key `zref-clever` of the previous commit).

### References on zref-clever, several labels and ranges (roadmap 0.8.1)

- `studium-refs` loads zref-clever; `\sturef` and `\stuseeref` call `\zcref`.
  The name comes from the counter of the object (zref-clever `countertype`:
  `stufigure` is a figure, `stuprogram` a program, ...), no longer from the
  label prefix; every label of studium in an annex has the type annex.
  `\studium_label:nn` sets `\@currentcounter` (and zref-clever's current
  counter, also inside amsmath environments).
- Several labels: `\sturef{fig:a,fig:b,tab:t}` gives "Figures 1.1 and 1.2 and
  Table 1.1"; three or more consecutive numbers become a range ("Figures 1.1
  to 1.4"). Names and numbers are one link (`nameinlink`), names capitalised
  (`cap`), as before; `prefix=` and the "see" of `\stuseeref` are no longer
  part of the link.
- Equations now read "Equation (1.1)" (zref-clever's equation type).
- Names of the types program and annex in all eight languages of studium;
  Russian (no zref-clever language file in 0.4.3) declared with its names
  and separators.
- New package key `zref-clever={...}` (given to `\zcsetup`, as zref-clever
  takes no load-time options).
- Removed: the warning for an unknown label prefix (`ref-type-unknown`): any
  label now has a type. The "Did you mean ...?" suggestions stay, for each
  label of the list.
- Tests: new `pkg-ref-multiple`, `pkg-ref-russian` (multirun); the reference
  tests show the typeset text instead of spying on `\hyperref`.
- Removed stray `.tlg.orig` files from `testfiles-multirun` (separate commit).

### Equation keys only when the bracket touches (roadmap 0.8.1)

- `stuequation` and `stuequation*` read `[keys]` only when `[` directly follows
  `\begin{stuequation}` (xparse `!O{}`). A bracket after a space or a line
  break is maths: `\begin{stuequation}` + new line + `[A, B] = AB - BA`.
- The inner `aligned` gets an explicit `[c]`, so a formula that starts with a
  bracket is no longer taken for its position argument (no amsmath warning).
- New test `mod-math-bracket`.

## [0.8.0] - 2026-12-08

Rename and split (roadmap 0.8.0). Breaking: every document must be updated
(no compatibility layer before 1.0).

### Tests: same logs on TeX Live and MiKTeX

- `l3build-normalise.lua` joins the continuation lines of studium's messages
  (`(studium)   ...`): TeX Live 2023 wraps them, newer LaTeX (MiKTeX) does
  not. The source line of errors raised before `\START` is normalised too.
- The warning `structure-changed` (given after the last page) is recorded
  as `page end`: the page counter there depends on the LaTeX version.
- `pkg-issues`: `##1` in `\SHOWISSUES` (the test raised a TeX error);
  `mod-code-placement`: the program's file output is left out of the log.

### `modules={!<module>}` (roadmap 0.8.0)

- A module marked `!` is left out: `modules={!chem, !bib}` loads every
  module but chem and bib (before, leaving one out meant listing all the
  others). Items are read in order; a list that starts with `!` starts from
  `all`; removing `figure` or `table` keeps the other one of `floats`; an
  unknown module after `!` is the usual `module-unknown` error.
- studium-report: a module the class needs (`figure`, `bib`) stays loaded,
  with the warning `module-required`.
- New tests `pkg-modules-not`, `cls-modules-not`.

### One `\val` (roadmap 0.8.0)

- `\valname{<name>}` and `\valsymbol{<name>}` are removed: `\val[name]{<name>}`
  gives the name and the new key `\val[symbol]{<name>}` the symbol (in
  math). `\val` is now the only command that recalls a value (with `num`,
  `unit`, `name`, `symbol`, `pm`).
- Manual, `documentation.txt`, `demo-units`, `studium.cwl`, test `pkg-units`
  and `cls-doc-interface` updated.

### `\stusetup[<setting>]` (roadmap 0.8.0)

- `\stusetup` takes an optional setting: the keys are then those of that
  setting, which is not repeated. `\stusetup[position]{figure=h, table=b}`
  is `\stusetup{position={figure=h, table=b}}`; any key that takes keys
  works (`paths`, `toc`, `size`, `ref`, a module: `\stusetup[figure]{...}`).
- New test `pkg-stusetup-setting`.

### Speed and messages (roadmap 0.8.0, "Faster commands", "Clearer messages")
- **Faster**: no regular expression in code that runs at every call.
  `\sturef` 3-4x faster, each line of the lists of figures/tables/... about
  30x faster, `\stuqty`/`\val` about 0.5 ms less each, size and placement
  checks about 0.25 ms less each.  On a 38-page report: body about 25 %
  faster, output unchanged.
- **Unknown options** of `\stuinclude`, `\stufigure`, `\stusubfigure`,
  `\stuprogram`, `\stuincludeprogram`, `stuequation`, `stutable`, `\sturef`,
  `\stuqty`, `\val`, `\stuvalue` and the sectioning commands give an error
  that lists the valid options and suggests the closest one
  ("Did you mean 'width'?").
- **Missing files**: a missing image or program file is an error that names
  the folder (`paths=`), with a framed placeholder (before: graphicx's error,
  or a Python traceback and two minted errors).
- **Empty file name or language** (`\stufigure{}`, `\stuincludeprogram{}{python}`)
  is an error: an empty mandatory argument never means "leave it out".
- **Invalid size** (`width=abc`): one clear error, 0.5 used (before: six
  low-level TeX errors).
- **Decimal comma**: `\stuvalue{g}{9,81}{...}` and `\stuqty{9,81}{...}` read
  9.81 (before: `\stuvalue` stored the tuple "(9, 81)" without any message).
- **`\sturef`**: a warning for an unknown type (`xyz:...`), and for an
  undefined label that exists with a type ("Reference 'intro' is undefined.
  Did you mean \sturef{chap:intro}?").
- The new messages are listed in `documentation.txt` ("Checks").

### Fixed
- Every document printed 17 warnings "Options ignored: studium-core is
  already loaded" (one per module): a module loaded without options has an
  empty, not an undefined, option list.
- `\stucleanline{A \textbf{bold} caption.}` stopped with "TeX capacity
  exceeded" (the text is now expanded with `\protected@edef`).
- The class options were processed a second time by studium-core each time
  a module was loaded (LaTeX calls the option handler of a package that is
  required again): with `studium.sty`, a class option `lang=` or `modules=`
  gave one "can only be given when studium is loaded" error per module.
  studium-core now processes its options once.
- Placement `H` without the code module (roadmap 0.8.0): only minted
  loaded the float package, so `\stufigure{...}{...}[H]` with
  `modules={figure}` (or studium-figure / studium-table alone) gave
  "Unknown float option `H'". studium-floatbase now loads float (new
  package key `float={...}`); tests `mod-figure-placement`,
  `mod-table-placement`, `mod-code-placement`.
- `\stuprogram` reported an unknown option two or three times (its options
  are read to measure the listing, then to typeset it): now once.

### Split into modules
- **One file per module** (roadmap 0.8.0, "Bundle layout"): `studium.sty`
  (main: `modules={...}`, default all; also loads geometry and enumitem),
  `studium-core.sty`, `studium-floatbase.sty` (internal), `studium-floats.sty`
  (group: figure + table), `studium-figure.sty`, `studium-table.sty`,
  `studium-code.sty`, `studium-math.sty`, `studium-refs.sty`,
  `studium-bib.sty`, `studium-units.sty`, `studium-chem.sty`, and empty
  modules for later versions (`-columns`, `-data`, `-theorem`, `-glossary`,
  `-callout`, `-check`, `-title`, `-contrib`).
- Every module loads alone (`\usepackage{studium-table}`) with only the
  packages it needs; the options go to the first module loaded (a later
  module warns and ignores its own: use `\stusetup`).
- A command of a module that is not loaded is an error naming the module.
- **Minimum LaTeX 2024-06-01** (roadmap 0.8.0): `\NeedsTeXFormat` in every
  file; the CI job "Oldest LaTeX" typesets the demos with TeX Live 2024
  (was 2023). MiKTeX and TeX Live 2024 or later are supported.
- **One `\val`** (roadmap 0.8.0, "Naming"): `\val[num]{g}` (the number),
  `\val[unit]{g}` (the unit), `\val[name]{g}` (the name) and `\val[pm]{g}`
  (with the uncertainty) replace `\valnum`, `\valunit` and
  `\val[uncertainty]`, which are removed. `\stuqty` keeps
  `uncertainty=<number>`; an unknown key of `\val` now names `\val` alone.
- **Performance script** (roadmap 0.8.0): `perf/perf.py` measures the
  load time of studium, of each module and of the class, and one run of
  every demo; `--record` keeps the result in `perf/results/<version>.json`,
  `--compare A B` compares two versions. First record: 0.8.0 (TeX Live
  2023, cloud machine). The former report benchmark is now
  `perf/report.py` and copies every `studium*.sty`.
- **Issue core** (roadmap 0.8.0): `\studium_issue:nnn {<kind>}{<text>}{<page>}`
  records every problem (`\g_studium_issues_seq`) and writes a line
  "studium issue (<kind>, page <n>): ..." to the log; `\studium_error:nn...`
  and `\studium_warning:nn...` (used by every module instead of
  `\msg_error`/`\msg_warning`) report and record; the end of the log gives
  the number of errors and warnings. Named `\studium_issue:nnn` (not
  `\__stu_issue:nnn` as in the roadmap) to follow the `studium` expl3
  module of the code.
- **One "Did you mean ...?"** (roadmap 0.8.0): `\studium_suggest:nnN`
  (edit distance, at most two letters) for unknown keys, modules, values,
  unit systems and labels (labels of the previous run, read from the
  `.aux` file). Test `pkg-issues` (config-multirun).
- **Module settings** (roadmap 0.8.0): `<module>={...}` as a load option or
  with `\stusetup` gathers the settings of one module:
  `figure={position=, size=, subsize=, path=}`, `table={position=}`,
  `floats={position=}`, `code={position=, size=, path=}`, `bib={path=}`,
  `units={system=}` (`units=<system>` still works). They set the same
  values as `paths=`, `position=` and `size=`. Test `pkg-options-modules`.
- **Class key `modules={...}`** (roadmap 0.8.0): the class loads only the
  chosen modules plus those it needs itself (figure for the title page
  images, bib for `\stubibliography`); the module settings are also class
  options. With `modules={floats,math,refs,units}` a report compiles about
  15 % faster and without `-shell-escape`. Test `cls-modules`.
- bbm, upgreek -> studium-math; multirow -> studium-table; mhchem ->
  studium-chem; enumitem -> studium.sty only.
- Hooks are declared by their module (`stu/figure/...` in studium-figure,
  ...).
- Same date and version (2026/12/08 V0.8.0) in every file;
  `\RequirePackage{studium-...}[<date>]` warns on mixed versions;
  `l3build tag <version>` updates them all (`update_tag` in `build.lua`).

### Documentation
- **User manual** `studium-doc.tex` (typeset by `l3build doc`, or
  `l3build doc studium-doc` alone, into `demo/studium-doc.pdf`): every
  module, option, command, environment, key, hook and word of 0.8.0, with
  the class, the error messages and the naming conventions. Its examples
  are typeset by the package itself (it loads `studium` without the modules
  code and bib: no `-shell-escape`, no biber).
- `studium-doc.tex` is part of the work (LPPL "This work consists of" list
  in every file and in the README).
- New test `cls-doc-interface`: every command, environment, word and key
  that the manual documents exists (fails when one is renamed or removed
  without updating the manual).

### Tests (split)
- New `mod-<module>` test for each module loaded alone (packages loaded,
  one of its commands, the error for a command of another module).

### Renamed (all files)
- **Name `studium`, prefix `stu`** (the working name of the roadmap, chosen
  2026-12-06; the GitHub repository is now `NewEarth5/studium` and every
  link points there).
  - Files: `mypackage.sty` -> `studium.sty`, `myreport.cls` ->
    `studium-report.cls`, `mypackage.cwl` -> `studium.cwl`, `myreport.cwl`
    -> `studium-report.cwl`, demos `demo-my*.tex` -> `demo-stu*.tex`.
  - Document commands, environments, words and counters: `\my...` ->
    `\stu...` (`\stufigure`, `stutable`, `\stufigurename`, counter
    `stufigure`, `\thestufigure`, page style `stualph`, list files
    `.stutoc`, `.stulof`, ...); `\mypackagesetup` -> `\stusetup`.
    `\val`, `\valnum`, `\valunit`, `\valname`, `\valsymbol` keep their
    names.
  - Options and keys: `\usepackage[...]{studium}`,
    `\documentclass[...]{studium-report}`; key families `studium/...` and
    `studium-report/...`.
  - Messages: `Package studium Error`, `Class studium-report Error`.
  - Hooks: `mypackage/...` and `myreport/...` -> `stu/...`
    (`stu/figure/before`, `stu/caption`, `stu/chapter/after`, ...).
  - Colours: `studium-program-bg`, `studium-program-numbg`,
    `studium-program-num`.
  - Programmer interface: `\studium_...`, `\l_studium_...`; internals
    `\__studium_...`, `\__studium_report_...`, `\studium@...`.
- Commands that will replace a LaTeX command (`\chapter`, `figure`) keep
  the `stu` prefix until the standard floats (0.8.1) and sectioning (0.8.2).

### Tests
- Every test, `.tlg` and demo renamed with the code; the test names
  (`pkg-...`, `cls-...`) and the helpers `mytest-helpers.tex`,
  `mydemo.sty` keep their names.

## [0.7.5] - 2026-12-08

The roadmap moved from `TODO.txt` to `ROADMAP.md` (adopted 2026-12-06:
working name studium, rename and module split planned for 0.8.0; the
0.7.5 items are unchanged).

### Licence (all files)
- Copyright line and LPPL 1.3c notice ("or any later version",
  maintenance status "maintained", Current Maintainer Alexandre Lindsey)
  at the top of `mypackage.sty`, `myreport.cls`, the `.cwl` files,
  `documentation.txt`, `mydemo.sty`, the test helpers and the l3build
  files; README "Licence" section (roadmap 0.7.5, "LPPL 1.3c notice").

### mypackage.sty

#### Added
- **Values and units** (roadmap 0.7.5): siunitx is loaded (key
  `siunitx={...}`, `\sisetup` in `\mypackagesetup`).
  `\myqty[<keys>]{<number>}{<unit>}` converts a quantity into the unit
  system of the document (option `units=SI|imperial|<system>|none`, default
  none) or of the key `system=`, unit by unit (prefixes, `\per`, powers;
  temperature offsets only for a lone unit, key `difference`), with
  `display=converted|original|both`, rounding to the significant figures of
  the number typed (`precision=` overrides it) and `siunitx={...}`.
  `\myvalue[uncertainty=, symbol=, name=]{<name>}{<number or expression>}{<unit>}`
  declares a value (expressions of numbers, earlier values and `\fpeval`
  functions; text is an error), `\myvalues{<file>}` reads a values file,
  `\val`, `\valnum`, `\valunit`, `\valname`, `\valsymbol` recall it.
  `\mynewunitsystem{<name>}{<unit> = {<target>, <factor>[, offset=]}}`
  declares a system; SI and imperial are shipped. Imperial and US units
  (`\inch`, `\foot`, `\yard`, `\mile`, `\ounce`, `\pound`, `\poundforce`,
  `\psi`, `\gallon`, `\fluidounce`, `\acre`, `\degreeFahrenheit`,
  `\horsepower`, `\BTU`) are siunitx units. The roadmap's `expr={...}` key
  became the third argument of `\myvalue` (consistent commands).
- **Hooks for overrides** (roadmap 0.7.5): `mypackage/<object>/before` and
  `.../after` for figure, subfig, subfigure, table, subtab, subtable,
  program, pseudocode and equation; `mypackage/caption` and
  `mypackage/subcaption` at the start of the captions. Listed in
  `documentation.txt`; the names become `stu/...` with the 0.8.0 rename.
- **Options of the loaded packages** (roadmap 0.7.5, "Package options"):
  one key per package loaded by mypackage, `<package>={<options>}`
  (adjustbox, amsmath, babel, bbm, biblatex, bookmark, caption, csquotes,
  enumitem, fontenc, geometry, graphicx, hyperref, mhchem, minted,
  multirow, subcaption, svg, tabularx, tcolorbox, upgreek, xurl, xcolor). Weakest first: the defaults of
  mypackage, the options passed with `\PassOptionsToPackage`, the key. The
  defaults are unchanged.
- `\mypackagesetup{<keys>}`: the options of mypackage after loading
  (`paths`, `position`, `toc`, `size` and the package keys, which go
  through `\hypersetup`, `\geometry`, `\captionsetup`, `\setminted`,
  `\ExecuteBibliographyOptions`, `\tcbset`, `\setlist`, `\setkeys{Gin}`,
  `\svgsetup`, `\mhchemoptions`, `\ExecuteQuoteOptions`, `\bookmarksetup`). `lang` and the packages without a setup
  command give the error "can only be given when mypackage is loaded".
- **Sub-tables** (from the project variants): environments `mysubtab` /
  `mysubtab*` (a table made of sub-tables, label `tab:<label>`) and
  `mysubtable` (`[<options>]{<columns>}[<caption>]{<width>}[<position>]`,
  label `tab:<label>:<letter>`, counter `mysubtable`, `\themysubtable`).
  The widths follow the rules of `\mysubfigure` (shares of the row after
  the gaps, rows, warning, `base=`).
- `mypseudocode` loads nothing itself any more: mypackage loads `clrscode3e`
  at the end of the preamble, unless `algpseudocode`, `algorithmic`,
  `algorithm2e` or `clrscode` is loaded (they define the same commands).
  `mypseudocode` without `codebox` gives the error "mypseudocode needs the
  codebox environment of the package clrscode3e" (roadmap 0.7.5, "Error
  message when mypseudocode is used without clrscode3e").
- **Sizes** (roadmap 0.7.5, "Better and more consistent size controls").
  Every size of a command is a number or a length; a number is read
  according to a *base*:
  - `text` (default): a fraction (0 to 1) of `\textwidth` for a width and
    of `\textheight` for a height (inside a subfigure, `\textwidth` is the
    width of the subfigure), as before;
  - `none`: no base, every size needs a unit, as in LaTeX (a number is an
    error and is then read as `text`);
  - a unit (`em`, `ex`, `pt`, `pc`, `in`, `cm`, `mm`, `bp`, `dd`, `cc`,
    `sp`, `px`): the unit of the numbers (`base=cm`: `5` is `5cm`).

  A length (`5cm`, `0.3\linewidth`) is used as it is with every base.
- Package option `size=<base>` or `size={base=..., gap=..., figure={...},
  subfigure={...}, program={...}}` (also an option of `myreport`): the base
  of the document, the space between two subfigures (`1em`) and the
  default sizes of `\myfigure`/`\myinclude` (`height=0.2`), of the image of
  `\mysubfigure` (`width=1`) and of `\myprogram`/`\myincludeprogram` (the
  width of the line). A default keeps the base given with it, whatever the
  order of the keys: `size={base=cm}` does not turn `height=0.2` into
  0.2 cm.
- Option `base=` of `\myinclude`, `\myfigure`, `\mysubfigure` (also for its
  `<width>`), `\myincludeprogram` and `\myprogram`: the base for this
  command only.
- Option `natural` of `\myinclude`, `\myfigure`, `\mysubfigure`: the
  natural size of the image.
- Options `width=` (the listing is centred) and `base=` of
  `\myincludeprogram` and `\myprogram`; `numwidth=` is a size too.
- Messages: error "Unknown size base", error "The size '2' has no unit"
  (`base=none`), warning "The size '1.5' is not between 0 and 1"
  (`base=text`), warning "The subfigures of row <n> of figure '<label>'
  are <length> wider than the line".
- Programmer interface: `\mypackage_size_resolve:Nnnn <tl> {<base>}
  {<size>} {<w|h>}` and `\l_mypackage_size_fraction_bool`.

- **Robustness** (roadmap 0.7.5, "Improve robustness"):
  - the package loads what it uses: `amsmath` (`myequation` is built on
    `aligned`; it was only loaded by the class), `csquotes` (biblatex
    asked for it), `bookmark` (hyperref asked for it);
  - placements are checked: `position=...` and the trailing
    `[<placement>]` of the floats accept only the letters `h t b p H !`
    (error `position-invalid`; a key keeps its previous value, a float
    gets LaTeX's default placement);
  - `\mysubfigure` and `mysubtable` outside any float (`mysubfig`,
    `mysubtab`, `figure`, `table`, ...) are an error (`sub-outside`) and
    are left out (they used to make a stray sub-object in the text); alone
    in a `figure` or `table` they still work;
  - the first `\printbibliography` warns when the file of
    `paths={sources=...}` does not exist (`bib-not-found`);
  - `\NeedsTeXFormat{LaTeX2e}[2023-11-01]` (was 2022-06-01, which the
    package did not work with: it uses e-type expl3 functions): the oldest
    LaTeX tested, TeX Live 2023;
  - the default placement of every float type is `htbp` (was `h`, which
    LaTeX turned into `ht` with a warning for every float): floats may now
    also go to the bottom of a page or to a page of floats;
  - bbm, enumitem, mhchem, multirow and upgreek, which the package itself
    does not use, stay loaded until 0.8.0 (they become opt-in with the
    module split, see the roadmap).

#### Changed
- **Consistent commands** (roadmap 0.7.5, "Make commands consistent").
  Rules: labels and other settings are keys of the first optional
  argument; no command has a mandatory label; an empty mandatory argument
  never means "nothing"; an optional argument may sit between two
  mandatory ones (`[<short>]{<caption>}`); the float position stays the
  last optional argument, read only when it touches the closing brace (a
  `[` on the next line is text). Unknown keys are errors. Old documents
  must be updated (breaking before 1.0 is accepted):
  - common keys of the objects: `label=` (replaces the automatic label, or
    gives one) and `short=` (the text in the list; overrides `[<short>]`);
  - `\myfigure[label=..., short=..., <image options>]{<file>}...`: the
    default label stays `fig:<file name>`;
  - `mysubfig(*)` / `mysubtab(*)`: `{<label>}[<short>]{<caption>}` becomes
    `[label=..., short=...]{<caption>}`. Without `label=` the group and its
    sub-objects have no label; `label=` on a `\mysubfigure` /
    `mysubtable` gives it `fig:<label>` / `tab:<label>` instead of
    `<prefix>:<group>:<letter>`;
  - `mytable(*)`: `{<columns>}{<label>}` becomes `[label=...]{<columns>}`
    (no label without it);
  - `\myprogram(*)`: `{<label>}{<file>}{<lang>}` becomes
    `[label=...]{<file>}{<lang>}`; the default label is
    `code:<extension>:<file name>`;
  - `mypseudocode(*)`: `{<label>}` becomes `[label=..., short=...]` (no
    label without it);
  - `myequation[label=..., name=...]` is always numbered; `myequation*`
    is never numbered and takes `[name=...]` only (listed without a
    number when it has a name). Before: `myequation[<label>]{<name>}`,
    numbered only with a label, and `myequation*[<label>]`;
  - `\myref` / `\myseeref`: `[<prefix>]` becomes `[prefix=...]` (keep the
    braces for a final space: `prefix={the }`).
- `\mysubfigure`: with `base=text`, `<width>` is a fraction of the space
  left in its row by the gaps between the subfigures (`size={gap=...}`),
  not of `\textwidth`: widths that add up to 1 fill the row exactly
  (before, `0.5` + `0.5` did not fit and the second subfigure went to the
  next line). `mysub` reads its content twice to count the subfigures of
  each row (a row ends at `\\`, `\newline` or a blank line; the first pass
  typesets nothing). The space typed between two `\mysubfigure` is
  replaced by the gap; `\hfill` is kept. Existing documents with widths
  such as `0.48` + `\hfill` + `0.48` keep their layout, with slightly
  narrower subfigures (the gap is taken out).
- `\mysubfigure` and `mysubtable`: the default `<position>` is `t`, and
  `t` now really lines up the bottoms of the images (of the tables), so the
  captions of a row start on the same line (before, the label anchor made
  `t` align the tops, like `T`). `T` aligns the tops.
- `\mysubfigure`: the sub-caption is at least 3/4 of the width of the
  subfigure, as the caption of `\myfigure` (before: as wide as the image,
  a narrow image had a sub-caption of one word per line).
- `\myinclude`, `\myfigure`, `\mysubfigure`: the default size is used when
  the options give no `width=`, `height=` or `natural` (before: only when
  the optional argument was absent; `\myinclude[]{...}` gave the natural
  size, use `natural` for that now).
- `\myprogram`: the listing and its caption are made before the float,
  then centred in it (a narrower listing would otherwise get its caption at
  the left of the line: the `listing` float of the `float` package places
  captions itself).
- `\mysub`, `mysub*`: the content is read as an argument (`+b`); it cannot
  contain verbatim material (it could not before either, inside a float).
- `mysub` / `mysub*` renamed `mysubfig` / `mysubfig*` (pairs with
  `mysubtab`; no alias, breaking before 1.0 is accepted).
- With parts, figures, tables, programs and equations are numbered
  `<part>.<n>` (before `<part>.<chapter>.<n>`).  The numbered objects
  restart at each new number of the level shown in their number (the
  highest level used); this is now done by the package (`\counterwithin*`,
  moved when the highest level changes), not by the class, so that every
  class using mypackage gets it.
- `mytable` / `mytable*`: the tabular is typeset in a box first and the
  caption is as wide as the table (at least 0.75 `\linewidth`, as for
  figures), instead of the whole line. The rows are read as an argument
  (`+b`): no verbatim material inside. The row-colour options are kept.
- `\myref`, `\myseeref`: a non-breaking space between the word and the
  number ("Figure~1.2"), so that they are never split across lines.
  `\myref` also accepts a label without `:` (`abst`, `intro`).
- Programs: black and white by default: minted style `bw` (class/type and
  imported names not in bold), white background and number column, black
  frame of 0.5pt, grey line numbers, `\small` code. The former colours stay
  available (`bgcol=mypackage-program-bg, numbgcol=mypackage-program-numbg,
  numcol=mypackage-program-num`).
- Message "The subfigures of row ..." is now `sub-row-too-wide`, shared by
  sub-figures and sub-tables ("The subtables of row <n> of table ...").

#### Fixed
- minted 2 (TeX Live 2023 and older): the "keywords only in bold" setting
  broke every style (`\minted@defstyle` takes an argument there); it now
  uses the command hook `cmd/minted@defstyle/after`, which works with
  minted 2 and 3.
- csquotes is loaded after minted (fvextra warned when it came first).
- Options given to hyperref, geometry or minted before mypackage
  (`\PassOptionsToPackage{colorlinks=false}{hyperref}`, or loading the
  package first) were overridden by the `\hypersetup`, `\geometry` and
  `\setminted` of mypackage; they now win over its defaults (roadmap
  0.7.5, "Make hyperref options actually affect the document").
- The same image used twice in `\myfigure` no longer needs a duplicate
  label: give the second one `label=`. Known issue of 0.7.0.
- `\myfigure` in a subfolder of the images folder
  (`\myfigure{diagrams/flow.png}`): the label is `fig:flow`; checked with a
  new test (it already worked).
- `\myinclude`/`\myfigure`/`\mysubfigure` with both `height=` and `width=`
  no longer distort the image: it keeps its proportions and fits in the
  box (`keepaspectratio`; `.svg` files already did). Known issue of 0.7.0.

#### Checked, unchanged
- `\myfigure` (`width=1`), `\myprogram`, `mypseudocode`: no padding is
  added around the content, a size of 100 % fits the line. In a list,
  `width=1` is still `\textwidth` (wider than the line of the list), as
  before.
- `mytable`: column widths do not include `\tabcolsep` and the rules, so
  `p{}` columns adding up to `\textwidth` are overfull; left for 0.8.0
  (percentage column type).

#### Removed
- `chemmacros` is no longer loaded (heavy, unused by the package; load it
  in the document if needed). As a side effect, the `psfrag.pro` special
  it brought into every PDF is gone.
- `mysub`, `mysub*` (see `mysubfig`).

### myreport.cls

#### Added
- **Unit system option**: `units=` is passed on to mypackage, like
  `siunitx={...}`.
- **Hooks for overrides**: `myreport/<level>/before` and `.../after` for
  every heading level, `myreport/titlepage/...` and
  `myreport/bibliography/...`.
- **Layout options** (roadmap 0.7.5): `layout={paper=..., margins=...,
  sides=one|two, spacing=..., mode=print|screen}`. paper and margins go to
  geometry (`margins=<length>` or `{top, bottom, left, right, inner, outer,
  binding}`), sides to the report class (`oneside`/`twoside`), spacing
  (`single`, `onehalf`, `double`, a factor or a length) to `\linespread`;
  `mode=print` is two-sided with black links, `mode=screen` one-sided with
  coloured links. The keys `geometry=`, `hyperref=` and `sides=` win.
- **Page numbering** (roadmap 0.7.5): `pagenumbering={front=..., main=...,
  annex=per-annex|continue|alph, bib=continue|<style>}`. A part of the
  document left and resumed continues its numbers.
- **Annex sectioning per level** (roadmap 0.7.5, class options):
  `sectioning={annex={part=..., chapter=..., section=..., subsection=...,
  subsubsection=...}}` gives each level of the annexes its own page break
  (`break` or `nobreak`); a level not given breaks as in the main matter.
  `annex=<break|nobreak>` still sets every level at once, and
  `sectioning=<value>` sets the annexes too. The highest level of an
  annex still always starts a new page.
  Changed on the way: `annex=break` now makes every annex level break
  (before, it meant "as the main matter", which is now the default when
  `annex` is not given).
- The keys `<package>={...}` of mypackage are class options too (passed on).
- PDF properties: the title (`\mytitle`) and the authors (`\myaddauthor`,
  "First Last") fill `pdftitle` and `pdfauthor` before the first page is
  shipped out, unless the document set them.
- Keys for the packages the class loads itself: `amsmath`, `amsfonts`,
  `amssymb` and the font packages (`lmodern`, `tgtermes`, ..., `newtxtext`,
  `newtxmath`), stronger than `\PassOptionsToPackage` (roadmap 0.7.5, class
  options, "Change every package's default options").
- Class option `size` (passed on to mypackage, like `paths`, `position`
  and `toc`).
- `text={fontfamily=newtx}`: loads `newtxtext` and `newtxmath`
  (Times-like text and maths); the default stays `cmr`.

- **Robustness**: `sectioning` accepts only `break` or `nobreak` (one
  error `sectioning-invalid` for `sectioning=<value>`, the l3keys error
  for `sectioning={<level>=<value>}`; the values are unchanged);
  `text={fontsize=...}` only `10pt`, `11pt`, `12pt`; an unknown
  `text={fontfamily=...}` is an error (`font-unknown`, listing the known
  families) and falls back to `cmr` (it used to set `\familydefault` to
  an unknown family). `amsmath` is now loaded by mypackage (the class key
  `amsmath=` still works).

#### Changed
- **Page numbers** (new defaults, see `pagenumbering`): front matter in
  lowercase roman (was uppercase), the title page counting as i (not
  printed); the bibliography continues the arabic numbers of the main
  matter (it restarted at i); annex pages are A-1, A-2, ..., B-1 (were a,
  b, ...).
- **Consistent commands** (see mypackage):
  - `\mypart` ... `\mysubsubsection`: `{<title>}[<keys>]` becomes
    `[<keys>]{<title>}`; new key `short=` (text in the table of
    contents);
  - `\mytableofcontents`, `\mylistoffigures`, `\mylistoftables`,
    `\mylistofprograms`, `\mylistofequations`, `\mybibliography`: the
    optional `[<label>]` is removed; their labels are fixed: `toc`, `lof`,
    `lot`, `lop`, `loe`, `bib` (first use only). `\myref{lof}` writes the
    name of the list;
  - `\mycourse{<name>}[<ID>]` becomes `\mycourse[id=<ID>]{<name>}`;
  - `\myaddprofessor*`, `\myaddassistant*`, `\myaddauthor*` (female)
    become `[gender=f]`; `\myaddauthor{..}{..}[<ID>]` becomes
    `[id=<ID>]`;
  - `\mytitle*` becomes `\mytitle[underline=false]`;
  - `\mymaketitle[<n>]` / `\mymaketitle*` become
    `\mymaketitle[style=<n>]` / `[margins=page]`.
- `\myintroduction(*)`: always unnumbered, at the highest level used,
  label `intro` (first introduction only); the options `number=` and
  `label=` are removed. `*`: not in the table of contents.
- `\myabstract(*)`: label `abst` (first abstract only); the optional
  `<label>` is removed.
- A sectioning command with `number=<n>` now steps the counter to `<n>`,
  so that lower levels and numbered objects restart too.
- The reset of the numbered objects at sections, subsections and
  subsubsections moved into mypackage (see above).

### Tests
- Values and units: new `pkg-units` (`\qty`, `\num` and `\unit` replaced by
  commands that write the options, number and unit given to siunitx;
  values file `support/units-values.tex`); `cls-options-forwarded` shows
  `units=`. New demo `demo-units.tex`.
- Hooks: new `pkg-hooks`, `cls-hooks` (order of the hooks).
- Layout: new `cls-layout`, `cls-pagenumbering`, `cls-pagenumbering-styles`,
  `cls-pagenumbering-continue` (multirun); about 30 `.tlg` files with the
  new page numbers.
- Annex sectioning: new `cls-sectioning-annex-levels` (multirun);
  `cls-options-sectioning` and `cls-options-sectioning-keys` show the
  annex levels.
- Robustness: new `pkg-robustness`, `cls-robustness`; `pkg-load` lists
  amsmath, bookmark, csquotes; `pkg-options-packages` also checks
  `amsmath={fleqn}`.
- `cls-robustness` checks the unknown font family in the document (the
  error at load time printed a line number of the class, which changed at
  every edit).
- CI: new job "Oldest LaTeX (TeX Live 2023)" in `tests.yml` (typesets
  every demo with TeX Live 2023).
- Package options: new `pkg-options-packages`, `pkg-options-preloaded`,
  `cls-options-packages`, `cls-pdfinfo`, `cls-pdfinfo-user`.
- Consistent commands: new `pkg-labels-keys` (multirun) and
  `pkg-commands-syntax`.
- Merge of the project variants: new `pkg-subtable` (multirun),
  `pkg-subtable-size`, `cls-font-newtx`, `cls-numbering-parts` (multirun),
  `pkg-figure-subfolder` (multirun); `compat-algorithms` checks the
  `mypseudocode` error; `compat-chemistry` no longer expects `\ch`;
  `pkg-load` (packages, `mysubfig`, `mysubtab`, `mysubtable`); the
  front-matter and reference tests use the fixed labels `abst` / `intro`.
- New: `pkg-options-size`, `pkg-options-size-keys`, `pkg-size`,
  `pkg-subfigure-size`, `pkg-program-size` (`testfiles/`).
- `pkg-include`: the empty option list now gives the default size, a new
  line for `natural`; both sizes keep the proportions.
- `cls-options-forwarded`: the `size` option.
- `.tlg` changes of existing tests: the subfigure widths and sub-captions
  (`pkg-subfigure`, ...), `\myfigure` with both sizes (`pkg-figure`), the
  boxes of `\myprogram` floats.

## [0.7.0] - 2026-11-03

Refactoring release (roadmap 0.7.0). The commands, their arguments and the
output are unchanged: the demo report gives a pixel-identical PDF and every
test of 0.6.5 gives the same result, except for the internal names that the
tests print and the fixes below. What changed is underneath: the code is
organised in reusable functions, every name follows one convention, the
document is final after fewer LaTeX runs and `\myprogram` typesets each
listing once.

### Naming conventions (both files)

- **Document interface** (public, stable): the commands and environments
  `\my...`, the words `\my<word>name`, the counters `my<level>` /
  `my<object>` and their `\themy...`, the page style `myalph`, the
  utilities `\mycleantext`, `\mycleanline`, `\mycleanfirstline`,
  `\mylenmax`, `\mylenmin`, `\myhighestsec`, `\mycurrentacyear`.
- **Programmer interface** (public, used by the class and usable by other
  packages): expl3 functions `\mypackage_<name>:<args>` and variables
  `\l_mypackage_...` (see "Added").
- **Private**: `\__mypackage_...`, `\__myreport_...` and their variables,
  the keys `mypackage/...`, `myreport/...`; a few LaTeX2e-level internals
  `\mypackage@...`. Private names may change at any version.
- Names written to auxiliary files keep a LaTeX2e form and are stable
  (`\mypackage@structure`, `\my<level>box`, `\mycleanfirstline`), so that
  the files left by an older version still compile.

### mypackage.sty

#### Added
- `\mycurrentacyear`: new name of `\currentacyear`, now **expandable**
  (usable in `\edef`, `\typeout`, PDF metadata).
- First run: when the `.aux` file has no information on the sectioning
  levels (first compilation, deleted `.aux`), the source of the document
  (`\jobname.tex` and the files it `\input`s, `\include`s or `\subfile`s)
  is read at `\begin{document}`; every `\mypart`, `\mychapter`, ... found
  outside comments counts as used. The numbering, the TOC, the lists and
  the labels are right from the first run: the demo report (with and
  without bibliography) is final after **2 LaTeX runs** (+ biber) instead
  of 3. Reading a 5000-line document takes about 0.2 s, on the first run
  only.
- Warning "The sectioning levels used by the document have changed. Rerun
  to get the numbering right." when the levels registered during a run
  differ from the ones used for the numbering (the word "Rerun" lets
  latexmk and LaTeX Workshop recompile).
- Programmer interface: `\mypackage_register_level:n`,
  `\mypackage_level_set_used:n`, `\mypackage_if_level_used:n(TF)`,
  `\mypackage_if_above_used:n(TF)`, `\mypackage_highest_level:`,
  `\mypackage_level_index:n`, `\c_mypackage_levels_clist`,
  `\mypackage_add_to_toc:nn`, `\mypackage_anchor:n`,
  `\mypackage_anchor_name:n`, `\mypackage_label:nn`,
  `\mypackage_label_name:nn`, `\mypackage_if_pagenumbering:n(TF)`,
  `\mypackage_dotfill:`, `\mypackage_bib_category_name:n`,
  `\g_mypackage_bib_categories_seq`, `\mypackage_deprecated:nn`,
  `\l_mypackage_annex_bool`, `\l_mypackage_bibliography_bool`.
- Words are defined as tables (`\mypackage@definewords{<table>}{<word> =
  <text>, ...}`) registered for babel's language names
  (`\mypackage@registerwords`); bibliography categories likewise
  (`\mypackage@bibcategory{<name>}{<word>}{<entry types>}`): one line per
  word or category instead of three, a basis for 0.8.0.

#### Changed
- Options are processed with l3keys (`\ProcessKeyOptions`, kernel
  2022-06-01) instead of kvoptions/kvsetkeys/xstring, which are **no longer
  loaded** (load them yourself if your document uses them). Same keys, same
  values; an unknown option gives l3keys' error message.
- Sectioning levels: each level is written **once** to the `.aux` file (per
  `.aux` file: an `\include`d file has its own), as
  `\mypackage@structure{<level>}`, instead of one line per heading. When the
  `.aux` file has this information, the levels it gives are used for the
  whole run, so a level that is no longer used is **reset**. The lines
  written by 0.6.5 are ignored.
- `\myprogram` typesets each listing **once** (0.6.5: twice for a floated
  listing, three times for one in the text flow): the box made to measure
  the listing is the one put in the float. A listing whose non-empty lines
  alone are taller than `\textheight - 1cm` is typeset in the text flow
  without being measured; only a measured listing that does not fit is
  typeset twice. The test is now "listing and caption shorter than
  `\textheight - 1cm`" (0.6.5 compared the height above the centre of a
  centred box with half of that, which is about the same).
- Bibliography numbering without biblatex's `defernumbers` (which needed one
  more LaTeX run): a source map gives every entry a `presort` value from its
  category (`mp00` for the entries of no category, `mp01`, `mp02`, ... in
  printing order), the first sort key of biblatex's schemes, so biber
  already numbers the entries in printed order. A `presort` field of the
  `.bib` file is kept. biber's type aliases (`phdthesis`, `techreport`,
  `www`, ...) are mapped too.
- The biblatex filters are named `mypackage/<category>` and
  `mypackage/none` (were `articles`, `books`, ..., `not`: generic names
  that a document or another package may define too). The unused filter
  `other` was removed.
- The default colours of `\myincludeprogram` are named
  `mypackage-program-bg`, `mypackage-program-numbg` and
  `mypackage-program-num` (were `bg`, `linebg`, `linecol`).
- Depth of a TOC line: counted from the highest level used also when that
  level is the subsection or the subsubsection (0.6.5 counted from the
  section level then, which the documentation did not say).
- `\myincludeprogram` (automatic number width) and the measurement of
  `\myprogram` read the code file as strings: braces in the code no longer
  make TeX merge several lines into one when counting them.
- The top-level option `annexdepth` (accepted but without effect) now sets
  `toc={annexdepth}` and is reported as deprecated.
- `\currentacyear` is deprecated (one warning; use `\mycurrentacyear`).
- Internal names (all private now): `\RegisterStructureUsage`,
  `\ifGlobalMy<level>Used`, `\ifMyannexUsed`, `\ifMybibUsed`,
  `\mybeginfloat`, `\myaddtotoc`, `\mydotfill`, `\myhyperanchor`,
  `\mylabel`, `\mytcbincludeprogram`, `\mysubfigurelabel`,
  `\mypackage@IfPagenumbering(TF|T|F)` and the option macros
  `\mypackage@<option>` were replaced by the functions above; `\temp`,
  `\strpos`, `\strtype`, `\iffits` and `\themyFancyVerbLine` are no longer
  defined in the document's name space.

#### Removed
- Counters `pos`, `my<level>temp`, `mytocdepth`, `myannexdepth`,
  `mybibdepth`, `my<level>depth`, `mycurrentdepth` (15 counters).
- Packages xstring, kvoptions, kvsetkeys.

### myreport.cls

#### Changed
- Options with l3keys (same keys and values).
- One function per kind of code instead of one copy per level: headings
  (`\__myreport_heading:nnn`), sectioning commands, page breaks, TOC lines,
  lists, bibliography headings, title-page parts. `\mybibliography` loops
  over the categories of the package (6 blocks of 10 `\printbibliography`
  became one loop).
- `\myintroduction*` is unnumbered at every level, as documented (0.6.5:
  only when parts were the highest level; otherwise it showed the counter).
- Title page: an item given an empty value is not shown
  (`\mydate{}`, `\myacademicyear{}`); `\mycourse`, `\mytitle`,
  `\mysubtitle`, `\myimage`, `\mylogo`, `\mydate`, `\myacademicyear` store
  their value globally (they were local, unlike `\myadd...`).
- The anchor of the list of programs is `mylistprogram` (was
  `mylistprogramname`, unlike the other lists).
- biblatex headings `myreport/<level>` and `myreport/<level>/toc` (were
  `my<level>bib` and `my<level>bibintoc`).
- Internal commands made private: `\myclearpage`, `\mysavedtext`,
  `\myheadingname`, `\my<level>heading`, `\my<level>bibheading`, the
  title-page values `\my<item>val`.

### Repository

- 8 new tests (114 in total): `pkg-structure-aux` (levels read from the
  `.aux` file, old lines ignored, reset, rerun warning),
  `pkg-structure-scan` (first-run source reading),
  `cls-structure-aux` (one line per level and per `.aux` file, with
  `\include`), `pkg-program-typeset` (number of typesettings of a listing),
  `pkg-table-rows` (no extra row at the end of a table), `cls-bib-aliases`
  (aliased entry types, numbering in printed order), `cls-toc-depth-low`,
  `pkg-options-annexdepth`.
- Test helpers: `\SHOWVAR{<variable>}`, `\SETUSED{<levels>}`, `\SETANNEX`,
  `\IFPAGENUMBERING`; `\SHOWFLAGS` uses the programmer interface. The tests
  that printed internal names print the new ones; the `\currentacyear`
  test of `pkg-utils` printed the command's name instead of its value, it
  now checks the value for every month.
- Demos use the new names.

### Known issues (unchanged, planned)

- 0.7.5: `\myfigure` builds its label from the file name: the same image
  used twice gives a duplicate label.
- 0.7.5: `\myinclude` with both `height=` and `width=` distorts the image.
- 0.7.5: `\myintroduction` without `number=` shows the current counter
  value (0 at the start of the document).
- 0.7.5: references to equations point to amsmath's anchor (`AMS.n`) and
  the number is stored in braces (`{1.1}`); harmless in the output.
- 0.7.5: `mypseudocode` needs the user to load `clrscode3e` (no error
  message if it is missing); `clrscode3e` cannot be combined with
  `algpseudocode`.
- 0.7.5: `cleveref`'s `\cref` does not know the type of the package's
  labels ("reference format for label type `' undefined").
- 0.7.5: after an annex, a heading of the main matter restarts the arabic
  page numbering at 1.
- 0.7.5: title-page style 1 does not show the assistants; `\mycourse`
  without star uses the course ID as a `\cite` key.
- 0.7.5: unnumbered headings (`\mychapter*`, ...) reuse the anchor of the
  previous numbered heading ("destination with the same identifier").
- 0.8.0: categories without entries make biblatex warn "Empty
  bibliography".
- 0.8.0: the class headings do not set marks (`\leftmark` empty with
  fancyhdr).
- Question: the bibliography restarts the page numbering in lower-case
  roman numerals (i, ii, ...), while the front matter uses upper-case
  ones. Intended?

## [0.6.5] - 2026-10-12

Test-suite release (first published 2026-10-10; the fix below, found by the
engine tests on MiKTeX, was added on 2026-10-11 before any public release). No user-facing command was added or renamed; the
existing `report.tex` produces a pixel-identical PDF, without the 28
LaTeX errors that every build used to log. Run against version 0.6, 53 of
the 106 new tests fail (one of them never ends).

### Added (repository)

- **l3build test suite**: 106 regression tests in five configurations
  (`build.lua` + `config-*.lua`), covering every public command, every
  option value, every supported language and font family:
  - `testfiles/` (48 tests, 1 run): options, word lists, fonts, counters,
    page-numbering tests, `\myinclude`, `\myincludeprogram`, utilities;
  - `testfiles-multirun/` (33 tests, 3 runs): sectioning at every
    hierarchy level, front matter, annexes, TOC depth, lists of
    figures/tables/programs/equations, floats, references, title pages,
    page layout of headings, TOC and floats;
  - `testfiles-bib/` (6 tests, 3 runs + biber): bibliography;
  - `testfiles-compat/` (16 tests): compatibility with other packages;
  - `testfiles-engines/` (3 tests): LuaLaTeX and XeLaTeX.
- `l3build-normalise.lua`: test logs independent of the TeX distribution,
  the OS and external programs. With MiKTeX, `--max-print-line=9999` is
  passed to pdfTeX/XeTeX (MiKTeX ignores the `max_print_line` variable set
  by l3build, so its logs were wrapped at 79 characters and almost every
  test failed); Windows paths are normalised; `runsystem(...)` lines,
  minted cache files, register allocations and `LaTeX Font Info` messages
  are removed (they differ between minted 2 and 3, Windows and Linux, and
  even between a first and a second run of minted).
- On Windows, differences are written by `git diff` (`.diff`) instead of
  `fc` (`.fc`) when Git is available.
- Expected results regenerated with l3build 2026-09-09 (its `\SHOWFILE`
  output changed) and the new normalisation.
- CI uses the latest TeX Live; new workflow "Save expected results"
  regenerates the `.tlg` files there and opens a pull request.
- MiKTeX's LuaTeX (no `--max-print-line` option): its lines, wrapped at 79
  bytes, are rejoined before comparing.
- Also removed from the logs before comparing: every information message
  (`Package x Info`, `LaTeX Info`, with their continuation lines), the
  character code in `Missing character` messages, the source text after
  `l.<n>`; version numbers on dated lines (`1.11b`) and the last decimals
  of `glue set` values are normalised. These changed with package or
  engine versions only.
- `l3build saveall` fails if a test produced an empty `.tlg` (a test that
  stops before `\START`, e.g. because a package is missing). The empty
  `compat-glossaries.tlg` of 0.6.5 is fixed.
- MiKTeX's LuaTeX: lines are rejoined when the next character would bring
  them to 79 bytes (the rule was off by one byte for Cyrillic text).
- `(a.fd) (b.fd) [1`, `) [9` and `] [9` are split into one marker per line
  before comparing: TeX breaks such lines differently depending on the
  length of file paths, and l3build's removal of `.fd` files swallowed a
  page marker that followed `)` on the same line.
- `pkg-subfigure`: the narrow sub-caption is a word that fits (`caption`
  calls `\sloppy`, so box warnings in captions cannot be silenced with
  `\hfuzz`); `pkg-program`: each group of listings starts on a new page, so
  page numbers do not depend on the minted version.
- `eng-lang-russian` loads a font with Cyrillic letters (CMU Serif) and
  `eng-fontspec` runs with LuaLaTeX again; `pkg-subfigure` ignores box
  warnings that depend on hyphenation patterns.
- `support/`: small images, code files, `sources.bib` and
  `mytest-helpers.tex` (helper macros used by the tests).
- `demo/`: 24 demo documents (`l3build doc`), one per command or command
  family, each showing the syntax, the code and its result.
- `perf/`: benchmark of compile time and number of runs (`perf.py`).
- GitHub Actions: `tests.yml` (all configurations on every push / pull
  request) and `release.yml` (demo PDFs and files attached to a release
  when a `v*` tag is pushed).
- `CHANGELOG.md`, `README.md`, `.gitignore`,
  `.gitattributes`.

### mypackage.sty

#### Added
- Dutch word list (`lang=dutch` was listed as supported but had none).
- The word lists are also registered for babel's other names of each
  language: `american`, `USenglish`, `UKenglish`, `canadian`,
  `australian`, `newzealand`; `german`, `austrian`, `naustrian`,
  `swissgerman`, `nswissgerman`; `acadian`; `portuges`, `brazilian`,
  `brazil`.
- Page-numbering style `myalph` (a, ..., z, aa, ab, ...) that never
  overflows; used by the class for annexes.

#### Changed
- The words that babel translates (`\myfigurename`, `\mytablename`,
  `\mypartname`, `\mycontentsname`, `\mylistfigurename`,
  `\mylisttablename`, `\mybibname`, `\myabstractname`, `\mychaptername`)
  are now *defined as* babel's word (`\def\myfigurename{\figurename}`)
  instead of being copied once. They follow `\selectlanguage` and
  `otherlanguage`; the package's own words are reset by every language,
  so switching language mid-document gives the right words everywhere.
- Each language's words live in one macro (`\mypackage@words@<language>`)
  registered for every babel name of that language.
- `fontenc` is loaded after the options, with `[T2A,T1]` when `lang`
  contains `russian` (only `T1` otherwise).
- `\IfIsRomanTF`, `\IfIsromanTF`, `\IfIsarabicTF`, `\IfIsAlphTF`,
  `\IfIsalphTF` (and their `T`/`F` forms) compare the name of the current
  page-numbering style, recorded by `\pagenumbering`, instead of looking
  for characters in `\thepage`. `\IfIsalphTF` is also true for `myalph`.
- expl3 `x`-type functions replaced by `e`-type ones (`\use:e`,
  `\clist_put_right:Ne`, `\tl_set:Ne`).

#### Fixed
- `\myfigurename` and `\mytablename` were always English: they were copied
  before babel had set the language (German gave "Figure" instead of
  "Abbildung", Spanish "Table" instead of "Cuadro", Russian ...).
- German words: annex "Anhang" (was "Annektieren", the verb "to annex"),
  female plural assistants "Assistentinnen", theses "Abschlussarbeiten".
- `\myincludeprogram`: with the default `numwidth=auto` the line count read
  the file from the current folder instead of the `code` folder, so every
  listing whose file was only in `code/` raised `File 'x' not found`.
- `\myincludeprogram`: options and the computed number width leaked into
  later calls (a 300-line listing after a 5-line one got a 1-digit column).
- `\IfIs...TF` gave wrong answers whenever a page number used letters
  shared by two styles: page "i", "v", "x" in roman were "not roman",
  page "c", "d", "i", ... in alph could be taken for roman numerals.
- `\myprogram`: for a long listing (not floated, may span pages) the
  list-of-programs entry pointed to the *last* page; it now points to the
  first.
- `myequation` without a label was listed in the list of equations with
  the number of the previous equation; it is now listed without a number.
- `\ProvidesPackage` information: the version and the description were
  glued together ("V0.6Custom Package ...").
- `lang=russian` with pdfLaTeX: "No Cyrillic font encoding has been
  loaded" warning (T2A is now loaded explicitly).
- `\myprogram`: a listing was put in a float when it was shorter than half
  of `\pagegoal`, which is `\maxdimen` at the top of a page, so a listing
  starting a page always became a float, even one longer than the page
  ("Float too large for page"). It is now compared with `\textheight`.
- With LuaLaTeX and XeLaTeX the package loaded the 8-bit font encodings
  (`T1`, and `T2A` for Russian) meant for pdfLaTeX. Text was then set in
  pdfLaTeX's Type 1 fonts instead of OpenType fonts: characters outside
  those fonts disappeared (all Cyrillic letters, `œ`, ...). `fontenc` is
  now loaded with pdfLaTeX only.

### myreport.cls

#### Changed
- `text={fontfamily=...}` sets `\familydefault`; the default `cmr` leaves
  LaTeX's default untouched.

#### Fixed
- Every part- and chapter-level line of the table of contents and of the
  lists raised `LaTeX Error: Something's wrong--perhaps a missing \item`
  (28 errors in `report.tex`): `\addvspace` was called after `\noindent`.
  That call never had any effect, so it was removed and the output is
  unchanged.
- `text={fontfamily=...}` only changed the font at `\begin{document}`:
  with the sans-serif and monospaced families (`cmss`, `lmss`, `qag`,
  `qhv`, `phv`, `cmtt`, `lmtt`, `qcr`, `pcr`) and `lmdh`, every
  `\normalfont` (captions, footnotes, tables, title page ...) fell back to
  the serif font. It also overrode a font chosen with `fontspec`'s
  `\setmainfont` (the text was set in cmr).
- `\mymaketitle[2]` could not be used twice (`Control sequence
  \l_auth_seq already defined`); it now uses its own variables instead of
  `\l_tmpc_seq` / `\l_tmpd_seq`.
- `\myaddprofessor`, `\myaddassistant`, `\myaddauthor`: the first value
  was stored locally and the next ones globally, so names were lost or
  duplicated when the commands were used inside a group.
- An annex longer than 26 pages crashed (`Counter too large`, followed by
  an endless error loop that produced log files of several gigabytes).
  Annex pages are now numbered with `myalph`.
- `\mybibliography[<label>]`: the label pointed to the anchor of the
  previous heading; the bibliography now has its own anchor.
- `\ProvidesClass` information: version and description glued together.

### Known issues (found by the test suite, planned)

- 0.7.0: `\RegisterStructureUsage` writes one line to the `.aux` file per
  heading (hundreds of duplicates) and the flags are never reset; the
  numbering is only right from the second run.
- 0.7.0: `\myprogram` typesets every listing three times (Pygments runs
  three times).
- 0.7.5: `\myfigure` builds its label from the file name: the same image
  used twice gives a duplicate label.
- 0.7.5: `\myinclude` with both `height=` and `width=` distorts the image.
- 0.7.5: `\myintroduction` without `number=` shows the current counter
  value (0 at the start of the document).
- 0.7.5: references to equations point to amsmath's anchor (`AMS.n`) and
  the number is stored in braces (`{1.1}`); harmless in the output.
- 0.7.5: `mypseudocode` needs the user to load `clrscode3e` (no error
  message if it is missing); `clrscode3e` cannot be combined with
  `algpseudocode`.
- 0.7.5: `cleveref`'s `\cref` does not know the type of the package's
  labels ("reference format for label type `' undefined").
- 0.7.5: after an annex, a heading of the main matter restarts the arabic
  page numbering at 1.
- 0.7.5: title-page style 1 does not show the assistants; `\mycourse`
  without star uses the course ID as a `\cite` key.
- 0.8.0: categories without entries make biblatex warn "Empty
  bibliography".
- 0.8.0: the class headings do not set marks (`\leftmark` empty with
  fancyhdr).
- Question: the bibliography restarts the page numbering in lower-case
  roman numerals (i, ii, ...), while the front matter uses upper-case
  ones. Intended?

## [0.6.0] - 2026-09-25

Initial version under version control (imported as is).
