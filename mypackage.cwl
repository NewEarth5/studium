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
# This work consists of the files mypackage.sty, myreport.cls,
# mypackage.cwl, myreport.cwl and documentation.txt, and the derived files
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

# Internal commands
\mypartbox[alignment]{number}#i
\mychapterbox[alignment]{number}#i
\mysectionbox[alignment]{number}#i
\mysubsectionbox[alignment]{number}#i
\mysubsubsectionbox[alignment]{number}#i

# Commands
\mycurrentacyear#Sn
\currentacyear#S
\mycleantext{text}#Sn
\mycleanline{text}#Sn
\mycleanfirstline{text}#Sn
\mylenmax{length}{length}#Sn
\mylenmin{length}{length}#Sn
\myhighestsec#Sn
\themyequation#Sn
\themyfigure#Sn
\themytable#Sn
\themyprogram#Sn
\themypart#Sn
\themychapter#Sn
\themysection#Sn
\themysubsection#Sn
\themysubsubsection#Sn
\mypackagesetup{options}#Sn
\myinclude[options]{path}#Sn
\myfigure[options]{path}[short caption]{caption}[placement]#Sn
\myfigure*[options]{path}{caption}[placement]#Sn
\mysubfigure[options]{path}[caption]{width}[alignment]#Sn
\myincludeprogram[options]{path}{language}#Sn
\myprogram[options]{path}{language}[short caption]{caption}[placement]#Sn
\myprogram*[options]{path}{language}{caption}[placement]#Sn
\myref[options]{label}#Sr
\myseeref[options]{label}#Sr

# Environments
\begin{myequation}[options]#\math
\end{myequation}
\begin{myequation*}[options]#\math
\end{myequation*}
\begin{mytable}[options]{column types}[short caption]{caption}[placement]#Sn
\end{mytable}
\begin{mytable*}[options]{column types}{caption}[placement]#Sn
\end{mytable*}
\begin{mysubfig}[options]{caption}[placement]#Sn
\end{mysubfig}
\begin{mysubfig*}[options]{caption}[placement]#Sn
\end{mysubfig*}
\begin{mysubtab}[options]{caption}[placement]#Sn
\end{mysubtab}
\begin{mysubtab*}[options]{caption}[placement]#Sn
\end{mysubtab*}
\begin{mysubtable}[options]{column types}[caption]{width}[alignment]#Sn
\end{mysubtable}
\begin{mypseudocode}[options]{caption}[placement]#Sn
\end{mypseudocode}
\begin{mypseudocode*}[options]{caption}[placement]#Sn
\end{mypseudocode*}
\begin{myannex}#Sn
\end{myannex}

# Keys
#keyvals:\myinclude,\mysubfigure
width=
height=
base=
natural
#endkeyvals
#keyvals:\myfigure,\myfigure*
label=
short=
width=
height=
base=
natural
#endkeyvals
#keyvals:\mysubfigure
label=
#endkeyvals
#keyvals:\myprogram,\myprogram*
label=
short=
#endkeyvals
#keyvals:\myprogram,\myprogram*,\myincludeprogram
bgcol=#%color
framecol=#%color
numcol=#%color
numbgcol=#%color
numwidth=
width=
base=
minted={%<options%>}
#endkeyvals
#keyvals:\begin{myequation}
label=
name=
#endkeyvals
#keyvals:\begin{myequation*}
name=
#endkeyvals
#keyvals:\begin{mytable},\begin{mytable*}
label=
short=
firstrow=
contrastcol=#%color
defaultcol=#%color
oddcol=#%color
evencol=#%color
#endkeyvals
#keyvals:\begin{mysubfig},\begin{mysubfig*},\begin{mysubtab},\begin{mysubtab*},\begin{mypseudocode},\begin{mypseudocode*}
label=
short=
#endkeyvals
#keyvals:\begin{mysubtable}
label=
base=
#endkeyvals
#keyvals:\myref,\myseeref
prefix=
#endkeyvals

# Values and units
\myqty{number}{unit}
\myqty[keys%keyvals]{number}{unit}
\myvalue{name}{number or expression}{unit}
\myvalue[keys%keyvals]{name}{number or expression}{unit}
\myvalues{file}#i
\val{name}
\val[keys%keyvals]{name}
\valnum{name}
\valnum[keys%keyvals]{name}
\valunit{name}
\valunit[keys%keyvals]{name}
\valname{name}
\valsymbol{name}
\mynewunitsystem{name}{conversions}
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
#keyvals:\myqty,\val,\valnum,\valunit
system=
display=#converted,original,both
precision=
difference
uncertainty
siunitx={%<options%>}
#endkeyvals
#keyvals:\myvalue
uncertainty=
symbol=
name=
#endkeyvals
#keyvals:\usepackage/mypackage#c,\mypackagesetup
units=#SI,imperial,none
siunitx={%<options%>}
#endkeyvals
