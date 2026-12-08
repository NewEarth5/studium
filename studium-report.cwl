# Copyright (C) 2026 Alexandre Lindsey
#
# This work may be distributed and/or modified under the conditions of the
# LaTeX Project Public License, either version 1.3c of this license or (at
# your option) any later version.  The latest version of this license is in
#   https://www.latex-project.org/lppl.txt
# and version 1.3c or later is part of all distributions of LaTeX version
# 2008 or later.
#
# This work has the LPPL maintenance status `maintained'.
# The Current Maintainer of this work is Alexandre Lindsey.
#
# This work consists of the files studium.sty, studium-*.sty, studium-report.cls,
# studium.cwl, studium-report.cwl, studium-doc.tex and documentation.txt, and the derived files
# (none).  The repository (demos, tests and build files) is under the same
# license.

# Include dependent packages
#include:studium

# Title page
\stucourse[options]{course name}#Sn
\stuaddprofessor[options]{last name}{first name}#Sn
\stuaddassistant[options]{last name}{first name}#Sn
\stuaddauthor[options]{last name}{first name}#Sn
\stuacademicyear{years text}#Sn
\stutitle[options]{title}#Sn
\stusubtitle{subtitle}#Sn
\stuimage[options]{path}#Sn
\stulogo[options]{path}#Sn
\studate{date}#Sn
\stumaketitle[options]#Sn

# Front and back matter
\stuabstract#Sn
\stuabstract*#Sn
\frontmatter#n
\mainmatter#n
\backmatter#n
\appendix#n
\stuintroduction#Sn
\stuintroduction*#Sn
\tableofcontents#Sn
\tableofcontents*#Sn
\listoffigures#Sn
\listoffigures*#Sn
\listoftables#Sn
\listoftables*#Sn
\listofprograms#Sn
\listofprograms*#Sn
\listofequations#Sn
\listofequations*#Sn
\stubibliography#Sn
\stubibliography*#Sn

# Sectioning
\part[options]{title}#Sn
\part*{title}#Sn
\chapter[options]{title}#Sn
\chapter*{title}#Sn
\section[options]{title}#Sn
\section*{title}#Sn
\subsection[options]{title}#Sn
\subsection*{title}#Sn
\subsubsection[options]{title}#Sn
\subsubsection*{title}#Sn

# Keys
#keyvals:\stucourse
id=
#endkeyvals
#keyvals:\stuaddprofessor,\stuaddassistant
gender=#f,m
#endkeyvals
#keyvals:\stuaddauthor
gender=#f,m
id=
#endkeyvals
#keyvals:\stutitle
underline=#true,false
#endkeyvals
#keyvals:\stuimage,\stulogo
width=
height=
base=
natural
#endkeyvals
#keyvals:\stumaketitle
style=#1,2
margins=#title,page
#endkeyvals
#keyvals:\chapter,\section,\subsection,\subsubsection
number=
label=
short=
toc=
#endkeyvals
#keyvals:\part
number=
label=
short=
toc=
name=
#endkeyvals
#keyvals:\documentclass/studium-report#c
modules={%<list%>}
bibliography#true,false
structure=#auto,part,chapter,section
chapter-style=#classic,bar,number,minimal
annex={%<newpage=%>}
figure={%<position=,size=,subsize=,path=,svg=%>}
table={%<position=%>}
floats={%<position=%>}
code={%<position=,size=,path=,engine=%>}
bib={%<path=,style=%>}
#endkeyvals
