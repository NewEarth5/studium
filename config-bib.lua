-- Copyright (C) 2026 Alexandre Lindsey
--
-- This work may be distributed and/or modified under the conditions of the
-- LaTeX Project Public License, either version 1.3c of this license or (at
-- your option) any later version.  The latest version of this license is in
--   https://www.latex-project.org/lppl.txt
-- and version 1.3c or later is part of all distributions of LaTeX version
-- 2008 or later.
--
-- This work has the LPPL maintenance status `maintained'.
-- The Current Maintainer of this work is Alexandre Lindsey.
--
-- This work consists of the files studium.sty, studium-*.sty, studium-report.cls,
-- studium.cwl, studium-report.cwl, studium-doc.tex and documentation.txt, and the derived files
-- (none).  The repository (demos, tests and build files) is under the same
-- license.

-- config-bib.lua -- bibliography tests (biblatex + biber).
--
-- l3build calls runtest_tasks() after every LaTeX run of a test; whatever
-- command it returns is executed in the test directory.  Running biber
-- after the first run mirrors a normal "pdflatex, biber, pdflatex,
-- pdflatex" build.
testfiledir = "testfiles-bib"
checkruns   = 3

function runtest_tasks(name, run)
  if run == 1 then
    return "biber --quiet " .. name
  end
  return ""
end
