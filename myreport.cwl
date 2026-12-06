# Include dependent packages
#include:mypackage

# Title page
\mycourse[options]{course name}#Sn
\myaddprofessor[options]{last name}{first name}#Sn
\myaddassistant[options]{last name}{first name}#Sn
\myaddauthor[options]{last name}{first name}#Sn
\myacademicyear{years text}#Sn
\mytitle[options]{title}#Sn
\mysubtitle{subtitle}#Sn
\myimage[options]{path}#Sn
\mylogo[options]{path}#Sn
\mydate{date}#Sn
\mymaketitle[options]#Sn

# Front and back matter
\myabstract#Sn
\myabstract*#Sn
\myintroduction#Sn
\myintroduction*#Sn
\mytableofcontents#Sn
\mytableofcontents*#Sn
\mylistoffigures#Sn
\mylistoffigures*#Sn
\mylistoftables#Sn
\mylistoftables*#Sn
\mylistofprograms#Sn
\mylistofprograms*#Sn
\mylistofequations#Sn
\mylistofequations*#Sn
\mybibliography#Sn
\mybibliography*#Sn

# Sectioning
\mypart[options]{title}#Sn
\mypart*{title}#Sn
\mychapter[options]{title}#Sn
\mychapter*{title}#Sn
\mysection[options]{title}#Sn
\mysection*{title}#Sn
\mysubsection[options]{title}#Sn
\mysubsection*{title}#Sn
\mysubsubsection[options]{title}#Sn
\mysubsubsection*{title}#Sn

# Keys
#keyvals:\mycourse
id=
#endkeyvals
#keyvals:\myaddprofessor,\myaddassistant
gender=#f,m
#endkeyvals
#keyvals:\myaddauthor
gender=#f,m
id=
#endkeyvals
#keyvals:\mytitle
underline=#true,false
#endkeyvals
#keyvals:\myimage,\mylogo
width=
height=
base=
natural
#endkeyvals
#keyvals:\mymaketitle
style=#1,2
margins=#title,page
#endkeyvals
#keyvals:\mychapter,\mysection,\mysubsection,\mysubsubsection
number=
label=
short=
#endkeyvals
#keyvals:\mypart
number=
label=
short=
name=
#endkeyvals
