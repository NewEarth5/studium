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

  l3build-normalise.lua -- make the test logs independent of the TeX
  distribution (TeX Live / MiKTeX), the operating system and the version of
  the external programs (Pygments/minted, Inkscape).  Loaded by build.lua.

  1. Line length (MiKTeX).
     l3build asks the engine not to wrap the log by setting the environment
     variable max_print_line=9999.  TeX Live reads it; MiKTeX ignores it and
     wraps every line at 79 characters.  l3build then cannot rejoin wrapped
     lines, so all its normalisations that work on whole lines ("on input
     line 12" -> "on input line ...", file paths, .fd files ...) fail and
     nearly every test differs.  MiKTeX's pdfTeX and XeTeX accept the value
     as a command-line option instead, so it is added when MiKTeX is found.
     MiKTeX's LuaTeX has no such option: its wrapped lines are rejoined.

  2. Windows paths.
     l3build shortens file paths ("(/usr/share/.../umsa.fd" -> "(../umsa.fd")
     and drops the lines of .fd files, but only recognises "/" separators.
     MiKTeX writes "C:\Users\...\tex/latex/amsfonts\umsa.fd".  Backslashes
     in absolute paths are turned into "/" before l3build normalises.

  3. External programs.
     With -shell-escape the log records every system command (runsystem(...)),
     which depends on the OS (mkdir -p / if not exist mkdir, mv / move), on
     the minted version (minted 2 calls pygmentize, minted 3 latexminted) and
     on the program versions.  These lines, the cache files read by minted
     ((_minted-... and (_<hash>.config.minted), the registers allocated by
     packages after \START and every *information* message of LaTeX and
     of packages ("Package x Info: ...", "LaTeX Font Info: ...") are removed:
     they change with the versions of other packages and say nothing about
     the behaviour of studium/studium-report.  Warnings and errors are kept.

  5. Errors raised before \START (while the class and the packages are
     loaded) are copied after it: l3build would not compare them otherwise.

  6. Engine-version details: the character code in "Missing character"
     messages, the source line after "l.<n>" and the last decimals of
     "glue set" (which differ between MiKTeX and TeX Live builds); also
     in the errors copied from before \START.

  7. Continuation lines of studium's messages ("(studium)   ...") are joined
     to the line before: expl3 wraps messages at a length that depends on
     the LaTeX version (TeX Live 2023 wraps, newer versions do not).

  8. Details that depend on the version of LaTeX or l3build, removed after
     l3build's own normalisation (TeX Live 2023 and the current TeX Live /
     MiKTeX differ on them):
     * "LaTeX Warning: Label(s) may have changed": whether it is written
       depends on how the .aux files of the runs compare;
     * lines with only ")" (a file closed after its opening line was
       removed);
     * "\kern 0.0" in box dumps;
     * \SHOWFILE output: older regression-test.tex writes "(file) line^^M",
       newer "(file)" then "line[nl]": the older form is converted;
     * marks in box dumps (\__mark_value:nn, legacy \mark, the penalty
       after a mark, \prg_do_nothing: for an empty mark);
     * lineno's "\write1{\def\@LN@column{1}}" and glue of a few sp;
     * package versions after a normalised date ("1.9" -> "v...");
     * "(LaTeX)" continuation lines of LaTeX's errors and the wrapped help
       text of key errors ("The key '...' ... is not" / "one of these.")
       are joined to the line before.

  4. Differences are written as .diff files with git (if available) instead
     of Windows' "fc", whose output is harder to read.  Set the environment
     variables diffexe/diffext to choose another program.

  The .tlg files must be generated with this file active (they are: it is
  loaded by build.lua), so that both sides of the comparison are treated the
  same way.
--]]

maxprintline = 9999

------------------------------------------------------------------------ 1
local function read_command(cmd)
  local p = io.popen(cmd)
  if not p then return "" end
  local out = p:read("*a") or ""
  p:close()
  return out
end

miktex = string.find(read_command("pdftex --version"), "MiKTeX", 1, true) ~= nil

if miktex then
  local opt = "--max-print-line=" .. maxprintline
  specialformats = specialformats or {}
  specialformats.latex = specialformats.latex or {}
  specialformats.latex.pdftex = { options = opt }
  specialformats.latex.xetex  = { options = opt }
end

------------------------------------------------------------------------ 4
if os.type == "windows" and not os.getenv("diffexe") then
  if os.execute("git --version >NUL 2>&1") then
    -- core.safecrlf=false: no "CRLF will be replaced by LF" warning for each
    -- log (MiKTeX writes CRLF, .gitattributes asks for LF).
    os_diffexe = "git -c core.safecrlf=false diff --no-index --no-color --text"
    os_diffext = ".diff"
  end
