% LTeX: enabled=false %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Copyright (C) 2026 Alexandre Lindsey
%
% This work may be distributed and/or modified under the conditions of the
% LaTeX Project Public License, either version 1.3c of this license or (at
% your option) any later version.  The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX version
% 2008 or later.
%
% This work has the LPPL maintenance status `maintained'.
% The Current Maintainer of this work is Alexandre Lindsey.
%
% This work consists of the files studium.sty, studium-*.sty, studium-report.cls,
% studium.cwl, studium-report.cwl, studium-doc.tex and documentation.txt, and the derived files
% (none).  The repository (demos, tests and build files) is under the same
% license.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% CLASS INFORMATION %%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\NeedsTeXFormat{%                                  % TeX format need                %
  LaTeX2e%                                         % - Name                         %
}[%                                                %                                %
  2024-06-01%                                      % - Oldest tested (TeX Live 2024)%
]                                                  %                                %
\ProvidesClass{%                                   % Class information              %
  studium-report%                                        % - Name                   %
}[%                                                %                                %
  2026/12/08 V0.8.0 %                              % - Version (the space before %  %
  Custom Report Class by Alexandre Lindsey%        %   ends the version number)     %
]                                                  %                                %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% NAMING CONVENTIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 1. Document interface (public, stable).  Commands and environments starting       %
%    with "stu" (\stufigure, \sturef, stutable, ...), the words \stu<word>name, the %
%    counters stu<level> / stu<object> with their \thestu<...>, the page-numbering  %
%    style stualph, the utilities \stucleantext, \stucleanline, \stucleanfirstline, %
%    \stulenmax, \stulenmin, \stuhighestsec and \stucurrentacyear.                  %
% 2. Programmer interface (public, for studium-report.cls and other packages).      %
%    expl3 functions and variables of the "studium" module without a double         %
%    underscore: \studium_<name>:<arguments>, \l_studium_<name>_<type>.             %
% 3. Private code (may change at any version).  \__studium_<name>:<args>,           %
%    \l__studium_..., \g__studium_..., \c__studium_..., the keys under              %
%    studium/..., and the few LaTeX2e-level internals \studium@<name>.              %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% CLASS OPTIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% text={                                           % defaults:                      %
%   fontsize=<size>,                               % - 10pt                         %
%   fontfamily=<family>,                           % - cmr                          %
%   lang=<babel language(s)>                       % - british                      %
% }                                                %                                %
% paths={                                          % defaults:                      %
%   images=<dir/>,                                 % - code/                        %
%   code=<dir/>,                                   % - images/                      %
%   sources=<folders, files>                       % - sources/ (every .bib in it)  %
% }                                                %                                %
% position=<placement>                             % placement for every float type %
% position={                                       % per float type; defaults:      %
%   figure=<placement>,                            % - htbp                         %
%   table=<placement>,                             % - htbp                         %
%   program=<placement>,                           % - htbp                         %
%   pseudocode=<placement>                         % - htbp                         %
% }                                                %                                %
% toc={                                            % defaults:                      %
%   depth=<n>,                                     % - 2                            %
%   annexdepth=<n>,                                % - 0                            %
%   bibdepth=<n>                                   % - 1                            %
% }                                                %                                %
% size=<base> or size={...}                        % sizes, see studium.sty         %
% units=<SI|imperial|<system>|none>                % unit system (default: none)    %
% <package>={<options>}                            % options of a package loaded by %
%                                                  % studium, see studium.sty       %
%                                                  % or by the class (amsmath (for  %
%                                                  % studium), amsfonts, amssymb,   %
%                                                  % the font packages)             %
% layout={                                         % defaults:                      %
%   paper=<a4|a5|b5|letter|legal|executive>,       % - a4                           %
%   margins=<length> or margins={top=, bottom=,    % - 2.5cm (geometry key wins)    %
%     left=, right=, inner=, outer=, binding=},    %                                %
%   sides=<one|two>,                               % - one (two with mode=print)    %
%   spacing=<single|onehalf|double|<factor>|       % - single                       %
%     <length>>,                                   %                                %
%   mode=<print|screen>                            % - none (black links)           %
% }                                                %                                %
% pagenumbering={                                  % defaults:                      %
%   front=<roman|Roman|arabic|alph|Alph>,          % - roman (title page = i)       %
%   main=<arabic|roman|Roman|alph|Alph>,           % - arabic                       %
%   annex=<per-annex|continue|alph>,               % - per-annex (A-1, A-2, ...)    %
%   bib=<continue|roman|Roman|arabic|alph|Alph>    % - continue (main numbering)    %
% }                                                %                                %
% sectioning=<break|nobreak>                       % page break for every level     %
% sectioning={                                     % per level; defaults:           %
%   part=<break|nobreak>,                          % - break                        %
%   chapter=<break|nobreak>,                       % - break                        %
%   section=<break|nobreak>,                       % - nobreak                      %
%   subsection=<break|nobreak>,                    % - nobreak                      %
%   subsubsection=<break|nobreak>,                 % - nobreak                      %
%   annex=<break|nobreak>,                         % - as the main matter; or per   %
%   annex={                                        %   level:                       %
%     part=<break|nobreak>, ...,                   %   part, chapter, section,      %
%     subsubsection=<break|nobreak>                %   subsection, subsubsection    %
%   },                                             %                                %
%   bib=<break|nobreak>                            % - break                        %
% }                                                %                                %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ExplSyntaxOn
\tl_new:N \l__studium_report_text_fontsize_tl
\tl_new:N \l__studium_report_text_fontfamily_tl
\tl_new:N \l__studium_report_text_lang_tl
\tl_new:N \l__studium_report_paths_tl
\tl_new:N \l__studium_report_position_tl
\tl_new:N \l__studium_report_toc_tl
\tl_new:N \l__studium_report_size_tl
\tl_new:N \l__studium_report_units_tl
% modules={...}: the modules of studium to load (default all); the class
% always adds those it needs itself (\c__studium_report_modules_clist).
\tl_new:N \l__studium_report_modules_tl
\clist_const:Nn \c__studium_report_modules_clist { figure , bib }
\clist_const:Nn \c__studium_report_sectioning_clist {
  part,
  chapter,
  section,
  subsection,
  subsubsection,
  bib
}
\clist_map_inline:Nn \c__studium_report_sectioning_clist {
  \tl_new:c { l__studium_report_sectioning_ #1 _tl }
}
% In an annex: one value per level, empty = the value of the main matter.
\clist_const:Nn \c__studium_report_sectioning_annex_clist {
  part, chapter, section, subsection, subsubsection
}
\clist_map_inline:Nn \c__studium_report_sectioning_annex_clist {
  \tl_new:c { l__studium_report_sectioning_annex_ #1 _tl }
  \keys_define:nn { studium-report / sectioning / annex } {
    #1 .choices:nn = { break , nobreak } {
      \tl_set_eq:cN { l__studium_report_sectioning_annex_ #1 _tl } \l_keys_choice_tl
    } ,
  }
}
% chapter-style=classic|bar|number|minimal (0.8.2): the look of the chapter
% headings.  annex={newpage=true|false} (0.8.2): every annex (the highest level
% in an annex) starts a new page.
\tl_new:N \l__studium_report_chapter_style_tl
\bool_new:N \l__studium_report_annex_newpage_bool
\keys_define:nn { studium-report / annex } {
  newpage.bool_set:N = \l__studium_report_annex_newpage_bool ,
  newpage.initial:n = true ,
}
% structure=auto|part|chapter|section (0.8.2): the highest level, which the
% numbering starts from; auto: found in the .aux file or in the source.
\tl_new:N \l__studium_report_structure_tl
\keys_define:nn { studium-report } {
  text.code:n = { \keys_set:no { studium-report / text } {#1} },
  paths.tl_set:N = \l__studium_report_paths_tl,
  position.tl_set:N = \l__studium_report_position_tl,
  toc.tl_set:N = \l__studium_report_toc_tl ,
  size.tl_set:N = \l__studium_report_size_tl ,
  units.tl_set:N = \l__studium_report_units_tl ,
  sectioning.code:n = { \__studium_report_sectioning_set:o {#1} },
  chapter-style.choices:nn = { classic , bar , number , minimal }
    { \tl_set_eq:NN \l__studium_report_chapter_style_tl \l_keys_choice_tl } ,
  chapter-style.initial:n = classic ,
  annex.code:n = { \keys_set:nn { studium-report / annex } {#1} } ,
  structure.choices:nn = { auto , part , chapter , section }
    { \tl_set_eq:NN \l__studium_report_structure_tl \l_keys_choice_tl } ,
  structure.initial:n = auto ,
  modules.tl_set:N = \l__studium_report_modules_tl ,
  modules.initial:n = all ,
}
% The module settings <module>={...} of studium are passed on to it.
\clist_map_inline:nn { figure , table , floats , code , bib , ref , bibliography } {
  \keys_define:nn { studium-report } {
    #1 .code:n = {
      \tl_put_right:Nn \l__studium_report_packages_tl { #1 = {##1} , }
    } ,
  }
}
\keys_define:nn { studium-report / text } {
  fontsize.choices:nn = { 10pt , 11pt , 12pt } {
    \tl_set_eq:NN \l__studium_report_text_fontsize_tl \l_keys_choice_tl
  },
  fontsize.initial:n = 10pt,
  fontfamily.tl_set:N = \l__studium_report_text_fontfamily_tl,
  fontfamily.initial:n = cmr,
  lang.tl_set:N = \l__studium_report_text_lang_tl,
  lang.initial:n = british,
}
\keys_define:nn { studium-report / sectioning } {
  part.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__studium_report_sectioning_part_tl \l_keys_choice_tl
  },
  part.initial:n = break,
  chapter.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__studium_report_sectioning_chapter_tl \l_keys_choice_tl
  },
  chapter.initial:n = break,
  section.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__studium_report_sectioning_section_tl \l_keys_choice_tl
  },
  section.initial:n = nobreak,
  subsection.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__studium_report_sectioning_subsection_tl \l_keys_choice_tl
  },
  subsection.initial:n = nobreak,
  subsubsection.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__studium_report_sectioning_subsubsection_tl \l_keys_choice_tl
  },
  subsubsection.initial:n = nobreak,
  annex.code:n = { \__studium_report_sectioning_annex_set:n {#1} },
  bib.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__studium_report_sectioning_bib_tl \l_keys_choice_tl
  },
  bib.initial:n = break,
}
\msg_new:nnn { studium-report } { sectioning-invalid } {
  Invalid~value~'#1'~for~sectioning:~use~break~or~nobreak~(or~
  sectioning={<level>=<break|nobreak>,~...}).~The~values~are~unchanged.
}
% annex=<break|nobreak> sets every level of the annexes; annex={<level>=
% <break|nobreak>, ...} the levels given (the others keep their value).
\cs_new_protected:Npn \__studium_report_sectioning_annex_set:n #1 {
  \tl_if_blank:nF {#1} {
    \tl_if_in:nnTF {#1} { = } {
      \keys_set:nn { studium-report / sectioning / annex } {#1}
    } {
      \str_case:nnTF {#1} { { break } { } { nobreak } { } } {
        \clist_map_inline:Nn \c__studium_report_sectioning_annex_clist {
          \tl_set:cn { l__studium_report_sectioning_annex_ ##1 _tl } {#1}
        }
      } {
        \studium_error:nnn { studium-report } { sectioning-invalid } { annex = #1 }
      }
    }
  }
}
\cs_new_protected:Npn \__studium_report_sectioning_set:n #1 {
  \tl_if_blank:nF {#1} {
    \tl_if_in:nnTF {#1} { = } {
      \keys_set:nn { studium-report / sectioning } {#1}
    } {
      \str_case:nnTF {#1} { { break } { } { nobreak } { } } {
        \clist_map_inline:Nn \c__studium_report_sectioning_clist {
          \tl_set:cn { l__studium_report_sectioning_ ##1 _tl } {#1}
        }
        \__studium_report_sectioning_annex_set:n {#1}
      } {
        \studium_error:nnn { studium-report } { sectioning-invalid } {#1}
      }
    }
  }
}
\cs_generate_variant:Nn \__studium_report_sectioning_set:n { o }
% The keys <package>={<options>} of studium are passed on to it.
\tl_new:N \l__studium_report_packages_tl
\clist_map_inline:nn {
  fontenc, adjustbox, babel, biblatex, bookmark, caption, csquotes,
  enumitem, float, geometry, graphicx, hyperref, mhchem, minted, multirow,
  siunitx, subcaption, svg, tabularx, tcolorbox, xurl, xcolor
} {
  \keys_define:nn { studium-report } {
    #1 .code:n = {
      \tl_put_right:Nn \l__studium_report_packages_tl { #1 = {##1} , }
    } ,
  }
}
% The packages loaded by the class itself: <package>={<options>} is passed to
% the package with \PassOptionsToPackage, after the options the document
% passed itself (so the key wins).
\clist_map_inline:nn {
  amsmath, amsfonts, amssymb, lmodern, tgtermes, tgpagella, tgbonum,
  tgschola, mathptmx, utopia, palatino, bookman, charter, tgadventor,
  tgheros, helvet, tgcursor, courier, newtxtext, newtxmath
} {
  \keys_define:nn { studium-report } {
    #1 .code:n = { \tl_if_blank:nF {##1} { \PassOptionsToPackage {##1} {#1} } } ,
  }
}
% layout={paper=..., margins=..., sides=..., spacing=..., mode=...}: the page.
% paper and margins go to geometry, mode to hyperref, before the keys
% geometry={...} and hyperref={...} of the document (which win).
\tl_new:N \l__studium_report_layout_paper_tl
\tl_new:N \l__studium_report_layout_sides_tl
\tl_new:N \l__studium_report_layout_spacing_tl
\tl_new:N \l__studium_report_layout_mode_tl
\tl_new:N \l__studium_report_layout_margins_tl
\msg_new:nnn { studium-report } { spacing-invalid } {
  Invalid~line~spacing~'#1'~(layout={spacing=...}):~use~single,~onehalf,~
  double,~a~factor~(1.5)~or~a~length~(14pt).~Single~spacing~is~used.
}
\keys_define:nn { studium-report } {
  layout.code:n = { \keys_set:nn { studium-report / layout } {#1} },
}
\keys_define:nn { studium-report / layout } {
  paper.choices:nn = { a4 , a5 , b5 , letter , legal , executive } {
    \tl_set_eq:NN \l__studium_report_layout_paper_tl \l_keys_choice_tl
  },
  paper.initial:n = a4,
  margins.code:n = {
    \tl_if_in:nnTF {#1} { = } {
      \keys_set:nn { studium-report / layout / margins } {#1}
    } {
      \tl_put_right:Nn \l__studium_report_layout_margins_tl { margin = {#1} , }
    }
  },
  sides.choices:nn = { one , two } {
    \tl_set_eq:NN \l__studium_report_layout_sides_tl \l_keys_choice_tl
  },
  spacing.tl_set:N = \l__studium_report_layout_spacing_tl,
  spacing.initial:n = single,
  mode.choices:nn = { print , screen } {
    \tl_set_eq:NN \l__studium_report_layout_mode_tl \l_keys_choice_tl
  },
}
\clist_map_inline:nn { top , bottom , left , right , inner , outer } {
  \keys_define:nn { studium-report / layout / margins } {
    #1 .code:n = { \tl_put_right:Nn \l__studium_report_layout_margins_tl { #1 = {##1} , } } ,
  }
}
\keys_define:nn { studium-report / layout / margins } {
  binding.code:n = {
    \tl_put_right:Nn \l__studium_report_layout_margins_tl { bindingoffset = {#1} , }
  },
}
% pagenumbering={front=..., main=..., annex=..., bib=...}: the numbering of
% each part of the document (see PAGE NUMBERING below).
\tl_new:N \l__studium_report_pagenumbering_front_tl
\tl_new:N \l__studium_report_pagenumbering_main_tl
\tl_new:N \l__studium_report_pagenumbering_annex_tl
\tl_new:N \l__studium_report_pagenumbering_bib_tl
\keys_define:nn { studium-report } {
  pagenumbering.code:n = { \keys_set:nn { studium-report / pagenumbering } {#1} },
}
\keys_define:nn { studium-report / pagenumbering } {
  front.choices:nn = { roman , Roman , arabic , alph , Alph } {
    \tl_set_eq:NN \l__studium_report_pagenumbering_front_tl \l_keys_choice_tl
  },
  front.initial:n = roman,
  main.choices:nn = { arabic , roman , Roman , alph , Alph } {
    \tl_set_eq:NN \l__studium_report_pagenumbering_main_tl \l_keys_choice_tl
  },
  main.initial:n = arabic,
  annex.choices:nn = { per-annex , continue , alph } {
    \tl_set_eq:NN \l__studium_report_pagenumbering_annex_tl \l_keys_choice_tl
  },
  annex.initial:n = per-annex,
  bib.choices:nn = { continue , roman , Roman , arabic , alph , Alph } {
    \tl_set_eq:NN \l__studium_report_pagenumbering_bib_tl \l_keys_choice_tl
  },
  bib.initial:n = continue,
}
\ProcessKeyOptions [ studium-report ]
% annex={newpage=false} with per-annex page numbers (A-1, B-1): a page would
% hold several annexes but carry one letter, so every annex keeps its new page.
\msg_new:nnn { studium-report } { annex-newpage-ignored } {
  annex={newpage=false}~is~ignored~with~pagenumbering={annex=per-annex}:~
  the~page~numbers~(A-1,~B-1,~...)~need~every~annex~on~a~new~page.~
  Use~pagenumbering={annex=continue}~or~{annex=alph}~with~newpage=false.
}
\hook_gput_code:nnn { begindocument / before } { studium-report } {
  \bool_lazy_and:nnT
    { ! \l__studium_report_annex_newpage_bool }
    { \str_if_eq_p:Vn \l__studium_report_pagenumbering_annex_tl { per-annex } }
    {
      \msg_warning:nn { studium-report } { annex-newpage-ignored }
      \bool_set_true:N \l__studium_report_annex_newpage_bool
    }
}
% mode=print: two-sided (unless sides= is given), black links; mode=screen:
% one-sided, coloured links.
% The look of the links is the class's (0.8.2: no longer set by the package):
% without mode=, black coloured links, as mode=print, one-sided.
\exp_args:NV \str_case:nnF \l__studium_report_layout_mode_tl {
  { print } {
    \tl_if_empty:NT \l__studium_report_layout_sides_tl { \tl_set:Nn \l__studium_report_layout_sides_tl { two } }
    \tl_put_left:Nn \l__studium_report_packages_tl {
      hyperref = { linktoc = none , colorlinks = true , linkcolor = black ,
        urlcolor = black , citecolor = black } ,
    }
  }
  { screen } {
    \tl_if_empty:NT \l__studium_report_layout_sides_tl { \tl_set:Nn \l__studium_report_layout_sides_tl { one } }
    \tl_put_left:Nn \l__studium_report_packages_tl {
      hyperref = { linktoc = none , colorlinks = true , linkcolor = blue!60!black ,
        urlcolor = blue!60!black , citecolor = green!40!black } ,
    }
  }
} {
  \tl_put_left:Nn \l__studium_report_packages_tl {
    hyperref = { linktoc = none , colorlinks = true , linkcolor = black ,
      urlcolor = black , citecolor = black } ,
  }
}
\tl_if_empty:NT \l__studium_report_layout_sides_tl { \tl_set:Nn \l__studium_report_layout_sides_tl { one } }
\tl_put_left:Ne \l__studium_report_packages_tl {
  geometry = {
    paper = \l__studium_report_layout_paper_tl paper ,
    margin = 2.5cm ,
    \exp_not:V \l__studium_report_layout_margins_tl
  } ,
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% LOAD CLASS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\use:e {                                           %                                %
  \exp_not:N \LoadClass [                          % Base class                     %
    \l__studium_report_layout_paper_tl paper,             % - Page size              %
    \l__studium_report_layout_sides_tl side,              % - One- or two-sided      %
    \l__studium_report_text_fontsize_tl                  % - Font size              %
  ] { report }                                     %                                %
}                                                  %                                %
% Line spacing (layout={spacing=...}): single, onehalf and double use the
% factors of the setspace package for the font size; a number is the factor
% itself; a length is the distance between two baselines of normal text.
\prop_const_from_keyval:Nn \c__studium_report_spacing_prop {
  onehalf / 10pt = 1.25 , onehalf / 11pt = 1.213 , onehalf / 12pt = 1.241 ,
  double / 10pt = 1.667 , double / 11pt = 1.618 , double / 12pt = 1.655 ,
  base / 10pt = 12pt , base / 11pt = 13.6pt , base / 12pt = 14.5pt ,
}
\tl_new:N \l__studium_report_spacing_factor_tl
\cs_new_protected:Npn \__studium_report_spacing:n #1 {
  \str_case:nnF {#1} {
    { single } { \tl_set:Nn \l__studium_report_spacing_factor_tl { 1 } }
    { onehalf } {
      \tl_set:Ne \l__studium_report_spacing_factor_tl
        { \prop_item:Ne \c__studium_report_spacing_prop { onehalf / \l__studium_report_text_fontsize_tl } }
    }
    { double } {
      \tl_set:Ne \l__studium_report_spacing_factor_tl
        { \prop_item:Ne \c__studium_report_spacing_prop { double / \l__studium_report_text_fontsize_tl } }
    }
  } {
    \regex_match:nnTF { \A \d* \.? \d+ \Z } {#1} {
      \tl_set:Nn \l__studium_report_spacing_factor_tl {#1}
    } {
      \regex_match:nnTF { \A \d* \.? \d+ \s* (pt|mm|cm|in|bp|pc|dd|cc) \Z } {#1} {
        \tl_set:Ne \l__studium_report_spacing_factor_tl {
          \fp_eval:n { round ( \dim_to_fp:n {#1} / \dim_to_fp:n
            { \prop_item:Ne \c__studium_report_spacing_prop { base / \l__studium_report_text_fontsize_tl } } , 4 ) }
        }
      } {
        \studium_error:nnn { studium-report } { spacing-invalid } {#1}
        \tl_set:Nn \l__studium_report_spacing_factor_tl { 1 }
      }
    }
  }
  \exp_args:NV \linespread \l__studium_report_spacing_factor_tl
  \selectfont
}
\cs_generate_variant:Nn \prop_item:Nn { Ne }
\exp_args:NV \__studium_report_spacing:n \l__studium_report_layout_spacing_tl
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% REQUIRED PACKAGES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% modules={!<module>} (0.8.0): a module the class needs stays loaded.
\msg_new:nnn { studium-report } { module-required } {
  The~class~needs~the~module~'#1':~'!#1'~in~modules={...}~is~ignored.
}
\clist_map_inline:Nn \c__studium_report_modules_clist {
  \exp_args:NV \clist_if_in:nnT \l__studium_report_modules_tl { !#1 } {
    \msg_warning:nnn { studium-report } { module-required } {#1}
  }
}
\use:e {                                           %                                %
  \exp_not:N \RequirePackage [                     % My custom package              %
    modules = { \exp_not:V \l__studium_report_modules_tl ,      % - Modules: the chosen    %
      \exp_not:V \c__studium_report_modules_clist } ,          %   ones and the class's   %
    lang = { \exp_not:V \l__studium_report_text_lang_tl },    % - Language option        %
    paths = { \exp_not:V \l__studium_report_paths_tl },       % - Folder paths           %
    position = { \exp_not:V \l__studium_report_position_tl }, % - Float placement        %
    toc = { \exp_not:V \l__studium_report_toc_tl },      % - TOC options            %
    size = { \exp_not:V \l__studium_report_size_tl },    % - Sizes                  %
    units = { \exp_not:V \l__studium_report_units_tl },  % - Unit system            %
    \exp_not:V \l__studium_report_packages_tl            % - Options of its packages      %
  ] { studium }                                  %                                  %
}                                                  %                                %
\ExplSyntaxOff                                     %                                %
\RequirePackage{amsfonts}                          % Extra math fonts and symbols   %
\RequirePackage{amssymb}                           % More math symbols and fonts    %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% FONTS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% text={fontfamily=<family>} loads the package of the family and makes it the       %
% default family of the document (\familydefault, used by \normalfont, so also      %
% in captions, footnotes, ...). The default cmr leaves LaTeX's default alone,       %
% so that a main font chosen with fontspec still works.                             %
% newtx is not a family but a set of packages (newtxtext, newtxmath: Times-like     %
% text and maths fonts); they set the families themselves.                          %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ExplSyntaxOn
\prop_const_from_keyval:Nn \c__studium_report_font_packages_prop {
  cmr = ,
  lmr = lmodern,
  lmdh = lmodern,
  qtm = tgtermes,
  qpl = tgpagella,
  qbk = tgbonum,
  qcs = tgschola,
  ptm = mathptmx,
  put = utopia,
  ppl = palatino,
  pbk = bookman,
  bch = charter,
  cmss = ,
  lmss = lmodern,
  qag = tgadventor,
  qhv = tgheros,
  phv = helvet,
  cmtt = ,
  lmtt = lmodern,
  qcr = tgcursor,
  pcr = courier,
  newtx = { newtxtext , newtxmath },
}
\clist_const:Nn \c__studium_report_font_nofamily_clist { cmr , newtx }
\msg_new:nnn { studium-report } { font-unknown } {
  Unknown~font~family~'#1'~(text={fontfamily=...}):~the~default~cmr~is~
  used.~Known~families:~#2.
}
\cs_generate_variant:Nn \studium_error:nnnn { nnee }
\seq_new:N \l__studium_report_font_seq
\cs_new_protected:Npn \__studium_report_font_check: {
  \prop_if_in:NVF \c__studium_report_font_packages_prop \l__studium_report_text_fontfamily_tl {
    \seq_clear:N \l__studium_report_font_seq
    \prop_map_inline:Nn \c__studium_report_font_packages_prop {
      \seq_put_right:Nn \l__studium_report_font_seq {##1}
    }
    \studium_error:nnee { studium-report } { font-unknown }
      { \tl_use:N \l__studium_report_text_fontfamily_tl }
      { \seq_use:Nn \l__studium_report_font_seq { ,~ } }
    \tl_set:Nn \l__studium_report_text_fontfamily_tl { cmr }
  }
}
\__studium_report_font_check:
\tl_new:N \l__studium_report_font_package_tl
\exp_args:NNV \prop_get:NnNT \c__studium_report_font_packages_prop \l__studium_report_text_fontfamily_tl \l__studium_report_font_package_tl {
  \tl_if_empty:NF \l__studium_report_font_package_tl {
    \exp_args:NV \RequirePackage \l__studium_report_font_package_tl
  }
}
\clist_if_in:NVF \c__studium_report_font_nofamily_clist \l__studium_report_text_fontfamily_tl {
  \cs_set:Npe \familydefault { \l__studium_report_text_fontfamily_tl }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% PAGE BREAKS AND HEADINGS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \__studium_report_clearpage:n {<level>}: what comes before a                      %
% heading. nobreak: a new paragraph (in an annex the highest level still starts     %
% a new page). break: a new page; a right-hand page (\cleardoublepage) for the      %
% highest level used. In an annex, sectioning={annex={<level>=...}} replaces the    %
% value of that level (annex=<value>: every level; not given: the main matter's);   %
% in the bibliography, sectioning={bib=nobreak} turns every break into nobreak.     %
%                                                                                   %
% \__studium_report_heading:nnn {<level>} {<number>} {<title>} typesets the heading %
% (<number> empty: unnumbered); \__studium_report_part_heading:nn {<label>} {<title>}     %
% the part heading ("Part 1" above the title, nothing if <label> is empty).         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tl_new:N \l__studium_report_break_tl
\cs_new_protected:Npn \__studium_report_clearpage:n #1 {
  \tl_set:Nv \l__studium_report_break_tl { l__studium_report_sectioning_ #1 _tl }
  \bool_if:NT \l_studium_annex_bool {
    \tl_if_empty:cF { l__studium_report_sectioning_annex_ #1 _tl } {
      \tl_set:Nv \l__studium_report_break_tl { l__studium_report_sectioning_annex_ #1 _tl }
    }
  }
  \bool_if:NT \l_studium_bibliography_bool {
    \str_if_eq:VnT \l__studium_report_sectioning_bib_tl { nobreak } {
      \tl_set:Nn \l__studium_report_break_tl { nobreak }
    }
  }
  \str_if_eq:VnTF \l__studium_report_break_tl { nobreak } {
    \bool_lazy_all:nTF {
      { \l_studium_annex_bool }
      { \l__studium_report_annex_newpage_bool }
      { \str_if_eq_p:ee {#1} { \studium_highest_level: } }
    } {
      \clearpage
    } {
      \par
    }
  } {
    \clist_if_in:NnTF \c_studium_levels_clist {#1} {
      \studium_if_above_used:nTF {#1} {
        \clearpage
      } { 
        \cleardoublepage
      }
    } {
      \pagebreak
    }
  }
}
\prop_const_from_keyval:Nn \c__studium_report_heading_font_prop {
  part = \centering \bfseries \itshape \Huge,
  chapter = \bfseries \LARGE,
  section = \bfseries \Large,
  subsection = \bfseries \large,
  subsubsection = \bfseries \normalsize,
}
\prop_const_from_keyval:Nn \c__studium_report_heading_after_prop {
  part = 0em,
  chapter = -0.5em,
  section = -1em,
  subsection = -1em,
  subsubsection = -1em,
}
% The levels below chapter use LaTeX's \@startsection (starred: the counters,
% TOC line and marks are studium's), so the page-break penalties and the
% spacing are LaTeX's (0.8.2).  Before every heading, the page must have room
% for the heading and a few lines of text, or the heading goes to the next
% page (\__studium_report_needspace:).
\prop_const_from_keyval:Nn \c__studium_report_heading_skip_prop {
  section = { { -3.5ex plus -1ex minus -0.2ex } { 2.3ex plus 0.2ex } } ,
  subsection = { { -3.25ex plus -1ex minus -0.2ex } { 1.5ex plus 0.2ex } } ,
  subsubsection = { { -3.25ex plus -1ex minus -0.2ex } { 1.5ex plus 0.2ex } } ,
}
\dim_new:N \l__studium_report_needspace_dim
\cs_new_protected:Npn \__studium_report_needspace: {
  \par
  \dim_compare:nNnT \pagegoal < \maxdimen {
    \dim_set:Nn \l__studium_report_needspace_dim { \pagegoal - \pagetotal }
    \dim_compare:nNnT { 5 \baselineskip } > \l__studium_report_needspace_dim {
      \dim_compare:nNnT \l__studium_report_needspace_dim > \c_zero_dim { \vfil }
      \penalty -10000
    }
  }
}
\cs_new_protected:Npn \__studium_report_heading:nnn #1#2#3 {
  \str_if_eq:nnTF {#1} { chapter } {
    \__studium_report_chapter_heading:nn {#2} {#3}
  } {
    \__studium_report_clearpage:n {#1}
    \__studium_report_needspace:
    \group_begin:
      \UseHook { stu/#1/before }
      \use:e {
        \exp_not:N \@startsection {#1} { \int_eval:n { \studium_level_index:n {#1} - 1 } }
          { \c_zero_dim }
          \prop_item:Nn \c__studium_report_heading_skip_prop {#1}
          { \exp_not:N \normalfont \prop_item:Nn \c__studium_report_heading_font_prop {#1} }
      } *
      {
        \tl_if_empty:nTF {#2} {#3}
          { \@hangfrom { #2 \hspace { 1em } } #3 }
      }
    \group_end:
  }
}
% The chapter heading in the style chapter-style=: classic (number and title on
% one line), bar (the same with a rule under it), number (a large number on its
% own line, then the title), minimal (smaller, less space).
\cs_new_protected:Npn \__studium_report_chapter_heading:nn #1#2 {
  \group_begin:
    \vspace { 4em }
    \__studium_report_clearpage:n { chapter }
    \__studium_report_needspace:
    \UseHook { stu/chapter/before }
    \setlength { \parindent } { 0cm }
    \vspace { -3em }
    \str_case:Vn \l__studium_report_chapter_style_tl {
      { classic } {
        \prop_item:Nn \c__studium_report_heading_font_prop { chapter }
        \tl_if_empty:nTF {#1} {#2} { \@hangfrom { #1 \hspace { 1em } } #2 }
        \par \nobreak \vspace { 1em }
      }
      { bar } {
        \prop_item:Nn \c__studium_report_heading_font_prop { chapter }
        \tl_if_empty:nTF {#1} {#2} { \@hangfrom { #1 \hspace { 1em } } #2 }
        \par \nobreak \vspace { 0.3em }
        \nobreak \hrule height 1.5pt \relax
        \nobreak \vspace { 1.2em }
      }
      { number } {
        \tl_if_empty:nF {#1} {
          { \normalfont \bfseries \fontsize { 35.83 } { 40 } \selectfont #1 \par }
          \nobreak \vspace { 0.5em }
        }
        \prop_item:Nn \c__studium_report_heading_font_prop { chapter }
        #2 \par \nobreak \vspace { 1.5em }
      }
      { minimal } {
        \bfseries \Large
        \tl_if_empty:nTF {#1} {#2} { \@hangfrom { #1 \hspace { 1em } } #2 }
        \par \nobreak \vspace { 0.5em }
      }
    }
  \group_end:
}
\cs_new_protected:Npn \__studium_report_part_heading:nn #1#2 {
  \group_begin:
    \vspace { 3em }
    \__studium_report_clearpage:n { part }
    \UseHook { stu/part/before }
    \setlength { \parindent } { 0cm }
    \vspace { -2em }
    \prop_item:Nn \c__studium_report_heading_font_prop { part }
    \tl_if_empty:nF {#1} { #1 \\ }
    \vspace { -0.5em }
    \rule { \textwidth } { 1pt } \\
    #2 \\
    \vspace { -0.5em }
    \rule { \textwidth } { 0.3pt }
    \vspace { \prop_item:Nn \c__studium_report_heading_after_prop { part } }
    \par
  \group_end:
}
% HOOKS.  stu/<level>/before (part, chapter, section, subsection,
% subsubsection) runs after the page break, inside the group of the heading,
% before it is typeset; stu/<level>/after after the heading (outside its
% group).  They run for every heading of that level, the front-matter ones
% (abstract, lists, introduction) included.  stu/titlepage/before and
% .../after run inside the titlepage environment, stu/bibliography/before
% and .../after around the bibliography (after its page break).
\clist_map_inline:nn { part , chapter , section , subsection , subsubsection , titlepage , bibliography } {
  \NewHook { stu / #1 / before }
  \NewHook { stu / #1 / after }
}
\cs_new_protected:Npn \__studium_report_heading_any:nnn #1#2#3 {
  \str_if_eq:nnTF {#1} { part } {
    \__studium_report_part_heading:nn {#2} {#3}
  } {
    \__studium_report_heading:nnn {#1} {#2} {#3}
  }
  \tl_if_empty:NTF \l__studium_report_mark_tl {
    \__studium_report_mark:nnn {#1} {#2} {#3}
  } {
    \__studium_report_mark:nnV {#1} {#2} \l__studium_report_mark_tl
    \tl_clear:N \l__studium_report_mark_tl
  }
  \UseHook { stu/#1/after }
}
% MARKS (0.8.2).  Headings set the marks of the page styles, so \leftmark and
% \rightmark work (fancyhdr, ...): the first level of the document (chapter,
% or section when no chapter is used) sets \markboth{<number> <title>}{}, the
% level below it \markright{<number> <title>}, as report.cls and article.cls.
% Parts and lower levels set no mark.  The title is the short= text when
% given (\l__studium_report_mark_tl, set by the sectioning commands).
% The marks go through \chaptermark, \sectionmark and \subsectionmark (0.8.2),
% as in the standard classes: a document can redefine them (fancyhdr:
% \renewcommand\chaptermark[1]{\markboth{#1}{}}); the number of the heading is
% \l_studium_mark_number_tl (empty for an unnumbered heading).
\tl_new:N \l__studium_report_mark_tl
\tl_new:N \l_studium_mark_number_tl
% fancyhdr redefines \chaptermark and \sectionmark when it is loaded: they are
% set again just after it, so the marks keep this look until the document
% redefines them.
\cs_new_protected:Npn \__studium_report_marks_set: {
  \cs_set_protected:Npn \chaptermark ##1 {
    \markboth { \__studium_report_mark_text:Vn \l_studium_mark_number_tl {##1} } { }
  }
  \cs_set_protected:Npn \sectionmark ##1 {
    \studium_if_level_used:nTF { chapter }
      { \markright { \__studium_report_mark_text:Vn \l_studium_mark_number_tl {##1} } }
      { \markboth { \__studium_report_mark_text:Vn \l_studium_mark_number_tl {##1} } { } }
  }
  \cs_set_protected:Npn \subsectionmark ##1 {
    \studium_if_level_used:nF { chapter }
      { \markright { \__studium_report_mark_text:Vn \l_studium_mark_number_tl {##1} } }
  }
  \cs_set_eq:NN \subsubsectionmark \use_none:n
}
\__studium_report_marks_set:
\hook_gput_code:nnn { package / fancyhdr / after } { studium-report }
  { \__studium_report_marks_set: }
\cs_new_protected:Npn \__studium_report_mark:nnn #1#2#3 {
  \str_case:nnT {#1} { { chapter } { } { section } { } { subsection } { } } {
    \tl_set:Nn \l_studium_mark_number_tl {#2}
    \use:c { #1mark } {#3}
  }
}
\cs_generate_variant:Nn \__studium_report_mark:nnn { nnV }
\cs_new:Npn \__studium_report_mark_text:nn #1#2 {
  \tl_if_empty:nF {#1} { #1 \quad } #2
}
\cs_generate_variant:Nn \__studium_report_mark_text:nn { V }
\cs_generate_variant:Nn \__studium_report_heading_any:nnn { e }
\cs_generate_variant:Nn \__studium_report_heading_any:nnn { nV }
\cs_new:Npn \__studium_report_front_level: {
  \studium_if_level_used:nTF { part } {
    part
  } {
    \studium_if_level_used:nTF { chapter } { chapter } { section }
  }
}
\cs_new_protected:Npn \__studium_report_front_heading:n #1 {
  \__studium_report_heading_any:enn { \__studium_report_front_level: } { } {#1}
}
% PAGE NUMBERING.  The document is made of regions: front (title page,
% abstract, lists), main, annex and bib.  Each region numbers its pages in a
% stream: front and main have their own, the bibliography and the annexes
% continue the main stream (pagenumbering={bib=continue}, {annex=continue})
% or have their own.  A stream left and entered again continues where it
% stopped.  annex=per-annex numbers the pages <letter>-<n> (A-1, A-2, ...),
% from 1 at the start of each annex; annex=alph a, b, ..., z, aa, ...
\tl_new:N \g__studium_report_region_tl
\tl_new:N \g__studium_report_stream_tl
\tl_new:N \g__studium_report_annex_letter_tl
\cs_new:cpn { @stuannexpage } #1 { \g__studium_report_annex_letter_tl - \int_to_arabic:n {#1} }
\cs_new:Npn \__studium_report_region_stream:n #1 {
  \str_case:nnF {#1} {
    { bib } {
      \str_if_eq:VnTF \l__studium_report_pagenumbering_bib_tl { continue } { main } { bib }
    }
    { annex } {
      \str_if_eq:VnTF \l__studium_report_pagenumbering_annex_tl { continue } { main } { annex }
    }
  } {#1}
}
\cs_new:Npn \__studium_report_stream_style:n #1 {
  \str_case:nn {#1} {
    { front } { \l__studium_report_pagenumbering_front_tl }
    { main } { \l__studium_report_pagenumbering_main_tl }
    { bib } { \l__studium_report_pagenumbering_bib_tl }
    { annex } {
      \str_if_eq:VnTF \l__studium_report_pagenumbering_annex_tl { alph } { stualph } { stuannexpage }
    }
  }
}
\clist_map_inline:nn { front , main , annex , bib } {
  \int_new:c { g__studium_report_stream_ #1 _int }
  \bool_new:c { g__studium_report_stream_ #1 _bool }
}
\cs_new_protected:Npn \__studium_report_region:n #1 {
  \str_if_eq:VnF \g__studium_report_region_tl {#1} {
    \tl_gset:Nn \g__studium_report_region_tl {#1}
    \__studium_report_stream:e { \__studium_report_region_stream:n {#1} }
  }
}
\cs_new_protected:Npn \__studium_report_stream:n #1 {
  \str_if_eq:VnF \g__studium_report_stream_tl {#1} {
    \newpage
    \tl_if_empty:NF \g__studium_report_stream_tl {
      \int_gset:cn { g__studium_report_stream_ \g__studium_report_stream_tl _int } { \value { page } }
    }
    \tl_gset:Nn \g__studium_report_stream_tl {#1}
    \use:e { \exp_not:N \pagenumbering { \__studium_report_stream_style:n {#1} } }
    \bool_if:cTF { g__studium_report_stream_ #1 _bool } {
      \setcounter { page } { \int_use:c { g__studium_report_stream_ #1 _int } }
    } {
      \bool_gset_true:c { g__studium_report_stream_ #1 _bool }
    }
  }
}
\cs_generate_variant:Nn \__studium_report_stream:n { e }
% A new annex (the highest level, numbered): its letter, and its pages from 1
% (per-annex numbering).
\cs_new_protected:Npn \__studium_report_annex_start:n #1 {
  \bool_lazy_and:nnT
    { \l_studium_annex_bool }
    { \str_if_eq_p:ee {#1} { \studium_highest_level: } }
  {
    \tl_gset:Ne \g__studium_report_annex_letter_tl { \use:c { thestu #1 } }
    \str_if_eq:VnT \l__studium_report_pagenumbering_annex_tl { per-annex } {
      \setcounter { page } { 1 }
    }
  }
}
\cs_new_protected:Npn \__studium_report_main_pagenumbering: {
  \bool_if:NTF \l_studium_annex_bool {
    \__studium_report_region:n { annex }
  } {
    \__studium_report_region:n { main }
  }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% TITLE PAGE %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \stucourse[id=<ID>]{<name>} course (ID in brackets after the name)                %
% \stuaddprofessor[gender=f|m]{<last>}{<first>}, the same for \stuaddassistant      %
% \stuaddauthor[gender=f|m, id=<ID>]{<last>}{<first>} (gender: for the role names,  %
%     default m)                                                                    %
% \stutitle[underline=true|false]{<title>}, \stusubtitle{<subtitle>}                %
% \stuimage[<options>]{<file>}, \stulogo[<options>]{<file>}                         %
% \studate{<date>} (default \today), \stuacademicyear{<years>} (default: the        %
%     current academic year)                                                        %
% \stumaketitle[style=<1 or 2>, margins=title|page]                                 %
% An item left empty is not shown.                                                  %
% \stutitle and the \stuaddauthor names also fill the PDF title and author, unless  %
% the document sets them.                                                           %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tl_new:N \g__studium_report_course_tl
\tl_new:N \g__studium_report_course_id_tl
\tl_new:N \g__studium_report_title_tl
\bool_new:N \g__studium_report_title_underline_bool
\tl_new:N \g__studium_report_subtitle_tl
\tl_new:N \g__studium_report_image_tl
\tl_new:N \g__studium_report_logo_tl
\tl_new:N \g__studium_report_date_tl
\tl_new:N \g__studium_report_acyear_tl
\tl_gset:Nn \g__studium_report_date_tl { \today }
\tl_gset:Nn \g__studium_report_acyear_tl { \stucurrentacyear }
\clist_map_inline:nn { professor , assistant , author } {
  \seq_new:c { g__studium_report_ #1 _seq }
  \seq_new:c { g__studium_report_ #1 _gender_seq }
  \seq_new:c { g__studium_report_ #1 _plain_seq }
}
\seq_new:N \g__studium_report_author_id_seq
\seq_new:N \l__studium_report_author_seq
\keys_define:nn { studium-report / course } {
  id.code:n = { \tl_if_blank:nF {#1} { \tl_gset:Nn \g__studium_report_course_id_tl {#1} } },
}
\NewDocumentCommand \stucourse { O{} m } {
  \tl_gset:Nn \g__studium_report_course_tl {#2}
  \keys_set:nn { studium-report / course } {#1}
}
% \__studium_report_add_person:nnnn {<f|m>} {<role>} {<last name>} {<first name>}
\cs_new_protected:Npn \__studium_report_add_person:nnnn #1#2#3#4 {
  \seq_gput_right:cn { g__studium_report_ #2 _seq } { \textsc {#3} \space #4 }
  \seq_gput_right:cn { g__studium_report_ #2 _gender_seq } {#1}
  \seq_gput_right:cn { g__studium_report_ #2 _plain_seq } { #4 ~ #3 }
}
\cs_generate_variant:Nn \__studium_report_add_person:nnnn { V }
% Keys of \stuaddauthor, \stuaddprofessor, \stuaddassistant: gender=f|m (default m),
% and id=<id> (\stuaddauthor only).
\tl_new:N \l__studium_report_person_gender_tl
\tl_new:N \l__studium_report_person_id_tl
\keys_define:nn { studium-report / person } {
  gender.choices:nn = { f , m } { \tl_set:Ne \l__studium_report_person_gender_tl { \l_keys_choice_tl } },
}
\keys_define:nn { studium-report / author } {
  gender.meta:nn = { studium-report / person } { gender = {#1} },
  id.tl_set:N = \l__studium_report_person_id_tl,
}
\cs_new_protected:Npn \__studium_report_person_keys:nn #1#2 {
  \tl_set:Nn \l__studium_report_person_gender_tl { m }
  \tl_clear:N \l__studium_report_person_id_tl
  \keys_set:nn { studium-report / #1 } {#2}
}
\NewDocumentCommand \stuaddprofessor { O{} m m } {
  \group_begin:
    \__studium_report_person_keys:nn { person } {#1}
    \__studium_report_add_person:Vnnn \l__studium_report_person_gender_tl { professor } {#2} {#3}
  \group_end:
}
\NewDocumentCommand \stuaddassistant { O{} m m } {
  \group_begin:
    \__studium_report_person_keys:nn { person } {#1}
    \__studium_report_add_person:Vnnn \l__studium_report_person_gender_tl { assistant } {#2} {#3}
  \group_end:
}
\NewDocumentCommand \stuaddauthor { O{} m m } {
  \group_begin:
    \__studium_report_person_keys:nn { author } {#1}
    \__studium_report_add_person:Vnnn \l__studium_report_person_gender_tl { author } {#2} {#3}
    \seq_gput_right:NV \g__studium_report_author_id_seq \l__studium_report_person_id_tl
  \group_end:
}
\NewDocumentCommand \stuacademicyear { m } {
  \tl_gset:Nn \g__studium_report_acyear_tl {#1}
}
\keys_define:nn { studium-report / title } {
  underline.bool_gset:N = \g__studium_report_title_underline_bool,
  underline.default:n = true,
}
\NewDocumentCommand \stutitle { O{} m } {
  \bool_gset_true:N \g__studium_report_title_underline_bool
  \keys_set:nn { studium-report / title } {#1}
  \tl_gset:Nn \g__studium_report_title_tl {#2}
}
\NewDocumentCommand \stusubtitle { m } {
  \tl_gset:Nn \g__studium_report_subtitle_tl {#1}
}
\NewDocumentCommand \stuimage { O{width=1} m } {
  \tl_gset:Nn \g__studium_report_image_tl { \stuinclude [#1] {#2} }
}
\NewDocumentCommand \stulogo { O{height=0.035} m } {
  \tl_gset:Nn \g__studium_report_logo_tl { \stuinclude [#1] {#2} }
}
\NewDocumentCommand \studate { m } {
  \tl_gset:Nn \g__studium_report_date_tl {#1}
}
% PDF properties: before the first page is shipped out (where hyperref writes
% them), the title of \stutitle and the authors of \stuaddauthor ("First Last",
% separated by commas) become pdftitle and pdfauthor, unless the document
% set them (hyperref={pdftitle=...} or \hypersetup).
\bool_new:N \g__studium_report_pdfinfo_bool
\cs_new_protected:Npn \__studium_report_pdfinfo: {
  \tl_if_empty:cT { @pdftitle } {
    \tl_if_blank:VF \g__studium_report_title_tl {
      \use:e {
        \exp_not:N \hypersetup { pdftitle = { \exp_not:V \g__studium_report_title_tl } }
      }
    }
  }
  \tl_if_empty:cT { @pdfauthor } {
    \seq_if_empty:NF \g__studium_report_author_plain_seq {
      \use:e {
        \exp_not:N \hypersetup {
          pdfauthor = { \seq_use:Nn \g__studium_report_author_plain_seq { ,~ } }
        }
      }
    }
  }
}
\AddToHook { shipout/before } [ studium-report/pdfinfo ] {
  \bool_if:NF \g__studium_report_pdfinfo_bool {
    \bool_gset_true:N \g__studium_report_pdfinfo_bool
    \__studium_report_pdfinfo:
  }
}
\DeclareHookRule { shipout/before } { studium-report/pdfinfo } { before } { hyperref }
\cs_new:Npn \__studium_report_role:n #1 {
  \int_compare:nNnTF { \seq_count:c { g__studium_report_ #1 _seq } } = { 1 } {
    \str_if_eq:eeTF { \seq_item:cn { g__studium_report_ #1 _gender_seq } { 1 } } { f } {
      \use:c { stu #1 fname }
    } {
      \use:c { stu #1 mname }
    }
  } {
    \seq_if_in:cnTF { g__studium_report_ #1 _gender_seq } { m } {
      \use:c { stu #1 mpname }
    } {
      \use:c { stu #1 fpname }
    }
  }
}
\prg_new_conditional:Npnn \__studium_report_if_people:n #1 { p, T , F , TF } {
  \seq_if_empty:cTF { g__studium_report_ #1 _seq } {
    \prg_return_false:
  } {
    \prg_return_true:
  }
}
\cs_new_protected:Npn \__studium_report_title_course: {
  \tl_if_empty:NF \g__studium_report_course_tl {
    \textbf { \textsc { \g__studium_report_course_tl } }
  }
  \tl_if_empty:NF \g__studium_report_course_id_tl {
    \textbf { \textsc { \space [ \g__studium_report_course_id_tl ] } }
  }
}
\cs_new_protected:Npn \__studium_report_title_text: {
  \begin { center }
    \tl_if_empty:NF \g__studium_report_title_tl {
      \bool_if:NTF \g__studium_report_title_underline_bool {
        \textbf { \Huge \underline { \g__studium_report_title_tl } }
      } {
        \textbf { \Huge \g__studium_report_title_tl }
      }
    }
    \tl_if_empty:NF \g__studium_report_subtitle_tl {
      \textbf {
        \textsc {
          \\ [ 0.015 \textheight ]
          \LARGE
          \textcolor { darkgray } { \g__studium_report_subtitle_tl }
        }
      }
    }
  \end { center }
}
\cs_new_protected:Npn \__studium_report_title_image: {
  \tl_if_empty:NF \g__studium_report_image_tl {
    \begin { center }
      \vspace { 0.05 \textheight }
      \g__studium_report_image_tl
      \vspace { 0.05 \textheight }
    \end { center }
  }
}
\cs_new_protected:Npn \__studium_report_title_acyear: {
  \tl_if_empty:NF \g__studium_report_acyear_tl {
    \textbf { \textsc { \stuacyearname \c_colon_str \space } }
    \textsc { \g__studium_report_acyear_tl }
  }
}
\cs_new_protected:Npn \__studium_report_title_date: {
  \tl_if_empty:NF \g__studium_report_date_tl {
    \textbf { \g__studium_report_date_tl }
  }
}
% \begingroup Improve
% Make image be a certain amount of space from the page bottom instead of centered with title
\tl_new:N \l__studium_report_cols_tl
\cs_new_protected:cpn { __studium_report_titlepage_1: } {
  \tl_set:Nn \l__studium_report_cols_tl { > { \raggedright \arraybackslash } X }
  \bool_lazy_and:nnT {
    \__studium_report_if_people_p:n { professor }
  } {
    \__studium_report_if_people_p:n { assistant }
  } {
    \tl_put_right:Nn \l__studium_report_cols_tl { > { \centering \arraybackslash } X }
  }
  \bool_lazy_or:nnT {
    \__studium_report_if_people_p:n { professor }
  } {
    \__studium_report_if_people_p:n { assistant }
  } {
    \tl_put_right:Nn \l__studium_report_cols_tl { > { \raggedleft \arraybackslash } X }
  }
  \exp_args:NnnV \begin { tabularx } { \textwidth } \l__studium_report_cols_tl
    \__studium_report_title_course:
    \__studium_report_if_people:nT { professor } {
      &
      \textbf { \__studium_report_role:n { professor } }
      \textbf { \c_colon_str \space }
      \seq_use:Nn \g__studium_report_professor_seq { \space \& \space }
    }
    \__studium_report_if_people:nT { assistant } {
      &
      \textbf { \__studium_report_role:n { assistant } }
      \textbf { \c_colon_str \space }
      \seq_use:Nn \g__studium_report_assistant_seq { \space \& \space }
    }
  \end { tabularx }
  \vspace { 2pt }
  \hrule height 4pt width \hsize
  \vspace { 2pt }
  \begin { tabularx } { \textwidth } { c > { \raggedleft \arraybackslash } X }
    & \__studium_report_title_acyear:
  \end { tabularx }
  \vspace { 0.05 \textheight }
  \vspace* { \fill }
  \tl_if_empty:NF \g__studium_report_image_tl {\vspace* { \fill }}  
  \__studium_report_title_text:
  \__studium_report_title_image:
  \vspace* { \fill }
  \begin { tabularx } { \textwidth } { c > { \raggedleft \arraybackslash } X }
    \tl_if_empty:NF \g__studium_report_logo_tl {
      \adjustbox { valign = b } { \g__studium_report_logo_tl }
    }
    &
    \__studium_report_title_date:
  \end { tabularx }
  \vspace { 2pt }
  \hrule height 4pt width \hsize
  \vspace { -2pt }
  \begin { center }
    \__studium_report_if_people:nT { author } {
      \textbf {
        \begin { tabular } {
          * { \seq_count:N \g__studium_report_author_seq }
          { > { \centering \arraybackslash } p { \fp_eval:n { 0.8 / \seq_count:N \g__studium_report_author_seq } \textwidth }}
        }
          \seq_use:Nn \g__studium_report_author_seq { & } \\
          \seq_use:Nn \g__studium_report_author_id_seq { & }
        \end { tabular }
      }
    }
  \end { center }
}
\cs_new_protected:cpn { __studium_report_titlepage_2: } {
  \begin { tabularx } { \textwidth } { > { \raggedright \arraybackslash } X r }
    \__studium_report_title_course:
    &
    \tl_if_empty:NF \g__studium_report_logo_tl {
      \adjustbox { valign = t } { \g__studium_report_logo_tl }
    }
  \end { tabularx }
  \vspace* { \fill }
  \tl_if_empty:NF \g__studium_report_image_tl {\vspace* { \fill }}  
  \hrule height 1.5pt width \hsize
  \vspace { 8pt }
  \__studium_report_title_text:
  \vspace { 16pt }
  \hrule height 1.5pt width \hsize
  \__studium_report_title_image:
  \vspace* { \fill }
  \par
  \seq_clear:N \l__studium_report_author_seq
  \int_step_inline:nn { \seq_count:N \g__studium_report_author_seq } {
    \tl_if_blank:eTF { \seq_item:Nn \g__studium_report_author_id_seq {##1} } {
      \seq_put_right:Ne \l__studium_report_author_seq
        { \seq_item:Nn \g__studium_report_author_seq {##1} }
    } {
      \seq_put_right:Ne \l__studium_report_author_seq
        {
          \seq_item:Nn \g__studium_report_author_seq {##1}
          \exp_not:N \space
          ( \seq_item:Nn \g__studium_report_author_id_seq {##1} )
        }
    }
  }
  \hspace { 45pt }
  \bool_lazy_or:nnT {
    ! \seq_if_empty_p:N \g__studium_report_professor_seq
  } {
    ! \seq_if_empty_p:N \g__studium_report_assistant_seq
  } {
    \begin { tabular } [t] { l | l }
      \__studium_report_if_people:nT { professor } {
        \textbf { \__studium_report_role:n { professor } }
        & \seq_use:Nn \g__studium_report_professor_seq { \\ & } \\
      }
      \__studium_report_if_people:nT { assistant } {
        \textbf { \__studium_report_role:n { assistant } }
        & \seq_use:Nn \g__studium_report_assistant_seq { \\ & } \\
      }
    \end { tabular }
  }
  \hspace { \fill }
  \__studium_report_if_people:nT { author } {
    \begin { tabular } [t] { l | l }
      \textbf { \__studium_report_role:n { author } }
      & \seq_use:Nn \l__studium_report_author_seq { \\ & } \\
    \end { tabular }
  }
  \hspace* { 45pt }
  \\ [ 25pt ]
  \begin { tabularx } { \textwidth } { > { \raggedright \arraybackslash } X r }
    \__studium_report_title_acyear:
    &
    \__studium_report_title_date:
  \end { tabularx }
}
% \stumaketitle[style=<n>, margins=title|page]: title page <n> (default 1);
% margins=title (default) uses 1cm margins on the title page, margins=page
% keeps the margins of the document.
\tl_new:N \l__studium_report_maketitle_style_tl
\bool_new:N \l__studium_report_maketitle_margins_bool
\keys_define:nn { studium-report / maketitle } {
  style.tl_set:N = \l__studium_report_maketitle_style_tl,
  margins.choice:,
  margins / title.code:n = { \bool_set_true:N \l__studium_report_maketitle_margins_bool },
  margins / page.code:n = { \bool_set_false:N \l__studium_report_maketitle_margins_bool },
}
\NewDocumentCommand \stumaketitle { O{} } {
  \tl_set:Nn \l__studium_report_maketitle_style_tl { 1 }
  \bool_set_true:N \l__studium_report_maketitle_margins_bool
  \keys_set:nn { studium-report / maketitle } {#1}
  \__studium_report_region:n { front }
  \hypersetup { pageanchor = false }
  \bool_if:NT \l__studium_report_maketitle_margins_bool { \newgeometry { margin = 1cm } }
  \cs_if_exist:cT { __studium_report_titlepage_ \l__studium_report_maketitle_style_tl : } {
    \begin { titlepage }
      \setlength { \parindent } { 0cm }
      \UseHook { stu/titlepage/before }
      \use:c { __studium_report_titlepage_ \l__studium_report_maketitle_style_tl : }
      \UseHook { stu/titlepage/after }
    \end { titlepage }
    % The title page counts as the first page of the front matter (i), but
    % shows no number.
    \setcounter { page } { 2 }
  }
  \bool_if:NT \l__studium_report_maketitle_margins_bool { \restoregeometry }
  \hypersetup { pageanchor = true }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% SECTIONING %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \part(*)[name=<word>, number=<n>, label=<label>, toc=<TOC text>]{<title>}        %
% \chapter(*), \section(*), \subsection(*), \subsubsection(*)                      %
%     [number=<n>, label=<label>, toc=<TOC text>]{<title>} or [<TOC text>]{<title>} %
%     (short= is toc=; the standard commands are studium's since 0.8.2)             %
% *: unnumbered and not in the TOC. Labels: part:, chap:, sec:, subsec:,            %
% subsubsec: (ann:<prefix>: in an annex). Inside a stuannex environment the         %
% parts are named \stuannexname and the pages are numbered A-1, A-2, ...           %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tl_new:N \l__studium_report_section_number_tl
\tl_new:N \l__studium_report_section_label_tl
\tl_new:N \l__studium_report_section_name_tl
\tl_new:N \l__studium_report_section_givenname_tl
\tl_new:N \l__studium_report_section_numtext_tl
\tl_new:N \l__studium_report_section_fulllabel_tl
\bool_new:N \l__studium_report_section_number_bool
\bool_new:N \l__studium_report_section_label_bool
\bool_new:N \l__studium_report_section_name_bool
\keys_define:nn { studium-report / section } {
  number.code:n = {
    \bool_set_true:N \l__studium_report_section_number_bool
    \tl_set:Nn \l__studium_report_section_number_tl {#1}
  },
  label.code:n = {
    \bool_set_true:N \l__studium_report_section_label_bool
    \tl_set:Nn \l__studium_report_section_label_tl {#1}
  },
  short.code:n = {
    \bool_set_true:N \l__studium_report_section_short_bool
    \tl_set:Nn \l__studium_report_section_short_tl {#1}
  },
  toc.meta:n = { short = {#1} } ,
}
\studium_keys_unknown:nnn { studium-report / section }
  { a~sectioning~command~(\iow_char:N \\chapter,~\iow_char:N \\section,~...) }
  { label , number , short , toc }
\bool_new:N \l__studium_report_section_short_bool
\tl_new:N \l__studium_report_section_short_tl
\keys_define:nn { studium-report / part } {
  number.meta:nn = { studium-report / section } { number = {#1} },
  label.meta:nn = { studium-report / section } { label = {#1} },
  short.meta:nn = { studium-report / section } { short = {#1} },
  toc.meta:nn = { studium-report / section } { short = {#1} },
  name.code:n = {
    \bool_set_true:N \l__studium_report_section_name_bool
    \tl_set:Nn \l__studium_report_section_givenname_tl {#1}
  },
}
\prop_const_from_keyval:Nn \c__studium_report_label_prefix_prop {
  part = part,
  chapter = chap,
  section = sec,
  subsection = subsec,
  subsubsection = subsubsec,
}
\int_new:N \g__studium_report_star_int
% \frontmatter, \mainmatter, \backmatter (0.8.2, the names of the book class):
% the region of the document, written by the user.  In the front and back
% matter, the headings are not numbered but are in the TOC (as in book); the
% front matter keeps its page numbering (roman) until \mainmatter.  Without
% them, the region changes by itself (the abstract and the lists are front
% matter, the first heading starts the main matter).
\tl_new:N \g__studium_report_matter_tl
\bool_new:N \l__studium_report_section_nonum_bool
\cs_new_protected:Npn \__studium_report_matter_region: {
  \str_case:VnF \g__studium_report_matter_tl {
    { front } { \__studium_report_region:n { front } }
    { back } { }
  } { \__studium_report_main_pagenumbering: }
}
\DeclareDocumentCommand \frontmatter { } {
  \tl_gset:Nn \g__studium_report_matter_tl { front }
  \__studium_report_region:n { front }
}
\DeclareDocumentCommand \mainmatter { } {
  \tl_gset:Nn \g__studium_report_matter_tl { main }
  \__studium_report_main_pagenumbering:
}
% \appendix (0.8.2): the rest of the document is annexes, as the environment
% stuannex without its end (the letters continue those of the stuannex
% environments before it).
\RenewDocumentCommand \appendix { } {
  \bool_if:NF \l_studium_annex_bool {
    \bool_set_true:N \l_studium_annex_bool
    \setcounter { \stuhighestsec } { \value { stuannex } }
  }
}
\DeclareDocumentCommand \backmatter { } {
  \tl_gset:Nn \g__studium_report_matter_tl { back }
  \bool_set_false:N \l_studium_annex_bool
  \__studium_report_region:n { main }
}
\cs_new_protected:Npn \__studium_report_section:nnnn #1#2#3#4 {
  \bool_set_false:N \l__studium_report_section_number_bool
  \bool_set_false:N \l__studium_report_section_label_bool
  \bool_set_false:N \l__studium_report_section_name_bool
  \bool_set_false:N \l__studium_report_section_short_bool
  \str_if_eq:nnTF {#1} { part } {
    \keys_set:nn { studium-report / part } {#4}
  } {
    \keys_set:nn { studium-report / section } {#4}
  }
  \studium_register_level:n {#1}
  \__studium_report_matter_region:
  % Front and back matter: not numbered, but in the TOC.
  \bool_lazy_and:nnTF
    { ! \IfBooleanTF {#2} { \c_true_bool } { \c_false_bool } }
    { \str_if_eq_p:ee { \g__studium_report_matter_tl } { front }
      || \str_if_eq_p:ee { \g__studium_report_matter_tl } { back } }
    { \bool_set_true:N \l__studium_report_section_nonum_bool }
    { \bool_set_false:N \l__studium_report_section_nonum_bool }
  \bool_if:NTF \l_studium_annex_bool {
    \tl_set:Nn \l__studium_report_section_name_tl { \stuannexname }
  } {
    \tl_set:Nn \l__studium_report_section_name_tl { \stupartname }
  }
  \bool_if:NT \l__studium_report_section_name_bool {
    \tl_set_eq:NN \l__studium_report_section_name_tl \l__studium_report_section_givenname_tl
  }
  \bool_if:NT \l__studium_report_section_short_bool {
    \tl_set_eq:NN \l__studium_report_mark_tl \l__studium_report_section_short_tl
  }
  \bool_lazy_or:nnTF { \IfBooleanTF {#2} { \c_true_bool } { \c_false_bool } }
    { \l__studium_report_section_nonum_bool }
  {
    \__studium_report_heading_any:nnn {#1} { } {#3}
    % An unnumbered heading has its own anchor stu<level>*.<n> (n counts them
    % in the document): \thestu<level> would repeat the anchor of the
    % numbered heading before it (0.8.2).
    \int_gincr:N \g__studium_report_star_int
    \exp_args:Ne \studium_anchor_name:n
      { stu #1 * . \int_use:N \g__studium_report_star_int }
  } {
    % A forced number is stepped to as well, so that the counters reset by
    % this level (lower levels, numbered objects) restart.
    \bool_if:NT \l__studium_report_section_number_bool {
      \setcounter { stu #1 } { \int_eval:n { \l__studium_report_section_number_tl - 1 } }
    }
    \stepcounter { stu #1 }
    \__studium_report_section_numtext:n {#1}
    \__studium_report_heading_any:nVn {#1} \l__studium_report_section_numtext_tl {#3}
    \__studium_report_annex_start:n {#1}
    \studium_anchor:n { stu #1 }
    % LaTeX's counter follows (packages read \value{chapter}), and a \label
    % written after the heading gets its number (0.8.2).
    \setcounter {#1} { \value { stu #1 } }
    \protected@edef \@currentlabel { \use:c { thestu #1 } }
    \tl_set:Nn \@currentcounter { stu #1 }
  }
  \bool_if:NT \l__studium_report_section_label_bool {
    \tl_set:Ne \l__studium_report_section_fulllabel_tl {
      \bool_if:NT \l_studium_annex_bool { ann \c_colon_str }
      \prop_item:Nn \c__studium_report_label_prefix_prop {#1}
      \c_colon_str
      \exp_not:V \l__studium_report_section_label_tl
    }
    \bool_if:NTF \l__studium_report_section_nonum_bool {
      % The text of the label is the title.
      \protected@edef \@currentlabel {#3}
      \exp_args:NV \label \l__studium_report_section_fulllabel_tl
    } {
      \studium_label:nV { stu #1 } \l__studium_report_section_fulllabel_tl
    }
  }
  \bool_if:NF \l__studium_report_section_short_bool {
    \tl_set:Nn \l__studium_report_section_short_tl {#3}
  }
  \bool_if:NTF \l__studium_report_section_nonum_bool {
    \studium_add_to_toc:nn {#1} { \l__studium_report_section_short_tl }
  } {
    \IfBooleanF {#2} {
      \__studium_report_section_numtext:n {#1}
      \studium_add_to_toc:nn {#1} {
        \protect \numberline { \l__studium_report_section_numtext_tl }
        \l__studium_report_section_short_tl
      }
    }
  }
}
\cs_new_protected:Npn \__studium_report_section_numtext:n #1 {
  \str_if_eq:nnTF {#1} { part } {
    \tl_set:Ne \l__studium_report_section_numtext_tl {
      \exp_not:V \l__studium_report_section_name_tl \exp_not:N \space \exp_not:N \thestupart
    }
  } {
    \tl_set:Nn \l__studium_report_section_numtext_tl { \use:c { thestu #1 } }
  }
}
% The standard commands are studium's (0.8.2; \stupart, \stuchapter, ...
% are removed): \chapter(*)[<keys> or <short title>]{<title>}.  An optional
% argument containing = is read as keys, otherwise it is the short title of
% the TOC (and of the marks), as in LaTeX.
\cs_new_protected:Npn \__studium_report_section_opt:nnnn #1#2#3#4 {
  \IfNoValueTF {#3} {
    \__studium_report_section:nnnn {#1} {#2} {#4} { }
  } {
    \tl_if_in:nnTF {#3} { = } {
      \__studium_report_section:nnnn {#1} {#2} {#4} {#3}
    } {
      \__studium_report_section:nnnn {#1} {#2} {#4} { short = {#3} }
    }
  }
}
\clist_map_inline:Nn \c_studium_levels_clist {
  \exp_args:Nc \RenewDocumentCommand {#1} { s o m } {
    \__studium_report_section_opt:nnnn {#1} {##1} {##2} {##3}
  }
  % LaTeX's number is studium's.
  \cs_gset:cpn { the #1 } { \use:c { thestu #1 } }
}
\bool_gset_true:N \g_studium_sectioning_bool
% structure=<level>: the highest level is known, the source is not read.
\str_if_eq:VnF \l__studium_report_structure_tl { auto } {
  \bool_gset_false:N \g_studium_sectioning_bool
  \exp_args:NV \studium_level_set_used:n \l__studium_report_structure_tl
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% FRONT MATTER %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \stuabstract(*) abstract (front matter pages i, ii, ...), label abst              %
% \stuintroduction(*) unnumbered introduction, at the highest level used, starts    %
%     the arabic page numbering; label intro                                        %
% (the labels abst and intro are given at the first use only)                       %
% \tableofcontents(*) label toc                                                     %
% \listoffigures(*), \listoftables(*), \listofprograms(*),                          %
% \listofequations(*) labels lof, lot, lop, loe (first use only)                    %
% *: no line in the table of contents.                                              %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\cs_new_protected:Npn \__studium_report_front_pagenumbering: {
  \__studium_report_region:n { front }
}
% \__studium_report_front_label:nn {<anchor>} {<label>}: the anchor, and the fixed label
% at the first use only (a second abstract or introduction is not labelled).
\cs_new_protected:Npn \__studium_report_front_label:nn #1#2 {
  \studium_anchor_name:n {#1}
  \bool_if:cF { g__studium_report_ #2 _label_bool } {
    \studium_label_name:nn {#1} {#2}
    \bool_gset_true:c { g__studium_report_ #2 _label_bool }
  }
}
\cs_generate_variant:Nn \__studium_report_front_label:nn { ne }
\clist_map_inline:nn { abst , intro , toc , lof , lot , lop , loe , bib } {
  \bool_new:c { g__studium_report_ #1 _label_bool }
}
\NewDocumentCommand \stuabstract { s } {
  \__studium_report_front_pagenumbering:
  \__studium_report_front_heading:n { \stuabstractname }
  \__studium_report_front_label:nn { stuabstract } { abst }
  \IfBooleanF {#1} {
    \studium_add_to_toc:en { \studium_highest_level: } { \stuabstractname }
  }
}
\NewDocumentCommand \stuintroduction { s } {
  \__studium_report_region:n { main }
  \__studium_report_heading_any:enn { \studium_highest_level: } { } { \stuintroductionname }
  \__studium_report_front_label:nn { stuintroduction } { intro }
  \IfBooleanF {#1} {
    \studium_add_to_toc:en { \studium_highest_level: } { \stuintroductionname }
  }
}
\prop_const_from_keyval:Nn \c__studium_report_listof_names_prop {
  stucontents = toc,
  stulistfigure = lof,
  stulisttable = lot,
  stulistprogram = lop,
  stulistequation = loe
}
\prop_const_from_keyval:Nn \c__studium_report_listof_extensions_prop {
  toc = toc,
  lof = lof,
  lot = lot,
  lop = lop,
  loe = loe
}
\cs_new_protected:Npn \__studium_report_listof:nn #1#2 {
  \group_begin:
    \clearpage
    \cs_set_eq:NN \\ \space
    \__studium_report_front_pagenumbering:
    \__studium_report_front_heading:n { \use:c { #2 name } }
    \__studium_report_front_label:ne {#2} { \prop_item:Ne \c__studium_report_listof_extensions_prop { \prop_item:Nn \c__studium_report_listof_names_prop {#2} } }
    % The lines are not normal text: no \@afterheading of a section heading.
    \@nobreakfalse
    \tex_everypar:D { }
    \addvspace { 20pt }
    % The lines of LaTeX's figure and table entries (also those of a figure
    % with \caption) in the look of studium (0.8.1).
    \cs_set:Npn \numberline ##1 { \makebox [ 3.5em ] [l] {##1} }
    \cs_set_eq:NN \l@figure \l@stufigure
    \cs_set_eq:NN \l@table \l@stutable
    \@starttoc {\prop_item:Nn \c__studium_report_listof_names_prop {#2}}
    \IfBooleanF {#1} {
      \studium_add_to_toc:ee { \studium_highest_level: } { \exp_not:c { #2 name } }
    }
  \group_end:
  \clearpage
}
% The standard names (0.8.2; \stutableofcontents, \stulistoffigures, ... are
% removed): \tableofcontents, \listoffigures, \listoftables, and
% \listofprograms, \listofequations.
\RenewDocumentCommand \tableofcontents { s } {
  \__studium_report_listof:nn {#1} { stucontents }
}
\RenewDocumentCommand \listoffigures { s } {
  \__studium_report_listof:nn {#1} { stulistfigure }
}
\RenewDocumentCommand \listoftables { s } {
  \__studium_report_listof:nn {#1} { stulisttable }
}
\DeclareDocumentCommand \listofprograms { s } {
  \__studium_report_listof:nn {#1} { stulistprogram }
}
\DeclareDocumentCommand \listofequations { s } {
  \__studium_report_listof:nn {#1} { stulistequation }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% TABLE OF CONTENTS LINES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \l@<level>{<text>}{<page>}: a line of the TOC, indented by 1em for each level     %
% used above it. Lines of the lists (\l@stufigure, ...) are unindented section      %
% lines "<Word> <number> <text>".                                                   %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\dim_new:N \l__studium_report_toc_indent_dim
\cs_new_protected:Npn \__studium_report_toc_line:nnnnnnn #1#2#3#4#5#6#7 {
  \group_begin:
    \dim_zero:N \l__studium_report_toc_indent_dim
    \IfBooleanF {#1} {
      \clist_map_inline:Nn \c_studium_levels_clist {
        \str_if_eq:nnT {##1} {#4} { \clist_map_break: }
        \studium_if_level_used:nT {##1} {
          \dim_add:Nn \l__studium_report_toc_indent_dim { 1em }
        }
      }
    }
    \setlength { \parindent } { 0cm }
    #5
    \addvspace { 5pt }
    \tl_if_empty:nF {#6} { \IfBooleanF {#1} { \addvspace {#6} } }
    \noindent
    \setlength { \rightskip } { 2em }
    \setlength { \parfillskip } { -2em }
    \hyperlink { \Hy@tocdestname } {
      \hspace { \l__studium_report_toc_indent_dim }
      \hangindent = \l__studium_report_toc_indent_dim
      \hangafter = 1
      #2
      \nobreak
      \leavevmode
      \bool_lazy_or:nnTF {
        \str_if_eq_p:nn {#7} { always }
      } {
        \studium_if_above_used_p:n {#4}
      } {
        \studium_dotfill:
      } {
        \hfill
      }
      \nobreak
      #3
    }
    \par
  \group_end:
}
% The TOC is LaTeX's file (.toc, 0.8.2): \l@<level>{\numberline{<number>}
% <text>}{<page>}; \numberline puts the number in a box as wide as the widest
% number of the level (\stu<level>box).
\prop_const_from_keyval:Nn \c__studium_report_toc_style_prop {
  part = { { \bfseries \large } { 20pt } { above } } ,
  chapter = { { \bfseries \normalsize } { 10pt } { above } } ,
  section = { { \normalsize } { } { above } } ,
  subsection = { { \normalsize } { } { always } } ,
  subsubsection = { { \normalsize } { } { always } } ,
}
\cs_new_protected:Npn \__studium_report_toc_entry:nnnn #1#2#3#4 {
  \group_begin:
    \cs_set:Npn \numberline ##1 { \use:c { stu #2 box } [l] {##1} \hspace { 1em } }
    \use:e {
      \exp_not:N \__studium_report_toc_line:nnnnnnn \exp_not:n { {#1} {#3} {#4} {#2} }
      \prop_item:Nn \c__studium_report_toc_style_prop {#2}
    }
  \group_end:
}
\clist_map_inline:Nn \c_studium_levels_clist {
  \cs_gset_protected:cpn { l@ #1 } ##1##2 {
    \__studium_report_toc_entry:nnnn { \BooleanFalse } {#1} {##1} {##2}
  }
}
% The lines of the lists: unindented section lines "<Word> <number> <text>".
% (\numberline is set by the list itself: a 3.5em box.)
\cs_new_protected:Npn \__studium_report_list_entry:nnn #1#2#3 {
  \__studium_report_toc_line:nnnnnnn { \BooleanTrue } { #1 \space #2 } {#3}
    { section } { \normalsize } { } { above }
}
\cs_new_protected:cpn { l@stufigure } #1#2 {
  \__studium_report_list_entry:nnn { \stufigurename } {#1} {#2}
}
\cs_new_protected:cpn { l@stutable } #1#2 {
  \__studium_report_list_entry:nnn { \stutablename } {#1} {#2}
}
\cs_new_protected:cpn { l@stuequation } #1#2 {
  \__studium_report_list_entry:nnn { \stuequationname } {#1} {#2}
}
\cs_new_protected:cpn { l@stuprogram } #1#2 {
  \__studium_report_list_entry:nnn { \stuprogramname } {#1} {#2}
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% BIBLIOGRAPHY %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \stubibliography(*): the bibliography (label bib) at the front-matter level       %
% (part, chapter or section), the entries of no category first, then one            %
% heading per category of studium, one level below. *: no TOC lines.                %
% Biblatex headings stu/<level> (unnumbered) and stu/<level>/toc                    %
% (unnumbered, with a TOC line).                                                    %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \__studium_report_bib_heading:nnn {<level>} {<in TOC: true/false>} {<title>}
\cs_new_protected:Npn \__studium_report_bib_heading:nnn #1#2#3 {
  \__studium_report_heading_any:nnn {#1} { } {#3}
  \studium_anchor_name:n {#3}
  \bool_if:nT {#2} { \studium_add_to_toc:nn {#1} {#3} }
  \markboth {#3} {#3}
}
\cs_generate_variant:Nn \__studium_report_bib_heading:nnn { V }
\cs_if_exist:NT \defbibheading {
\clist_map_inline:Nn \c_studium_levels_clist {
  \defbibheading { studium-report / #1 } [ \stubibname ] {
    \__studium_report_bib_heading:nnn {#1} { \c_false_bool } {##1}
  }
  \defbibheading { studium-report / #1 / toc } [ \stubibname ] {
    \__studium_report_bib_heading:nnn {#1} { \c_true_bool } {##1}
  }
}
}
% bibliography=false: no biblatex, \stubibliography is an error.
\msg_new:nnn { studium } { bibliography-off } {
  \iow_char:N \\stubibliography~needs~a~bibliography:~remove~
  bibliography=false~(and~keep~the~module~bib).
}
\tl_new:N \l__studium_report_bib_level_tl
\tl_new:N \l__studium_report_bib_toc_tl
\NewDocumentCommand \stubibliography { s } {
  \cs_if_exist:NTF \printbibliography
    { \__studium_report_bibliography:n {#1} }
    { \studium_error:nnn { studium } { bibliography-off } { } }
}
\cs_new_protected:Npn \__studium_report_bibliography:n #1 {
  \bool_set_true:N \l_studium_bibliography_bool
  \clearpage
  \__studium_report_region:n { bib }
  \UseHook { stu/bibliography/before }
  \__studium_report_front_label:nn { stubib } { bib }
  \tl_set:Ne \l__studium_report_bib_level_tl { \__studium_report_front_level: }
  \IfBooleanTF {#1} {
    \tl_clear:N \l__studium_report_bib_toc_tl
    \__studium_report_bib_heading:Vnn \l__studium_report_bib_level_tl { \c_false_bool } { \stubibname }
  } {
    \tl_set:Nn \l__studium_report_bib_toc_tl { / toc }
    \__studium_report_bib_heading:Vnn \l__studium_report_bib_level_tl { \c_true_bool } { \stubibname }
  }
  \printbibliography [ heading = none , filter = studium/none ]
  \seq_map_inline:Nn \g_studium_bib_categories_seq {
    \use:e {
      \exp_not:N \printbibliography [
        heading = studium-report / \studium_index_level:e { \int_eval:n { \studium_level_index:V { \l__studium_report_bib_level_tl } + 1} } \l__studium_report_bib_toc_tl,
        filter = studium / ##1,
        title = { \studium_bib_category_name:n {##1} },
      ]
    }
  }
  \UseHook { stu/bibliography/after }
  \bool_set_false:N \l_studium_bibliography_bool
}
\ExplSyntaxOff
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
