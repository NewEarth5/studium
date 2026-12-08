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

-- config-compat.lua -- compatibility with other packages.
--
-- Each test loads studium/studium-report together with one family of widely
-- used packages (in the order a user would) and exercises the commands
-- that interact with it.  The tests mostly guard against errors, so the
-- .tlg files are short.
testfiledir = "testfiles-compat"
checkruns   = 2