end

------------------------------------------------------------------------ 2, 3
-- Paths containing spaces cannot be delimited reliably in a log; the usual
-- Windows installation folders are shortened first.
local function windows_paths(line)
  line = line:gsub("%a:\\Program Files %(x86%)\\", "C:\\ProgramFilesx86\\")
  line = line:gsub("%a:\\Program Files\\", "C:\\ProgramFiles\\")
  -- An absolute path: drive letter, colon, backslash, then anything up to
  -- a space or a delimiter used by TeX in the log.
  return (line:gsub("%a:\\[^%s%(%)<>{}\"']*",
                    function(path) return (path:gsub("\\", "/")) end))
end

-- MiKTeX's LuaTeX has no --max-print-line option: it wraps its log at 79
-- bytes, or earlier when the next character is a multi-byte UTF-8
-- character that would bring the line to 79 bytes or more (LuaTeX does not
-- split characters).  Such lines are rejoined.
local luatex_wrap = 79
local function utf8_length(byte)
  if not byte or byte < 0xC0 then return 1 end
  if byte < 0xE0 then return 2 elseif byte < 0xF0 then return 3 end
  return 4
end
local function is_wrapped(line, nextline)
  -- A line of exactly 79 bytes followed by an empty line really ended
  -- there (TeX wrapped, then ended the line): keep both, so that preparing
  -- the log a second time gives the same result.
  if nextline == "" then return false end
  if #line == luatex_wrap then return true end
  if #line < luatex_wrap - 4 or not nextline then return false end
  local first = nextline:byte(1)
  return first ~= nil and first >= 0xC0
    and #line + utf8_length(first) >= luatex_wrap
