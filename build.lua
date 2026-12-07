--[[
  Copyright (C) 2026 Alexandre Lindsey

  This work may be distributed and/or modified under the conditions of the
  LaTeX Project Public License, either version 1.3c of this license or (at
  your option) any later version.  The latest version of this license is in
    https://www.latex-project.org/lppl.txt
  and version 1.3c or later is part of all distributions of LaTeX version
  2008 or later.

  This work has the LPPL maintenance status `maintained'.
  The Current Maintainer of this work is Alexandre Lindsey.

  This work consists of the files studium.sty, studium-*.sty, studium-report.cls,
  studium.cwl, studium-report.cwl, studium-doc.tex and documentation.txt, and the derived files
  (none).  The repository (demos, tests and build files) is under the same
  license.

  build.lua -- l3build configuration for studium.sty / studium-report.cls

  Main commands (run from the repository root):
    l3build check                 run every test configuration below
    l3build check -c build        only the single-run unit tests
    l3build check -c config-multirun pkg-figure     one test
    l3build save  -c <cfg> <name> (re)create the expected .tlg of a test
    l3build saveall [-c <cfg>]    (re)create the .tlg of every test
    l3build doc                   typeset the user manual (studium-doc.tex) and
                                  every demo document (demo/*.tex)
    l3build doc studium-doc       only the user manual
    l3build install               copy the .sty/.cls into your TEXMFHOME
    l3build clean                 remove the build/ directory

  This file is the *main* configuration ("build").  The other configurations
  (config-*.lua) start from these settings and override a few of them.
--]]

module = "studium"

-- Normalisation of the logs for MiKTeX, Windows and external programs
-- (see the comments in that file).
dofile("l3build-normalise.lua")

-- --------------------------------------------------------------- sources
-- There is no .dtx/.ins yet (planned for v0.8.5): the .sty and .cls are
-- the sources themselves, so "unpacking" is a plain copy.
sourcefiles  = {"studium.sty", "studium-*.sty", "studium-report.cls"}
installfiles = {"studium.sty", "studium-*.sty", "studium-report.cls"}
unpackfiles  = {}
textfiles    = {"README.md", "CHANGELOG.md", "DEVELOPMENT.md", "ROADMAP.md",
                "documentation.txt"}

-- --------------------------------------------------------------- checking
-- Every configuration listed here is run by a bare "l3build check".
checkconfigs = {
  "build",            -- testfiles/            single run: options, words, macros
  "config-multirun",  -- testfiles-multirun/   3 runs: numbering, TOC, references
  "config-bib",       -- testfiles-bib/        3 runs + biber: bibliography
  "config-compat",    -- testfiles-compat/     other packages loaded with ours
  "config-engines",   -- testfiles-engines/    LuaLaTeX and XeLaTeX
}

testfiledir    = "testfiles"
supportdir     = "support"        -- copied into the test directory
checksuppfiles = {"images", "code", "sources", "mytest-helpers.tex", "units-values.tex"}

checkengines = {"pdftex"}
stdengine    = "pdftex"
-- minted (loaded by studium) refuses to load without -shell-escape.
checkopts    = "-interaction=nonstopmode -shell-escape"
checkruns    = 1

-- A fixed date: \today, \year, \month (and therefore \currentacyear)
-- are reproducible.  1791633600 is 2026-10-10 12:00 UTC: noon, so the
-- date is the same in every time zone of the CI machines.  October is
-- after August, so the academic year is 2026-2027.
epoch           = 1791633600
forcecheckepoch = true

-- --------------------------------------------------------------- saveall
-- Custom target "l3build saveall": runs "l3build save" for every test of
-- every configuration (or only of the configurations given with -c).
-- Works the same on Windows, macOS and Linux.  Always review the result
-- (git diff testfiles*/) before committing it.
local test_folders = {
  ["build"]           = {dir = "testfiles"},
  ["config-multirun"] = {dir = "testfiles-multirun"},
  ["config-bib"]      = {dir = "testfiles-bib"},
  ["config-compat"]   = {dir = "testfiles-compat"},
  ["config-engines"]  = {dir = "testfiles-engines",
                         engines = {"luatex", "xetex"}},
}
target_list.saveall = {
  desc = "Saves the expected result (.tlg) of every test",
  func = function()
    for _, config in ipairs(options["config"] or checkconfigs) do
      local info = test_folders[config]
      if not info then
        print("Unknown configuration: " .. config)
        return 1
      end
      local names = {}
      for _, file in ipairs(filelist(info.dir, "*.lvt")) do
        names[#names + 1] = (file:gsub("%.lvt$", ""))
      end
      table.sort(names)
      local errorlevel = call({"."}, "save",
        {config = {config}, names = names, engine = info.engines})
      if errorlevel ~= 0 then return errorlevel end
      -- A test that stops before \START (e.g. a missing package) gives an
      -- empty .tlg, which would then be accepted as the expected result.
      for _, file in ipairs(filelist(info.dir, "*.tlg")) do
        local f = io.open(info.dir .. "/" .. file, "rb")
        local size = f and f:seek("end") or 0
        if f then f:close() end
        if size == 0 then
          print("Error: " .. info.dir .. "/" .. file .. " is empty: the test"
            .. " did not reach \\START (see its .log in build/).")
          errorlevel = 1
        end
      end
      if errorlevel ~= 0 then return errorlevel end
    end
    return 0
  end,
}

-- --------------------------------------------------------------- tag
-- "l3build tag <version>" writes the same date and version in every file:
-- \ProvidesPackage/\ProvidesClass "<yyyy/mm/dd> V<version>" and the
-- "[<yyyy/mm/dd>]" of \RequirePackage{studium-...}.
tagfiles = {"studium.sty", "studium-*.sty", "studium-report.cls"}
function update_tag(file, content, tagname, tagdate)
  local date = string.gsub(tagdate, "%-", "/")
  local version = string.gsub(tagname, "^[vV]", "")
  content = string.gsub(content,
    "%d%d%d%d/%d%d/%d%d V%d+%.%d+%.%d+",
    date .. " V" .. version)
  content = string.gsub(content,
    "(\\RequirePackage%s*{studium[%w%-#]*}%s*)%[%d%d%d%d/%d%d/%d%d%]",
    "%1[" .. date .. "]")
  return content
end

-- --------------------------------------------------------------- docs
-- "l3build doc" typesets the user manual studium-doc.tex (in the root, next
-- to the sources: typesetsourcefiles copies it from there) and the demo
-- documents (one per command).  Every PDF is copied back to demo/.
docfiledir         = "demo"
typesetsourcefiles = {"studium-doc.tex"}
typesetfiles       = {"studium-doc.tex", "demo-*.tex"}
docfiles           = {"mydemo.sty"}     -- copied, not typeset
typesetsuppfiles   = {"images", "code", "sources"}
typesetexe         = "pdflatex"
typesetopts        = "-interaction=nonstopmode -shell-escape"
typesetruns        = 3
-- l3build runs biber by itself when a .bcf file is produced.
biberexe           = "biber"
forcedocepoch      = false

-- --------------------------------------------------------------- packaging
-- (used by "l3build ctan"; CTAN upload is planned for v1.0)
packtdszip = false
