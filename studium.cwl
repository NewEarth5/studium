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
#include:geometry
#include:tcolorbox
#include:svg
#include:graphicx
#include:xcolor
#include:hyperref
#include:siunitx
#include:zref-clever

# Internal commands
\stupartbox[alignment]{number}#i
\stuchapterbox[alignment]{number}#i
\stusectionbox[alignment]{number}#i
\stusubsectionbox[alignment]{number}#i
\stusubsubsectionbox[alignment]{number}#i

# Commands
\stucurrentacyear#Sn
\currentacyear#S
\stucleantext{text}#Sn
\stucleanline{text}#Sn
\stucleanfirstline{text}#Sn
\stulenmax{length}{length}#Sn
\stulenmin{length}{length}#Sn
\stuhighestsec#Sn
\thestuequation#Sn
\thestufigure#Sn
\thestutable#Sn
\thestuprogram#Sn
\thestupart#Sn
\thestuchapter#Sn
\thestusection#Sn
\thestusubsection#Sn
\thestusubsubsection#Sn
\stusetup{options}#Sn
\stusetup[setting]{options}#Sn
\stuinclude[options]{path}#Sn
\stufigure[options]{path}[short caption]{caption}[placement]#Sn
\stufigure*[options]{path}{caption}[placement]#Sn
\stusubfigure[options]{path}[caption]{width}[alignment]#Sn
\stuincludeprogram[options]{path}{language}#Sn
\stuprogram[options]{path}{language}[short caption]{caption}[placement]#Sn
\stuprogram*[options]{path}{language}{caption}[placement]#Sn
\sturef[options]{labellist}#Sr
\stuseeref[options]{labellist}#Sr
\Sturef[options]{labellist}#Sr

# Environments
\begin{stuequation}[options]#\math
\end{stuequation}
\begin{stuequation*}[options]#\math
\end{stuequation*}
\begin{stutable}[options]{column types}[short caption]{caption}[placement]#Sn
\end{stutable}
\begin{stutable*}[options]{column types}{caption}[placement]#Sn
\end{stutable*}
\begin{stusubfig}[options]{caption}[placement]#Sn
\end{stusubfig}
\begin{stusubfig*}[options]{caption}[placement]#Sn
\end{stusubfig*}
\begin{stusubtab}[options]{caption}[placement]#Sn
\end{stusubtab}
\begin{stusubtab*}[options]{caption}[placement]#Sn
\end{stusubtab*}
\begin{stusubtable}[options]{column types}[caption]{width}[alignment]#Sn
\end{stusubtable}
\begin{stupseudocode}[options]{caption}[placement]#Sn
\end{stupseudocode}
\begin{stupseudocode*}[options]{caption}[placement]#Sn
\end{stupseudocode*}
\begin{stuannex}#Sn
\end{stuannex}

# Keys
#keyvals:\stuinclude,\stusubfigure
width=
height=
base=
natural
#endkeyvals
#keyvals:\stufigure,\stufigure*
label=
short=
width=
height=
base=
natural
#endkeyvals
#keyvals:\stusubfigure
label=
#endkeyvals
#keyvals:\stuprogram,\stuprogram*
label=
short=
#endkeyvals
#keyvals:\stuprogram,\stuprogram*,\stuincludeprogram
bgcol=#%color
framecol=#%color
numcol=#%color
numbgcol=#%color
numwidth=
width=
base=
minted={%<options%>}
listings={%<options%>}
#endkeyvals
#keyvals:\begin{stuequation}
label=
name=
sub
#endkeyvals
#keyvals:\begin{stuequation*}
name=
#endkeyvals
#keyvals:\begin{stutable},\begin{stutable*}
label=
short=
firstrow=
contrastcol=#%color
defaultcol=#%color
oddcol=#%color
evencol=#%color
#endkeyvals
#keyvals:\begin{stusubfig},\begin{stusubfig*},\begin{stusubtab},\begin{stusubtab*},\begin{stupseudocode},\begin{stupseudocode*}
label=
short=
#endkeyvals
#keyvals:\begin{stusubtable}
label=
base=
#endkeyvals
#keyvals:\sturef,\Sturef,\stuseeref
prefix=
name=#full,abbrev
capitalise=#true,false,start
where=#true,false
doc=
#endkeyvals

# Values and units
\stuqty{number}{unit}
\stuqty[keys%keyvals]{number}{unit}
\stuvalue{name}{number or expression}{unit}
\stuvalue[keys%keyvals]{name}{number or expression}{unit}
\stuvalues{file}#i
\val{name}
\val[keys%keyvals]{name}
\stunewunitsystem{name}{conversions}
\inch
\foot
\yard
\mile
\ounce
\pound
\poundforce
\psi
\gallon
\fluidounce
\acre
\degreeFahrenheit
\horsepower
\BTU
#keyvals:\stuqty,\val
system=
display=#converted,original,both
precision=
difference
siunitx={%<options%>}
#endkeyvals
#keyvals:\stuqty
uncertainty=
#endkeyvals
#keyvals:\val
num
unit
name
symbol
pm
#endkeyvals
#keyvals:\stuvalue
uncertainty=
symbol=
name=
#endkeyvals
#keyvals:\usepackage/studium#c,\stusetup
units=#SI,imperial,none
siunitx={%<options%>}
figure={%<position=,size=,subsize=,path=,svg=%>}
table={%<position=%>}
floats={%<position=%>}
code={%<position=,size=,path=,engine=%>}
bib={%<path=,style=%>}
float={%<options%>}
#endkeyvals
#keyvals:\usepackage/studium#c
modules={%<list%>}
bibliography#true,false
#endkeyvals
