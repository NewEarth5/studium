# Include dependent packages
#include:geometry
#include:tcolorbox
#include:svg
#include:graphicx
#include:xcolor
#include:hyperref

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