end
local function unwrap(lines)
  local out, buffer = {}, nil
  for i, line in ipairs(lines) do
    buffer = (buffer or "") .. line
    if not is_wrapped(line, lines[i + 1]) then
      out[#out + 1] = buffer
      buffer = nil
    end
  end
  if buffer then out[#out + 1] = buffer end
  return out
end

-- Messages that only inform ("Package x Info: ...", "LaTeX Font Info: ..."
-- and their continuation lines "(x)   ...") change with every version of
-- the packages that write them; warnings and errors are kept.
local function info_name(line)
  local name = line:match("^Package (%S+) Info:")
            or line:match("^Class (%S+) Info:")
            or line:match("^Module (%S+) Info:")
  if name then return name end
  if line:match("^LaTeX Font Info:") then return "Font" end
  if line:match("^LaTeX Info:") then return "LaTeX" end
  return nil
end

-- "glue set 525.56442fil": the last digits depend on how the engine was
-- compiled (MiKTeX and TeX Live differ in the 5th decimal).
local function round_glue(line)
  return (line:gsub("glue set (%-?) ?(%d+%.%d+)", function(sign, value)
    return "glue set " .. sign .. string.format("%.2f", tonumber(value))
  end))
end

-- Lines that contain several file/page markers are split, one marker per
-- line, recursively (so that splitting twice changes nothing):
-- * "] (./job.aux)": the end of the last page and the .aux file read at
--   \end{document} are on one line, unless a system command was logged in
--   between (minted 3), or depending on the engine (MiKTeX); also with the
--   .aux files of \include'd files after it: "] (job.aux (job-inc.aux))";
-- * ") [9": the end of a file followed by something else.  l3build drops a
--   font-definition file (.fd) up to the line that closes it, so whatever
--   follows ")" on that line would be lost too (the page [9] vanished when
--   TeX Live loaded the .fd there and MiKTeX did not);
-- * "] [9": the end of one page and the start of the next.
function split_markers(line)
  local a, b = line:match("^(.*%]) (%(%.?/?[^%s%(%)]+%.aux[%s%)].*)$")
  if not a then a, b = line:match("^(%)+)%s+(%S.*)$") end
  if not a then a, b = line:match("^(%])%s+(%[.*)$") end
  if not a then return {line} end
  local pieces = split_markers(a)
  for _, piece in ipairs(split_markers(b)) do pieces[#pieces + 1] = piece end
  return pieces
end

-- Raw log -> raw log, before l3build's own normalisation.
-- 7. Message continuation lines.  expl3 wraps the text of studium's
-- errors and warnings at its own line length (\l_iow_line_count_int), which
-- depends on the LaTeX/l3build version: TeX Live 2023 wraps them at 78
-- characters with "(studium)   " continuation lines, newer versions (MiKTeX)
-- write one line.  Every "(studium)" or "(studium-report)" continuation line
-- is joined to the line before it, so both give the same log.
function join_continuations(lines)
  local out = {}
  for _, line in ipairs(lines) do
    local rest = line:match("^%(studium[%w%-]*%)%s+(.*)$")
    if rest and #out > 0 then
      out[#out] = out[#out] .. " " .. rest
    else
      out[#out + 1] = line
    end
  end
  return out
end

function mytests_prepare_log(content, engine)
  local lines = {}
  for line in (content .. "\n"):gmatch("([^\n]*)\n") do
    lines[#lines + 1] = line:gsub("\r$", "")
  end
  if miktex and engine and engine:match("^lua") then
    lines = unwrap(lines)
  end
  lines = join_continuations(lines)
  local out = {}
  local started = false       -- after START-TEST-LOG
  local in_runsystem = false  -- inside a (possibly wrapped) runsystem line
  local runsystem_text, runsystem_lines = "", 0
  local pending_close = 0     -- ")" still to drop for removed "(file" opens
  local info = nil            -- name of the info message being dropped
  local preamble_errors = {}  -- "! ..." lines logged before START-TEST-LOG
  local error_context = 0     -- lines of the current error still to copy
  for _, line in ipairs(lines) do
    line = windows_paths(line)
    local keep = true
    if info and not line:match("^%(" .. info:gsub("%p", "%%%0") .. "%)") then
      info = nil
    end
    -- An error and its context, up to the "l.<n>" line (at most 8 lines):
    -- "! Missing number" alone does not say which macro was wrong, the
    -- "<to be read again> \l@ngerman-x-latest" line below it does.
    if not started then
      if line:match("^! ") then
        error_context = 8
      end
      if error_context > 0 then
        preamble_errors[#preamble_errors + 1] = (line:gsub("^l%.%d+ .*", "l. ..."))
        error_context = line:match("^l%.%d+") and 0 or error_context - 1
      end
    end
    -- l3build may prepare the same log twice: drop the copies made the
    -- first time, they are made again below.
    local old_copy = started and line:match("^PREAMBLE ERROR")
    if line == "START-TEST-LOG" then
      -- l3build compares only what follows this line.  Errors raised while
      -- the class and packages were loaded would go unnoticed: report them
      -- here.
      started = true
      out[#out + 1] = line
      for _, err in ipairs(preamble_errors) do
        out[#out + 1] = "PREAMBLE ERROR | " .. err
      end
      keep = false
    end
    if started then
      if in_runsystem or line:match("^runsystem%(") then
        -- runsystem(<command>)...executed. / ...disabled. / ...failed.,
        -- possibly wrapped (MiKTeX's LuaTeX, also inside "executed": a
        -- line ending with ")...exe" does not end the command).  At most
        -- 20 lines.
        runsystem_text = in_runsystem and (runsystem_text .. line) or line
        runsystem_lines = in_runsystem and (runsystem_lines + 1) or 1
        in_runsystem = runsystem_lines < 20
          and not (runsystem_text:match("%)%.%.%.executed%.$")
                   or runsystem_text:match("%)%.%.%.disabled%.$")
                   or runsystem_text:match("%)%.%.%.failed%.$"))
        keep = false
      elseif line:match("^\\[^%s=]+=\\%a+%d*$") then
        -- register allocation, e.g. "\pydata@fh@0=\write4"
        keep = false
      elseif info or info_name(line) then
        info = info or info_name(line)
        keep = false
      else
        -- "Missing character: There is no x (U+0153) in font ...": the code
        -- is written as (U+0153), ("153) or not at all, depending on the
        -- engine version.
        if line:match("^Missing character:") then
          line = line:gsub(" %(U%+%x+%)", ""):gsub(' %("%x+%)', "")
        end
        -- "l.12 <source line>": how much of the source line is shown
        -- depends on the engine's error_line setting.
        line = line:gsub("^l%.%d+ .*", "l. ...")
        line = round_glue(line)
        -- minted cache files: "(_minted-x/style.pygstyle)" (closed on the
        -- same line) or "(_minted-x/<hash>.pygtex" (closed later)
        local n1, n2, opened
        line, n1 = line:gsub("%s?%(%.?/?_minted[^%s%(%)]*%)", "")
        line, n2 = line:gsub("%s?%(%.?/?_%x+%.config%.minted%)", "")
        line, opened = line:gsub("%s?%(%.?/?_minted[^%s%(%)]*$", "")
        if n1 + n2 + opened > 0 then line = line:gsub("%s+$", "") end
        pending_close = pending_close + opened
        if pending_close > 0 and opened == 0 then
          local closed
          line, closed = line:gsub("^%)", "", 1)
          pending_close = pending_close - closed
        end
        if opened > 0 and line:match("^%s*$") then keep = false end
      end
    end
    if old_copy then keep = false end
    if keep then
      if started then
        for _, piece in ipairs(split_markers(line)) do
          out[#out + 1] = piece
        end
      else
        out[#out + 1] = line
      end
    end
  end
  return table.concat(out, "\n")
end

-- Version numbers on lines that carry a date ("File: x.sty 2024/01/01
-- 1.11b ...") are replaced by "v..." (l3build only knows "v1.2" forms).
versionpatterns = {"%f[%w]%d+%.%d+[%w%.]*"}

-- 8. After l3build's normalisation: lines that depend on the LaTeX or
-- l3build version.  Also applied to the .tlg files when they were saved
-- before this step existed (it changes nothing when applied twice).
function mytests_finish_lines(lines)
  local out = {}
  for _, line in ipairs(lines) do
    local keep = true
    if line == "LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right."
      or line == ")"
      or line:match("^%.+\\kern %-?0%.0$") then
      keep = false
    end
    -- Marks in box dumps: LaTeX 2025 and later write the value of a mark
    -- class as \__mark_value:nn {<n>}{<text>}, no legacy \mark and a
    -- penalty between two marks; older versions \prg_do_nothing: for an
    -- empty value.
    if keep then
      line = line:gsub("^(%.+\\marks%d+){\\__mark_value:nn {%d+}{(.*)}}$", "%1{%2}")
      line = line:gsub("^(%.+\\marks%d+){\\prg_do_nothing: ?}$", "%1{}")
      if line:match("^%.+\\mark{") then keep = false end
      if line:match("^%.+\\penalty 10000$") and #out > 0
         and out[#out]:match("^%.+\\marks%d+{") then
        keep = false
      end
    end
    -- lineno (recent versions) writes its column at the top of every page;
    -- recent LaTeX leaves a glue of a few sp at the end of some paragraphs.
    if keep and (line:match("^%.+\\write%-?%d*{\\def\\@LN@column{%d+}}$")
                 or line:match("^%.+\\glue %-?0%.0000%d$")) then
      keep = false
    end
    -- Versions after a normalised date: older l3build (TeX Live 2023) keeps
    -- them ("File: x.sty ....-..-.. 1.9"), newer writes "v...".
    if keep then
      line = line:gsub("^(File: %S+ %.%.%.%.%-%.%.%-%.%. )v?%d+%.%d+[%w%.]*", "%1v...")
    end
    if keep and line:match("%^%^M$") then
      local file, rest = line:match("^(%([^%s%(%)]+%)) (.*)$")
      if file then
        out[#out + 1] = file
        line = rest
      end
      line = line:gsub("%^%^M$", "[nl]")
    end
    if keep and #out > 0 then
      local rest = line:match("^%(LaTeX%)%s+(.*)$")
      local prev = out[#out]
      if not rest and prev:match("^The key '") and not prev:match("%.$")
         and line ~= "" then
        rest = line
      end
      if rest then
        out[#out] = prev .. " " .. rest
        keep = false
      end
    end
    if keep then out[#out + 1] = line end
  end
  return out
end

-- Wrap l3build's rewrite_log so that the raw log is prepared first (only
-- once, even if this file is read again for another configuration).
l3build_rewrite_log = l3build_rewrite_log or rewrite_log
function rewrite_log(source, result, engine, errlevels)
  local file = io.open(source, "rb")
  if file then
    local content = file:read("a")
    file:close()
    file = assert(io.open(source, "wb"))
    file:write(mytests_prepare_log(content, engine))
    file:close()
  end
  local errorlevel = l3build_rewrite_log(source, result, engine, errlevels)
  -- After l3build's normalisation: "(../a.fd) (../b.fd) [1".  TeX starts a
  -- file name on a new line when the full path does not fit on the current
  -- one, so with long (Windows) paths the same log has three lines.  File
  -- and page markers that follow a closed file are always split.
  file = io.open(result, "rb")
  if file then
    local content = file:read("a")
    file:close()
    local eol = content:find("\r\n", 1, true) and "\r\n" or "\n"
    local out = {}
    for line in content:gmatch("([^\n]*)\n") do
      line = line:gsub("\r$", "")
      if line:match("^%(") then
        line = line:gsub("%) ([%(%[])", ")" .. eol .. "%1")
      end
      out[#out + 1] = line
    end
    out = mytests_finish_lines(out)
    file = assert(io.open(result, "wb"))
    file:write(table.concat(out, eol) .. eol)
    file:close()
  end
  return errorlevel
end
