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
% This work consists of the files mypackage.sty, myreport.cls,
% mypackage.cwl, myreport.cwl and documentation.txt, and the derived files
% (none).  The repository (demos, tests and build files) is under the same
% license.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% CLASS INFORMATION %%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\NeedsTeXFormat{%                                  % TeX format need                %
  LaTeX2e%                                         % - Name                         %
}[%                                                %                                %
  2023-11-01%                                      % - Oldest tested (TeX Live 2023)%
]                                                  %                                %
\ProvidesClass{%                                   % Class information              %
  myreport%                                        % - Name                         %
}[%                                                %                                %
  2026/12/08 V0.7.5 %                              % - Version (the space before %  %
  Custom Report Class by Alexandre Lindsey%        %   ends the version number)     %
]                                                  %                                %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% NAMING CONVENTIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 1. Document interface (public, stable).  Commands and environments starting       %
%    with "my" (\myfigure, \myref, mytable, ...), the words \my<word>name, the      %
%    counters my<level> / my<object> with their \themy<...>, the page-numbering     %
%    style myalph, the utilities \mycleantext, \mycleanline, \mycleanfirstline,     %
%    \mylenmax, \mylenmin, \myhighestsec and \mycurrentacyear.                      %
% 2. Programmer interface (public, for myreport.cls and other packages).            %
%    expl3 functions and variables of the "mypackage" module without a double       %
%    underscore: \mypackage_<name>:<arguments>, \l_mypackage_<name>_<type>.         %
% 3. Private code (may change at any version).  \__mypackage_<name>:<args>,         %
%    \l__mypackage_..., \g__mypackage_..., \c__mypackage_..., the keys under        %
%    mypackage/..., and the few LaTeX2e-level internals \mypackage@<name>.          %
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
%   sources=<file.bib>                             % - sources/sources.bib          %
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
% size=<base> or size={...}                        % sizes, see mypackage.sty       %
% units=<SI|imperial|<system>|none>                % unit system (default: none)    %
% <package>={<options>}                            % options of a package loaded by %
%                                                  % mypackage, see mypackage.sty   %
%                                                  % or by the class (amsmath (for  %
%                                                  % mypackage), amsfonts, amssymb, %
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
\tl_new:N \l__myreport_text_fontsize_tl
\tl_new:N \l__myreport_text_fontfamily_tl
\tl_new:N \l__myreport_text_lang_tl
\tl_new:N \l__myreport_paths_tl
\tl_new:N \l__myreport_position_tl
\tl_new:N \l__myreport_toc_tl
\tl_new:N \l__myreport_size_tl
\tl_new:N \l__myreport_units_tl
\clist_const:Nn \c__myreport_sectioning_clist {
  part,
  chapter,
  section,
  subsection,
  subsubsection,
  bib
}
\clist_map_inline:Nn \c__myreport_sectioning_clist {
  \tl_new:c { l__myreport_sectioning_ #1 _tl }
}
% In an annex: one value per level, empty = the value of the main matter.
\clist_const:Nn \c__myreport_sectioning_annex_clist {
  part, chapter, section, subsection, subsubsection
}
\clist_map_inline:Nn \c__myreport_sectioning_annex_clist {
  \tl_new:c { l__myreport_sectioning_annex_ #1 _tl }
  \keys_define:nn { myreport / sectioning / annex } {
    #1 .choices:nn = { break , nobreak } {
      \tl_set_eq:cN { l__myreport_sectioning_annex_ #1 _tl } \l_keys_choice_tl
    } ,
  }
}
\keys_define:nn { myreport } {
  text.code:n = { \keys_set:no { myreport / text } {#1} },
  paths.tl_set:N = \l__myreport_paths_tl,
  position.tl_set:N = \l__myreport_position_tl,
  toc.tl_set:N = \l__myreport_toc_tl ,
  size.tl_set:N = \l__myreport_size_tl ,
  units.tl_set:N = \l__myreport_units_tl ,
  sectioning.code:n = { \__myreport_sectioning_set:o {#1} },
}
\keys_define:nn { myreport / text } {
  fontsize.choices:nn = { 10pt , 11pt , 12pt } {
    \tl_set_eq:NN \l__myreport_text_fontsize_tl \l_keys_choice_tl
  },
  fontsize.initial:n = 10pt,
  fontfamily.tl_set:N = \l__myreport_text_fontfamily_tl,
  fontfamily.initial:n = cmr,
  lang.tl_set:N = \l__myreport_text_lang_tl,
  lang.initial:n = british,
}
\keys_define:nn { myreport / sectioning } {
  part.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__myreport_sectioning_part_tl \l_keys_choice_tl
  },
  part.initial:n = break,
  chapter.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__myreport_sectioning_chapter_tl \l_keys_choice_tl
  },
  chapter.initial:n = break,
  section.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__myreport_sectioning_section_tl \l_keys_choice_tl
  },
  section.initial:n = nobreak,
  subsection.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__myreport_sectioning_subsection_tl \l_keys_choice_tl
  },
  subsection.initial:n = nobreak,
  subsubsection.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__myreport_sectioning_subsubsection_tl \l_keys_choice_tl
  },
  subsubsection.initial:n = nobreak,
  annex.code:n = { \__myreport_sectioning_annex_set:n {#1} },
  bib.choices:nn = { break , nobreak } {
    \tl_set_eq:NN \l__myreport_sectioning_bib_tl \l_keys_choice_tl
  },
  bib.initial:n = break,
}
\msg_new:nnn { myreport } { sectioning-invalid } {
  Invalid~value~'#1'~for~sectioning:~use~break~or~nobreak~(or~
  sectioning={<level>=<break|nobreak>,~...}).~The~values~are~unchanged.
}
% annex=<break|nobreak> sets every level of the annexes; annex={<level>=
% <break|nobreak>, ...} the levels given (the others keep their value).
\cs_new_protected:Npn \__myreport_sectioning_annex_set:n #1 {
  \tl_if_blank:nF {#1} {
    \tl_if_in:nnTF {#1} { = } {
      \keys_set:nn { myreport / sectioning / annex } {#1}
    } {
      \str_case:nnTF {#1} { { break } { } { nobreak } { } } {
        \clist_map_inline:Nn \c__myreport_sectioning_annex_clist {
          \tl_set:cn { l__myreport_sectioning_annex_ ##1 _tl } {#1}
        }
      } {
        \msg_error:nnn { myreport } { sectioning-invalid } { annex = #1 }
      }
    }
  }
}
\cs_new_protected:Npn \__myreport_sectioning_set:n #1 {
  \tl_if_blank:nF {#1} {
    \tl_if_in:nnTF {#1} { = } {
      \keys_set:nn { myreport / sectioning } {#1}
    } {
      \str_case:nnTF {#1} { { break } { } { nobreak } { } } {
        \clist_map_inline:Nn \c__myreport_sectioning_clist {
          \tl_set:cn { l__myreport_sectioning_ ##1 _tl } {#1}
        }
        \__myreport_sectioning_annex_set:n {#1}
      } {
        \msg_error:nnn { myreport } { sectioning-invalid } {#1}
      }
    }
  }
}
\cs_generate_variant:Nn \__myreport_sectioning_set:n { o }
% The keys <package>={<options>} of mypackage are passed on to it.
\tl_new:N \l__myreport_packages_tl
\clist_map_inline:nn {
  fontenc, adjustbox, babel, bbm, biblatex, bookmark, caption, csquotes,
  enumitem, geometry, graphicx, hyperref, mhchem, minted, multirow,
  siunitx, subcaption, svg, tabularx, tcolorbox, upgreek, xurl, xcolor
} {
  \keys_define:nn { myreport } {
    #1 .code:n = {
      \tl_put_right:Nn \l__myreport_packages_tl { #1 = {##1} , }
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
  \keys_define:nn { myreport } {
    #1 .code:n = { \tl_if_blank:nF {##1} { \PassOptionsToPackage {##1} {#1} } } ,
  }
}
% layout={paper=..., margins=..., sides=..., spacing=..., mode=...}: the page.
% paper and margins go to geometry, mode to hyperref, before the keys
% geometry={...} and hyperref={...} of the document (which win).
\tl_new:N \l__myreport_layout_paper_tl
\tl_new:N \l__myreport_layout_sides_tl
\tl_new:N \l__myreport_layout_spacing_tl
\tl_new:N \l__myreport_layout_mode_tl
\tl_new:N \l__myreport_layout_margins_tl
\msg_new:nnn { myreport } { spacing-invalid } {
  Invalid~line~spacing~'#1'~(layout={spacing=...}):~use~single,~onehalf,~
  double,~a~factor~(1.5)~or~a~length~(14pt).~Single~spacing~is~used.
}
\keys_define:nn { myreport } {
  layout.code:n = { \keys_set:nn { myreport / layout } {#1} },
}
\keys_define:nn { myreport / layout } {
  paper.choices:nn = { a4 , a5 , b5 , letter , legal , executive } {
    \tl_set_eq:NN \l__myreport_layout_paper_tl \l_keys_choice_tl
  },
  paper.initial:n = a4,
  margins.code:n = {
    \tl_if_in:nnTF {#1} { = } {
      \keys_set:nn { myreport / layout / margins } {#1}
    } {
      \tl_put_right:Nn \l__myreport_layout_margins_tl { margin = {#1} , }
    }
  },
  sides.choices:nn = { one , two } {
    \tl_set_eq:NN \l__myreport_layout_sides_tl \l_keys_choice_tl
  },
  spacing.tl_set:N = \l__myreport_layout_spacing_tl,
  spacing.initial:n = single,
  mode.choices:nn = { print , screen } {
    \tl_set_eq:NN \l__myreport_layout_mode_tl \l_keys_choice_tl
  },
}
\clist_map_inline:nn { top , bottom , left , right , inner , outer } {
  \keys_define:nn { myreport / layout / margins } {
    #1 .code:n = { \tl_put_right:Nn \l__myreport_layout_margins_tl { #1 = {##1} , } } ,
  }
}
\keys_define:nn { myreport / layout / margins } {
  binding.code:n = {
    \tl_put_right:Nn \l__myreport_layout_margins_tl { bindingoffset = {#1} , }
  },
}
% pagenumbering={front=..., main=..., annex=..., bib=...}: the numbering of
% each part of the document (see PAGE NUMBERING below).
\tl_new:N \l__myreport_pagenumbering_front_tl
\tl_new:N \l__myreport_pagenumbering_main_tl
\tl_new:N \l__myreport_pagenumbering_annex_tl
\tl_new:N \l__myreport_pagenumbering_bib_tl
\keys_define:nn { myreport } {
  pagenumbering.code:n = { \keys_set:nn { myreport / pagenumbering } {#1} },
}
\keys_define:nn { myreport / pagenumbering } {
  front.choices:nn = { roman , Roman , arabic , alph , Alph } {
    \tl_set_eq:NN \l__myreport_pagenumbering_front_tl \l_keys_choice_tl
  },
  front.initial:n = roman,
  main.choices:nn = { arabic , roman , Roman , alph , Alph } {
    \tl_set_eq:NN \l__myreport_pagenumbering_main_tl \l_keys_choice_tl
  },
  main.initial:n = arabic,
  annex.choices:nn = { per-annex , continue , alph } {
    \tl_set_eq:NN \l__myreport_pagenumbering_annex_tl \l_keys_choice_tl
  },
  annex.initial:n = per-annex,
  bib.choices:nn = { continue , roman , Roman , arabic , alph , Alph } {
    \tl_set_eq:NN \l__myreport_pagenumbering_bib_tl \l_keys_choice_tl
  },
  bib.initial:n = continue,
}
\ProcessKeyOptions [ myreport ]
% mode=print: two-sided (unless sides= is given), black links; mode=screen:
% one-sided, coloured links.
\exp_args:NV \str_case:nn \l__myreport_layout_mode_tl {
  { print } {
    \tl_if_empty:NT \l__myreport_layout_sides_tl { \tl_set:Nn \l__myreport_layout_sides_tl { two } }
    \tl_put_left:Nn \l__myreport_packages_tl {
      hyperref = { colorlinks = true , linkcolor = black , urlcolor = black ,
        citecolor = black } ,
    }
  }
  { screen } {
    \tl_if_empty:NT \l__myreport_layout_sides_tl { \tl_set:Nn \l__myreport_layout_sides_tl { one } }
    \tl_put_left:Nn \l__myreport_packages_tl {
      hyperref = { colorlinks = true , linkcolor = blue!60!black ,
        urlcolor = blue!60!black , citecolor = green!40!black } ,
    }
  }
}
\tl_if_empty:NT \l__myreport_layout_sides_tl { \tl_set:Nn \l__myreport_layout_sides_tl { one } }
\tl_put_left:Ne \l__myreport_packages_tl {
  geometry = {
    paper = \l__myreport_layout_paper_tl paper ,
    \exp_not:V \l__myreport_layout_margins_tl
  } ,
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% LOAD CLASS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\use:e {                                           %                                %
  \exp_not:N \LoadClass [                          % Base class                     %
    \l__myreport_layout_paper_tl paper,             % - Page size                    %
    \l__myreport_layout_sides_tl side,              % - One- or two-sided            %
    \l__myreport_text_fontsize_tl                  % - Font size                    %
  ] { report }                                     %                                %
}                                                  %                                %
% Line spacing (layout={spacing=...}): single, onehalf and double use the
% factors of the setspace package for the font size; a number is the factor
% itself; a length is the distance between two baselines of normal text.
\prop_const_from_keyval:Nn \c__myreport_spacing_prop {
  onehalf / 10pt = 1.25 , onehalf / 11pt = 1.213 , onehalf / 12pt = 1.241 ,
  double / 10pt = 1.667 , double / 11pt = 1.618 , double / 12pt = 1.655 ,
  base / 10pt = 12pt , base / 11pt = 13.6pt , base / 12pt = 14.5pt ,
}
\tl_new:N \l__myreport_spacing_factor_tl
\cs_new_protected:Npn \__myreport_spacing:n #1 {
  \str_case:nnF {#1} {
    { single } { \tl_set:Nn \l__myreport_spacing_factor_tl { 1 } }
    { onehalf } {
      \tl_set:Ne \l__myreport_spacing_factor_tl
        { \prop_item:Ne \c__myreport_spacing_prop { onehalf / \l__myreport_text_fontsize_tl } }
    }
    { double } {
      \tl_set:Ne \l__myreport_spacing_factor_tl
        { \prop_item:Ne \c__myreport_spacing_prop { double / \l__myreport_text_fontsize_tl } }
    }
  } {
    \regex_match:nnTF { \A \d* \.? \d+ \Z } {#1} {
      \tl_set:Nn \l__myreport_spacing_factor_tl {#1}
    } {
      \regex_match:nnTF { \A \d* \.? \d+ \s* (pt|mm|cm|in|bp|pc|dd|cc) \Z } {#1} {
        \tl_set:Ne \l__myreport_spacing_factor_tl {
          \fp_eval:n { round ( \dim_to_fp:n {#1} / \dim_to_fp:n
            { \prop_item:Ne \c__myreport_spacing_prop { base / \l__myreport_text_fontsize_tl } } , 4 ) }
        }
      } {
        \msg_error:nnn { myreport } { spacing-invalid } {#1}
        \tl_set:Nn \l__myreport_spacing_factor_tl { 1 }
      }
    }
  }
  \exp_args:NV \linespread \l__myreport_spacing_factor_tl
  \selectfont
}
\cs_generate_variant:Nn \prop_item:Nn { Ne }
\exp_args:NV \__myreport_spacing:n \l__myreport_layout_spacing_tl
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% REQUIRED PACKAGES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% DESCRIPTION %%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\use:e {                                           %                                %
  \exp_not:N \RequirePackage [                     % My custom package              %
    lang = { \exp_not:V \l__myreport_text_lang_tl },    % - Language option              %
    paths = { \exp_not:V \l__myreport_paths_tl },       % - Folder paths                 %
    position = { \exp_not:V \l__myreport_position_tl }, % - Float placement              %
    toc = { \exp_not:V \l__myreport_toc_tl },      % - TOC options                  %
    size = { \exp_not:V \l__myreport_size_tl },    % - Sizes                        %
    units = { \exp_not:V \l__myreport_units_tl },  % - Unit system                  %
    \exp_not:V \l__myreport_packages_tl            % - Options of its packages      %
  ] { mypackage }                                  %                                %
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
\prop_const_from_keyval:Nn \c__myreport_font_packages_prop {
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
\clist_const:Nn \c__myreport_font_nofamily_clist { cmr , newtx }
\msg_new:nnn { myreport } { font-unknown } {
  Unknown~font~family~'#1'~(text={fontfamily=...}):~the~default~cmr~is~
  used.~Known~families:~#2.
}
\cs_generate_variant:Nn \msg_error:nnnn { nnee }
\seq_new:N \l__myreport_font_seq
\cs_new_protected:Npn \__myreport_font_check: {
  \prop_if_in:NVF \c__myreport_font_packages_prop \l__myreport_text_fontfamily_tl {
    \seq_clear:N \l__myreport_font_seq
    \prop_map_inline:Nn \c__myreport_font_packages_prop {
      \seq_put_right:Nn \l__myreport_font_seq {##1}
    }
    \msg_error:nnee { myreport } { font-unknown }
      { \tl_use:N \l__myreport_text_fontfamily_tl }
      { \seq_use:Nn \l__myreport_font_seq { ,~ } }
    \tl_set:Nn \l__myreport_text_fontfamily_tl { cmr }
  }
}
\__myreport_font_check:
\tl_new:N \l__myreport_font_package_tl
\exp_args:NNV \prop_get:NnNT \c__myreport_font_packages_prop \l__myreport_text_fontfamily_tl \l__myreport_font_package_tl {
  \tl_if_empty:NF \l__myreport_font_package_tl {
    \exp_args:NV \RequirePackage \l__myreport_font_package_tl
  }
}
\clist_if_in:NVF \c__myreport_font_nofamily_clist \l__myreport_text_fontfamily_tl {
  \cs_set:Npe \familydefault { \l__myreport_text_fontfamily_tl }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% PAGE BREAKS AND HEADINGS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \__myreport_clearpage:n {<level>}: what comes before a                            %
% heading. nobreak: a new paragraph (in an annex the highest level still starts     %
% a new page). break: a new page; a right-hand page (\cleardoublepage) for the      %
% highest level used. In an annex, sectioning={annex={<level>=...}} replaces the    %
% value of that level (annex=<value>: every level; not given: the main matter's);   %
% in the bibliography, sectioning={bib=nobreak} turns every break into nobreak.     %
%                                                                                   %
% \__myreport_heading:nnn {<level>} {<number>} {<title>} typesets the heading       %
% (<number> empty: unnumbered); \__myreport_part_heading:nn {<label>} {<title>}     %
% the part heading ("Part 1" above the title, nothing if <label> is empty).         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tl_new:N \l__myreport_break_tl
\cs_new_protected:Npn \__myreport_clearpage:n #1 {
  \tl_set:Nv \l__myreport_break_tl { l__myreport_sectioning_ #1 _tl }
  \bool_if:NT \l_mypackage_annex_bool {
    \tl_if_empty:cF { l__myreport_sectioning_annex_ #1 _tl } {
      \tl_set:Nv \l__myreport_break_tl { l__myreport_sectioning_annex_ #1 _tl }
    }
  }
  \bool_if:NT \l_mypackage_bibliography_bool {
    \str_if_eq:VnT \l__myreport_sectioning_bib_tl { nobreak } {
      \tl_set:Nn \l__myreport_break_tl { nobreak }
    }
  }
  \str_if_eq:VnTF \l__myreport_break_tl { nobreak } {
    \bool_lazy_and:nnTF {
      \l_mypackage_annex_bool
    } {
      \str_if_eq_p:ee {#1} { \mypackage_highest_level: }
    } {
      \clearpage
    } {
      \par
    }
  } {
    \clist_if_in:NnTF \c_mypackage_levels_clist {#1} {
      \mypackage_if_above_used:nTF {#1} {
        \clearpage
      } { 
        \cleardoublepage
      }
    } {
      \pagebreak
    }
  }
}
\prop_const_from_keyval:Nn \c__myreport_heading_font_prop {
  part = \centering \bfseries \itshape \Huge,
  chapter = \bfseries \LARGE,
  section = \bfseries \Large,
  subsection = \bfseries \large,
  subsubsection = \bfseries \normalsize,
}
\prop_const_from_keyval:Nn \c__myreport_heading_after_prop {
  part = 0em,
  chapter = -0.5em,
  section = -1em,
  subsection = -1em,
  subsubsection = -1em,
}
\cs_new_protected:Npn \__myreport_heading:nnn #1#2#3 {
  \group_begin:
    \vspace { 4em }
    \__myreport_clearpage:n {#1}
    \UseHook { myreport/#1/before }
    \setlength { \parindent } { 0cm }
    \vspace { -3em }
    \prop_item:Nn \c__myreport_heading_font_prop {#1}
    \tl_if_empty:nF {#2} { #2 \hspace { 1em } }
    #3 \\
    \vspace { \prop_item:Nn \c__myreport_heading_after_prop {#1} }
    \par
  \group_end:
}
\cs_new_protected:Npn \__myreport_part_heading:nn #1#2 {
  \group_begin:
    \vspace { 3em }
    \__myreport_clearpage:n { part }
    \UseHook { myreport/part/before }
    \setlength { \parindent } { 0cm }
    \vspace { -2em }
    \prop_item:Nn \c__myreport_heading_font_prop { part }
    \tl_if_empty:nF {#1} { #1 \\ }
    \vspace { -0.5em }
    \rule { \textwidth } { 1pt } \\
    #2 \\
    \vspace { -0.5em }
    \rule { \textwidth } { 0.3pt }
    \vspace { \prop_item:Nn \c__myreport_heading_after_prop { part } }
    \par
  \group_end:
}
% HOOKS.  myreport/<level>/before (part, chapter, section, subsection,
% subsubsection) runs after the page break, inside the group of the heading,
% before it is typeset; myreport/<level>/after after the heading (outside its
% group).  They run for every heading of that level, the front-matter ones
% (abstract, lists, introduction) included.  myreport/titlepage/before and
% .../after run inside the titlepage environment, myreport/bibliography/before
% and .../after around the bibliography (after its page break).
\clist_map_inline:nn { part , chapter , section , subsection , subsubsection , titlepage , bibliography } {
  \NewHook { myreport / #1 / before }
  \NewHook { myreport / #1 / after }
}
\cs_new_protected:Npn \__myreport_heading_any:nnn #1#2#3 {
  \str_if_eq:nnTF {#1} { part } {
    \__myreport_part_heading:nn {#2} {#3}
  } {
    \__myreport_heading:nnn {#1} {#2} {#3}
  }
  \UseHook { myreport/#1/after }
}
\cs_generate_variant:Nn \__myreport_heading_any:nnn { e }
\cs_generate_variant:Nn \__myreport_heading_any:nnn { nV }
\cs_new:Npn \__myreport_front_level: {
  \mypackage_if_level_used:nTF { part } {
    part
  } {
    \mypackage_if_level_used:nTF { chapter } { chapter } { section }
  }
}
\cs_new_protected:Npn \__myreport_front_heading:n #1 {
  \__myreport_heading_any:enn { \__myreport_front_level: } { } {#1}
}
% PAGE NUMBERING.  The document is made of regions: front (title page,
% abstract, lists), main, annex and bib.  Each region numbers its pages in a
% stream: front and main have their own, the bibliography and the annexes
% continue the main stream (pagenumbering={bib=continue}, {annex=continue})
% or have their own.  A stream left and entered again continues where it
% stopped.  annex=per-annex numbers the pages <letter>-<n> (A-1, A-2, ...),
% from 1 at the start of each annex; annex=alph a, b, ..., z, aa, ...
\tl_new:N \g__myreport_region_tl
\tl_new:N \g__myreport_stream_tl
\tl_new:N \g__myreport_annex_letter_tl
\cs_new:cpn { @myannexpage } #1 { \g__myreport_annex_letter_tl - \int_to_arabic:n {#1} }
\cs_new:Npn \__myreport_region_stream:n #1 {
  \str_case:nnF {#1} {
    { bib } {
      \str_if_eq:VnTF \l__myreport_pagenumbering_bib_tl { continue } { main } { bib }
    }
    { annex } {
      \str_if_eq:VnTF \l__myreport_pagenumbering_annex_tl { continue } { main } { annex }
    }
  } {#1}
}
\cs_new:Npn \__myreport_stream_style:n #1 {
  \str_case:nn {#1} {
    { front } { \l__myreport_pagenumbering_front_tl }
    { main } { \l__myreport_pagenumbering_main_tl }
    { bib } { \l__myreport_pagenumbering_bib_tl }
    { annex } {
      \str_if_eq:VnTF \l__myreport_pagenumbering_annex_tl { alph } { myalph } { myannexpage }
    }
  }
}
\clist_map_inline:nn { front , main , annex , bib } {
  \int_new:c { g__myreport_stream_ #1 _int }
  \bool_new:c { g__myreport_stream_ #1 _bool }
}
\cs_new_protected:Npn \__myreport_region:n #1 {
  \str_if_eq:VnF \g__myreport_region_tl {#1} {
    \tl_gset:Nn \g__myreport_region_tl {#1}
    \__myreport_stream:e { \__myreport_region_stream:n {#1} }
  }
}
\cs_new_protected:Npn \__myreport_stream:n #1 {
  \str_if_eq:VnF \g__myreport_stream_tl {#1} {
    \newpage
    \tl_if_empty:NF \g__myreport_stream_tl {
      \int_gset:cn { g__myreport_stream_ \g__myreport_stream_tl _int } { \value { page } }
    }
    \tl_gset:Nn \g__myreport_stream_tl {#1}
    \use:e { \exp_not:N \pagenumbering { \__myreport_stream_style:n {#1} } }
    \bool_if:cTF { g__myreport_stream_ #1 _bool } {
      \setcounter { page } { \int_use:c { g__myreport_stream_ #1 _int } }
    } {
      \bool_gset_true:c { g__myreport_stream_ #1 _bool }
    }
  }
}
\cs_generate_variant:Nn \__myreport_stream:n { e }
% A new annex (the highest level, numbered): its letter, and its pages from 1
% (per-annex numbering).
\cs_new_protected:Npn \__myreport_annex_start:n #1 {
  \bool_lazy_and:nnT
    { \l_mypackage_annex_bool }
    { \str_if_eq_p:ee {#1} { \mypackage_highest_level: } }
  {
    \tl_gset:Ne \g__myreport_annex_letter_tl { \use:c { themy #1 } }
    \str_if_eq:VnT \l__myreport_pagenumbering_annex_tl { per-annex } {
      \setcounter { page } { 1 }
    }
  }
}
\cs_new_protected:Npn \__myreport_main_pagenumbering: {
  \bool_if:NTF \l_mypackage_annex_bool {
    \__myreport_region:n { annex }
  } {
    \__myreport_region:n { main }
  }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% TITLE PAGE %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \mycourse[id=<ID>]{<name>} course (ID in brackets after the name)                 %
% \myaddprofessor[gender=f|m]{<last>}{<first>}, the same for \myaddassistant        %
% \myaddauthor[gender=f|m, id=<ID>]{<last>}{<first>} (gender: for the role names,   %
%     default m)                                                                    %
% \mytitle[underline=true|false]{<title>}, \mysubtitle{<subtitle>}                  %
% \myimage[<options>]{<file>}, \mylogo[<options>]{<file>}                           %
% \mydate{<date>} (default \today), \myacademicyear{<years>} (default: the          %
%     current academic year)                                                        %
% \mymaketitle[style=<1 or 2>, margins=title|page]                                  %
% An item left empty is not shown.                                                  %
% \mytitle and the \myaddauthor names also fill the PDF title and author, unless    %
% the document sets them.                                                           %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tl_new:N \g__myreport_course_tl
\tl_new:N \g__myreport_course_id_tl
\tl_new:N \g__myreport_title_tl
\bool_new:N \g__myreport_title_underline_bool
\tl_new:N \g__myreport_subtitle_tl
\tl_new:N \g__myreport_image_tl
\tl_new:N \g__myreport_logo_tl
\tl_new:N \g__myreport_date_tl
\tl_new:N \g__myreport_acyear_tl
\tl_gset:Nn \g__myreport_date_tl { \today }
\tl_gset:Nn \g__myreport_acyear_tl { \mycurrentacyear }
\clist_map_inline:nn { professor , assistant , author } {
  \seq_new:c { g__myreport_ #1 _seq }
  \seq_new:c { g__myreport_ #1 _gender_seq }
  \seq_new:c { g__myreport_ #1 _plain_seq }
}
\seq_new:N \g__myreport_author_id_seq
\seq_new:N \l__myreport_author_seq
\keys_define:nn { myreport / course } {
  id.code:n = { \tl_if_blank:nF {#1} { \tl_gset:Nn \g__myreport_course_id_tl {#1} } },
}
\NewDocumentCommand \mycourse { O{} m } {
  \tl_gset:Nn \g__myreport_course_tl {#2}
  \keys_set:nn { myreport / course } {#1}
}
% \__myreport_add_person:nnnn {<f|m>} {<role>} {<last name>} {<first name>}
\cs_new_protected:Npn \__myreport_add_person:nnnn #1#2#3#4 {
  \seq_gput_right:cn { g__myreport_ #2 _seq } { \textsc {#3} \space #4 }
  \seq_gput_right:cn { g__myreport_ #2 _gender_seq } {#1}
  \seq_gput_right:cn { g__myreport_ #2 _plain_seq } { #4 ~ #3 }
}
\cs_generate_variant:Nn \__myreport_add_person:nnnn { V }
% Keys of \myaddauthor, \myaddprofessor, \myaddassistant: gender=f|m (default m),
% and id=<id> (\myaddauthor only).
\tl_new:N \l__myreport_person_gender_tl
\tl_new:N \l__myreport_person_id_tl
\keys_define:nn { myreport / person } {
  gender.choices:nn = { f , m } { \tl_set:Ne \l__myreport_person_gender_tl { \l_keys_choice_tl } },
}
\keys_define:nn { myreport / author } {
  gender.meta:nn = { myreport / person } { gender = {#1} },
  id.tl_set:N = \l__myreport_person_id_tl,
}
\cs_new_protected:Npn \__myreport_person_keys:nn #1#2 {
  \tl_set:Nn \l__myreport_person_gender_tl { m }
  \tl_clear:N \l__myreport_person_id_tl
  \keys_set:nn { myreport / #1 } {#2}
}
\NewDocumentCommand \myaddprofessor { O{} m m } {
  \group_begin:
    \__myreport_person_keys:nn { person } {#1}
    \__myreport_add_person:Vnnn \l__myreport_person_gender_tl { professor } {#2} {#3}
  \group_end:
}
\NewDocumentCommand \myaddassistant { O{} m m } {
  \group_begin:
    \__myreport_person_keys:nn { person } {#1}
    \__myreport_add_person:Vnnn \l__myreport_person_gender_tl { assistant } {#2} {#3}
  \group_end:
}
\NewDocumentCommand \myaddauthor { O{} m m } {
  \group_begin:
    \__myreport_person_keys:nn { author } {#1}
    \__myreport_add_person:Vnnn \l__myreport_person_gender_tl { author } {#2} {#3}
    \seq_gput_right:NV \g__myreport_author_id_seq \l__myreport_person_id_tl
  \group_end:
}
\NewDocumentCommand \myacademicyear { m } {
  \tl_gset:Nn \g__myreport_acyear_tl {#1}
}
\keys_define:nn { myreport / title } {
  underline.bool_gset:N = \g__myreport_title_underline_bool,
  underline.default:n = true,
}
\NewDocumentCommand \mytitle { O{} m } {
  \bool_gset_true:N \g__myreport_title_underline_bool
  \keys_set:nn { myreport / title } {#1}
  \tl_gset:Nn \g__myreport_title_tl {#2}
}
\NewDocumentCommand \mysubtitle { m } {
  \tl_gset:Nn \g__myreport_subtitle_tl {#1}
}
\NewDocumentCommand \myimage { O{width=1} m } {
  \tl_gset:Nn \g__myreport_image_tl { \myinclude [#1] {#2} }
}
\NewDocumentCommand \mylogo { O{height=0.035} m } {
  \tl_gset:Nn \g__myreport_logo_tl { \myinclude [#1] {#2} }
}
\NewDocumentCommand \mydate { m } {
  \tl_gset:Nn \g__myreport_date_tl {#1}
}
% PDF properties: before the first page is shipped out (where hyperref writes
% them), the title of \mytitle and the authors of \myaddauthor ("First Last",
% separated by commas) become pdftitle and pdfauthor, unless the document
% set them (hyperref={pdftitle=...} or \hypersetup).
\bool_new:N \g__myreport_pdfinfo_bool
\cs_new_protected:Npn \__myreport_pdfinfo: {
  \tl_if_empty:cT { @pdftitle } {
    \tl_if_blank:VF \g__myreport_title_tl {
      \use:e {
        \exp_not:N \hypersetup { pdftitle = { \exp_not:V \g__myreport_title_tl } }
      }
    }
  }
  \tl_if_empty:cT { @pdfauthor } {
    \seq_if_empty:NF \g__myreport_author_plain_seq {
      \use:e {
        \exp_not:N \hypersetup {
          pdfauthor = { \seq_use:Nn \g__myreport_author_plain_seq { ,~ } }
        }
      }
    }
  }
}
\AddToHook { shipout/before } [ myreport/pdfinfo ] {
  \bool_if:NF \g__myreport_pdfinfo_bool {
    \bool_gset_true:N \g__myreport_pdfinfo_bool
    \__myreport_pdfinfo:
  }
}
\DeclareHookRule { shipout/before } { myreport/pdfinfo } { before } { hyperref }
\cs_new:Npn \__myreport_role:n #1 {
  \int_compare:nNnTF { \seq_count:c { g__myreport_ #1 _seq } } = { 1 } {
    \str_if_eq:eeTF { \seq_item:cn { g__myreport_ #1 _gender_seq } { 1 } } { f } {
      \use:c { my #1 fname }
    } {
      \use:c { my #1 mname }
    }
  } {
    \seq_if_in:cnTF { g__myreport_ #1 _gender_seq } { m } {
      \use:c { my #1 mpname }
    } {
      \use:c { my #1 fpname }
    }
  }
}
\prg_new_conditional:Npnn \__myreport_if_people:n #1 { p, T , F , TF } {
  \seq_if_empty:cTF { g__myreport_ #1 _seq } {
    \prg_return_false:
  } {
    \prg_return_true:
  }
}
\cs_new_protected:Npn \__myreport_title_course: {
  \tl_if_empty:NF \g__myreport_course_tl {
    \textbf { \textsc { \g__myreport_course_tl } }
  }
  \tl_if_empty:NF \g__myreport_course_id_tl {
    \textbf { \textsc { \space [ \g__myreport_course_id_tl ] } }
  }
}
\cs_new_protected:Npn \__myreport_title_text: {
  \begin { center }
    \tl_if_empty:NF \g__myreport_title_tl {
      \bool_if:NTF \g__myreport_title_underline_bool {
        \textbf { \Huge \underline { \g__myreport_title_tl } }
      } {
        \textbf { \Huge \g__myreport_title_tl }
      }
    }
    \tl_if_empty:NF \g__myreport_subtitle_tl {
      \textbf {
        \textsc {
          \\ [ 0.015 \textheight ]
          \LARGE
          \textcolor { darkgray } { \g__myreport_subtitle_tl }
        }
      }
    }
  \end { center }
}
\cs_new_protected:Npn \__myreport_title_image: {
  \tl_if_empty:NF \g__myreport_image_tl {
    \begin { center }
      \vspace { 0.05 \textheight }
      \g__myreport_image_tl
      \vspace { 0.05 \textheight }
    \end { center }
  }
}
\cs_new_protected:Npn \__myreport_title_acyear: {
  \tl_if_empty:NF \g__myreport_acyear_tl {
    \textbf { \textsc { \myacyearname \c_colon_str \space } }
    \textsc { \g__myreport_acyear_tl }
  }
}
\cs_new_protected:Npn \__myreport_title_date: {
  \tl_if_empty:NF \g__myreport_date_tl {
    \textbf { \g__myreport_date_tl }
  }
}
% \begingroup Improve
% Make image be a certain amount of space from the page bottom instead of centered with title
\tl_new:N \l__myreport_cols_tl
\cs_new_protected:cpn { __myreport_titlepage_1: } {
  \tl_set:Nn \l__myreport_cols_tl { > { \raggedright \arraybackslash } X }
  \bool_lazy_and:nnT {
    \__myreport_if_people_p:n { professor }
  } {
    \__myreport_if_people_p:n { assistant }
  } {
    \tl_put_right:Nn \l__myreport_cols_tl { > { \centering \arraybackslash } X }
  }
  \bool_lazy_or:nnT {
    \__myreport_if_people_p:n { professor }
  } {
    \__myreport_if_people_p:n { assistant }
  } {
    \tl_put_right:Nn \l__myreport_cols_tl { > { \raggedleft \arraybackslash } X }
  }
  \exp_args:NnnV \begin { tabularx } { \textwidth } \l__myreport_cols_tl
    \__myreport_title_course:
    \__myreport_if_people:nT { professor } {
      &
      \textbf { \__myreport_role:n { professor } }
      \textbf { \c_colon_str \space }
      \seq_use:Nn \g__myreport_professor_seq { \space \& \space }
    }
    \__myreport_if_people:nT { assistant } {
      &
      \textbf { \__myreport_role:n { assistant } }
      \textbf { \c_colon_str \space }
      \seq_use:Nn \g__myreport_assistant_seq { \space \& \space }
    }
  \end { tabularx }
  \vspace { 2pt }
  \hrule height 4pt width \hsize
  \vspace { 2pt }
  \begin { tabularx } { \textwidth } { c > { \raggedleft \arraybackslash } X }
    & \__myreport_title_acyear:
  \end { tabularx }
  \vspace { 0.05 \textheight }
  \vspace* { \fill }
  \tl_if_empty:NF \g__myreport_image_tl {\vspace* { \fill }}  
  \__myreport_title_text:
  \__myreport_title_image:
  \vspace* { \fill }
  \begin { tabularx } { \textwidth } { c > { \raggedleft \arraybackslash } X }
    \tl_if_empty:NF \g__myreport_logo_tl {
      \adjustbox { valign = b } { \g__myreport_logo_tl }
    }
    &
    \__myreport_title_date:
  \end { tabularx }
  \vspace { 2pt }
  \hrule height 4pt width \hsize
  \vspace { -2pt }
  \begin { center }
    \__myreport_if_people:nT { author } {
      \textbf {
        \begin { tabular } {
          * { \seq_count:N \g__myreport_author_seq }
          { > { \centering \arraybackslash } p { \fp_eval:n { 0.8 / \seq_count:N \g__myreport_author_seq } \textwidth }}
        }
          \seq_use:Nn \g__myreport_author_seq { & } \\
          \seq_use:Nn \g__myreport_author_id_seq { & }
        \end { tabular }
      }
    }
  \end { center }
}
\cs_new_protected:cpn { __myreport_titlepage_2: } {
  \begin { tabularx } { \textwidth } { > { \raggedright \arraybackslash } X r }
    \__myreport_title_course:
    &
    \tl_if_empty:NF \g__myreport_logo_tl {
      \adjustbox { valign = t } { \g__myreport_logo_tl }
    }
  \end { tabularx }
  \vspace* { \fill }
  \tl_if_empty:NF \g__myreport_image_tl {\vspace* { \fill }}  
  \hrule height 1.5pt width \hsize
  \vspace { 8pt }
  \__myreport_title_text:
  \vspace { 16pt }
  \hrule height 1.5pt width \hsize
  \__myreport_title_image:
  \vspace* { \fill }
  \par
  \seq_clear:N \l__myreport_author_seq
  \int_step_inline:nn { \seq_count:N \g__myreport_author_seq } {
    \tl_if_blank:eTF { \seq_item:Nn \g__myreport_author_id_seq {##1} } {
      \seq_put_right:Ne \l__myreport_author_seq
        { \seq_item:Nn \g__myreport_author_seq {##1} }
    } {
      \seq_put_right:Ne \l__myreport_author_seq
        {
          \seq_item:Nn \g__myreport_author_seq {##1}
          \exp_not:N \space
          ( \seq_item:Nn \g__myreport_author_id_seq {##1} )
        }
    }
  }
  \hspace { 45pt }
  \bool_lazy_or:nnT {
    ! \seq_if_empty_p:N \g__myreport_professor_seq
  } {
    ! \seq_if_empty_p:N \g__myreport_assistant_seq
  } {
    \begin { tabular } [t] { l | l }
      \__myreport_if_people:nT { professor } {
        \textbf { \__myreport_role:n { professor } }
        & \seq_use:Nn \g__myreport_professor_seq { \\ & } \\
      }
      \__myreport_if_people:nT { assistant } {
        \textbf { \__myreport_role:n { assistant } }
        & \seq_use:Nn \g__myreport_assistant_seq { \\ & } \\
      }
    \end { tabular }
  }
  \hspace { \fill }
  \__myreport_if_people:nT { author } {
    \begin { tabular } [t] { l | l }
      \textbf { \__myreport_role:n { author } }
      & \seq_use:Nn \l__myreport_author_seq { \\ & } \\
    \end { tabular }
  }
  \hspace* { 45pt }
  \\ [ 25pt ]
  \begin { tabularx } { \textwidth } { > { \raggedright \arraybackslash } X r }
    \__myreport_title_acyear:
    &
    \__myreport_title_date:
  \end { tabularx }
}
% \mymaketitle[style=<n>, margins=title|page]: title page <n> (default 1);
% margins=title (default) uses 1cm margins on the title page, margins=page
% keeps the margins of the document.
\tl_new:N \l__myreport_maketitle_style_tl
\bool_new:N \l__myreport_maketitle_margins_bool
\keys_define:nn { myreport / maketitle } {
  style.tl_set:N = \l__myreport_maketitle_style_tl,
  margins.choice:,
  margins / title.code:n = { \bool_set_true:N \l__myreport_maketitle_margins_bool },
  margins / page.code:n = { \bool_set_false:N \l__myreport_maketitle_margins_bool },
}
\NewDocumentCommand \mymaketitle { O{} } {
  \tl_set:Nn \l__myreport_maketitle_style_tl { 1 }
  \bool_set_true:N \l__myreport_maketitle_margins_bool
  \keys_set:nn { myreport / maketitle } {#1}
  \__myreport_region:n { front }
  \hypersetup { pageanchor = false }
  \bool_if:NT \l__myreport_maketitle_margins_bool { \newgeometry { margin = 1cm } }
  \cs_if_exist:cT { __myreport_titlepage_ \l__myreport_maketitle_style_tl : } {
    \begin { titlepage }
      \setlength { \parindent } { 0cm }
      \UseHook { myreport/titlepage/before }
      \use:c { __myreport_titlepage_ \l__myreport_maketitle_style_tl : }
      \UseHook { myreport/titlepage/after }
    \end { titlepage }
    % The title page counts as the first page of the front matter (i), but
    % shows no number.
    \setcounter { page } { 2 }
  }
  \bool_if:NT \l__myreport_maketitle_margins_bool { \restoregeometry }
  \hypersetup { pageanchor = true }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% SECTIONING %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \mypart(*)[name=<word>, number=<n>, label=<label>, short=<TOC text>]{<title>}     %
% \mychapter(*), \mysection(*), \mysubsection(*), \mysubsubsection(*)               %
%     [number=<n>, label=<label>, short=<TOC text>]{<title>}                        %
% *: unnumbered and not in the TOC. Labels: part:, chap:, sec:, subsec:,            %
% subsubsec: (ann:<prefix>: in an annex). Inside a myannex environment the          %
% parts are named \myannexname and the pages are numbered A-1, A-2, ...            %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tl_new:N \l__myreport_section_number_tl
\tl_new:N \l__myreport_section_label_tl
\tl_new:N \l__myreport_section_name_tl
\tl_new:N \l__myreport_section_givenname_tl
\tl_new:N \l__myreport_section_numtext_tl
\tl_new:N \l__myreport_section_fulllabel_tl
\bool_new:N \l__myreport_section_number_bool
\bool_new:N \l__myreport_section_label_bool
\bool_new:N \l__myreport_section_name_bool
\keys_define:nn { myreport / section } {
  number.code:n = {
    \bool_set_true:N \l__myreport_section_number_bool
    \tl_set:Nn \l__myreport_section_number_tl {#1}
  },
  label.code:n = {
    \bool_set_true:N \l__myreport_section_label_bool
    \tl_set:Nn \l__myreport_section_label_tl {#1}
  },
  short.code:n = {
    \bool_set_true:N \l__myreport_section_short_bool
    \tl_set:Nn \l__myreport_section_short_tl {#1}
  },
}
\bool_new:N \l__myreport_section_short_bool
\tl_new:N \l__myreport_section_short_tl
\keys_define:nn { myreport / part } {
  number.meta:nn = { myreport / section } { number = {#1} },
  label.meta:nn = { myreport / section } { label = {#1} },
  short.meta:nn = { myreport / section } { short = {#1} },
  name.code:n = {
    \bool_set_true:N \l__myreport_section_name_bool
    \tl_set:Nn \l__myreport_section_givenname_tl {#1}
  },
}
\prop_const_from_keyval:Nn \c__myreport_label_prefix_prop {
  part = part,
  chapter = chap,
  section = sec,
  subsection = subsec,
  subsubsection = subsubsec,
}
\cs_new_protected:Npn \__myreport_section:nnnn #1#2#3#4 {
  \bool_set_false:N \l__myreport_section_number_bool
  \bool_set_false:N \l__myreport_section_label_bool
  \bool_set_false:N \l__myreport_section_name_bool
  \bool_set_false:N \l__myreport_section_short_bool
  \str_if_eq:nnTF {#1} { part } {
    \keys_set:nn { myreport / part } {#4}
  } {
    \keys_set:nn { myreport / section } {#4}
  }
  \mypackage_register_level:n {#1}
  \__myreport_main_pagenumbering:
  \bool_if:NTF \l_mypackage_annex_bool {
    \tl_set:Nn \l__myreport_section_name_tl { \myannexname }
  } {
    \tl_set:Nn \l__myreport_section_name_tl { \mypartname }
  }
  \bool_if:NT \l__myreport_section_name_bool {
    \tl_set_eq:NN \l__myreport_section_name_tl \l__myreport_section_givenname_tl
  }
  \IfBooleanTF {#2} {
    \__myreport_heading_any:nnn {#1} { } {#3}
  } {
    % A forced number is stepped to as well, so that the counters reset by
    % this level (lower levels, numbered objects) restart.
    \bool_if:NT \l__myreport_section_number_bool {
      \setcounter { my #1 } { \int_eval:n { \l__myreport_section_number_tl - 1 } }
    }
    \stepcounter { my #1 }
    \__myreport_section_numtext:n {#1}
    \__myreport_heading_any:nVn {#1} \l__myreport_section_numtext_tl {#3}
    \__myreport_annex_start:n {#1}
  }
  \mypackage_anchor:n { my #1 }
  \bool_if:NT \l__myreport_section_label_bool {
    \tl_set:Ne \l__myreport_section_fulllabel_tl {
      \bool_if:NT \l_mypackage_annex_bool { ann \c_colon_str }
      \prop_item:Nn \c__myreport_label_prefix_prop {#1}
      \c_colon_str
      \exp_not:V \l__myreport_section_label_tl
    }
    \mypackage_label:nV { my #1 } \l__myreport_section_fulllabel_tl
  }
  \IfBooleanF {#2} {
    \__myreport_section_numtext:n {#1}
    \bool_if:NF \l__myreport_section_short_bool {
      \tl_set:Nn \l__myreport_section_short_tl {#3}
    }
    \mypackage_add_to_toc:nn {#1} {
      \use:c { my #1 box } [l] { \l__myreport_section_numtext_tl }
      \hspace { 1em } \l__myreport_section_short_tl
    }
  }
}
\cs_new_protected:Npn \__myreport_section_numtext:n #1 {
  \str_if_eq:nnTF {#1} { part } {
    \tl_set:Ne \l__myreport_section_numtext_tl {
      \exp_not:V \l__myreport_section_name_tl \exp_not:N \space \exp_not:N \themypart
    }
  } {
    \tl_set:Nn \l__myreport_section_numtext_tl { \use:c { themy #1 } }
  }
}
\NewDocumentCommand \mypart { s O{} m } {
  \__myreport_section:nnnn { part } {#1} {#3} {#2}
}
\NewDocumentCommand \mychapter { s O{} m } {
  \__myreport_section:nnnn { chapter } {#1} {#3} {#2}
}
\NewDocumentCommand \mysection { s O{} m } {
  \__myreport_section:nnnn { section } {#1} {#3} {#2}
}
\NewDocumentCommand \mysubsection { s O{} m } {
  \__myreport_section:nnnn { subsection } {#1} {#3} {#2}
}
\NewDocumentCommand \mysubsubsection { s O{} m } {
  \__myreport_section:nnnn { subsubsection } {#1} {#3} {#2}
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% FRONT MATTER %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \myabstract(*) abstract (front matter pages i, ii, ...), label abst               %
% \myintroduction(*) unnumbered introduction, at the highest level used, starts     %
%     the arabic page numbering; label intro                                        %
% (the labels abst and intro are given at the first use only)                       %
% \mytableofcontents(*) label toc                                                   %
% \mylistoffigures(*), \mylistoftables(*), \mylistofprograms(*),                    %
% \mylistofequations(*) labels lof, lot, lop, loe (first use only)                  %
% *: no line in the table of contents.                                              %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\cs_new_protected:Npn \__myreport_front_pagenumbering: {
  \__myreport_region:n { front }
}
% \__myreport_front_label:nn {<anchor>} {<label>}: the anchor, and the fixed label
% at the first use only (a second abstract or introduction is not labelled).
\cs_new_protected:Npn \__myreport_front_label:nn #1#2 {
  \mypackage_anchor_name:n {#1}
  \bool_if:cF { g__myreport_ #2 _label_bool } {
    \mypackage_label_name:nn {#1} {#2}
    \bool_gset_true:c { g__myreport_ #2 _label_bool }
  }
}
\cs_generate_variant:Nn \__myreport_front_label:nn { ne }
\clist_map_inline:nn { abst , intro , toc , lof , lot , lop , loe , bib } {
  \bool_new:c { g__myreport_ #1 _label_bool }
}
\NewDocumentCommand \myabstract { s } {
  \__myreport_front_pagenumbering:
  \__myreport_front_heading:n { \myabstractname }
  \__myreport_front_label:nn { myabstract } { abst }
  \IfBooleanF {#1} {
    \mypackage_add_to_toc:en { \mypackage_highest_level: } { \myabstractname }
  }
}
\NewDocumentCommand \myintroduction { s } {
  \__myreport_region:n { main }
  \__myreport_heading_any:enn { \mypackage_highest_level: } { } { \myintroductionname }
  \__myreport_front_label:nn { myintroduction } { intro }
  \IfBooleanF {#1} {
    \mypackage_add_to_toc:en { \mypackage_highest_level: } { \myintroductionname }
  }
}
\prop_const_from_keyval:Nn \c__myreport_listof_names_prop {
  mycontents = mytoc,
  mylistfigure = mylof,
  mylisttable = mylot,
  mylistprogram = mylop,
  mylistequation = myloe
}
\prop_const_from_keyval:Nn \c__myreport_listof_extensions_prop {
  mytoc = toc,
  mylof = lof,
  mylot = lot,
  mylop = lop,
  myloe = loe
}
\cs_new_protected:Npn \__myreport_listof:nn #1#2 {
  \group_begin:
    \clearpage
    \cs_set_eq:NN \\ \space
    \__myreport_front_pagenumbering:
    \__myreport_front_heading:n { \use:c { #2 name } }
    \__myreport_front_label:ne {#2} { \prop_item:Ne \c__myreport_listof_extensions_prop { \prop_item:Nn \c__myreport_listof_names_prop {#2} } }
    \addvspace { 20pt }
    \@starttoc {\prop_item:Nn \c__myreport_listof_names_prop {#2}}
    \IfBooleanF {#1} {
      \mypackage_add_to_toc:ee { \mypackage_highest_level: } { \exp_not:c { #2 name } }
    }
  \group_end:
  \clearpage
}
\NewDocumentCommand \mytableofcontents { s } {
  \__myreport_listof:nn {#1} { mycontents }
}
\NewDocumentCommand \mylistoffigures { s } {
  \__myreport_listof:nn {#1} { mylistfigure }
}
\NewDocumentCommand \mylistoftables { s } {
  \__myreport_listof:nn {#1} { mylisttable }
}
\NewDocumentCommand \mylistofprograms { s } {
  \__myreport_listof:nn {#1} { mylistprogram }
}
\NewDocumentCommand \mylistofequations { s } {
  \__myreport_listof:nn {#1} { mylistequation }
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% TABLE OF CONTENTS LINES %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \l@my<level>(*){<text>}{<page>}: a line of the TOC, indented by 1em for each      %
% level used above it (* : no indent, no extra space). Lines of the lists           %
% (\l@myfigure, ...) are unindented section lines "<Word> <number> <text>".         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\dim_new:N \l__myreport_toc_indent_dim
\cs_new_protected:Npn \__myreport_toc_line:nnnnnnn #1#2#3#4#5#6#7 {
  \group_begin:
    \dim_zero:N \l__myreport_toc_indent_dim
    \IfBooleanF {#1} {
      \clist_map_inline:Nn \c_mypackage_levels_clist {
        \str_if_eq:nnT {##1} {#4} { \clist_map_break: }
        \mypackage_if_level_used:nT {##1} {
          \dim_add:Nn \l__myreport_toc_indent_dim { 1em }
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
      \hspace { \l__myreport_toc_indent_dim }
      \hangindent = \l__myreport_toc_indent_dim
      \hangafter = 1
      #2
      \nobreak
      \leavevmode
      \bool_lazy_or:nnTF {
        \str_if_eq_p:nn {#7} { always }
      } {
        \mypackage_if_above_used_p:n {#4}
      } {
        \mypackage_dotfill:
      } {
        \hfill
      }
      \nobreak
      #3
    }
    \par
  \group_end:
}
\NewDocumentCommand \l@mypart { s m m } {
  \__myreport_toc_line:nnnnnnn {#1} {#2} {#3} { part } { \bfseries \large } { 20pt } { above }
}
\NewDocumentCommand \l@mychapter { s m m } {
  \__myreport_toc_line:nnnnnnn {#1} {#2} {#3} { chapter } { \bfseries \normalsize } { 10pt } { above }
}
\NewDocumentCommand \l@mysection { s m m } {
  \__myreport_toc_line:nnnnnnn {#1} {#2} {#3} { section } { \normalsize } { } { above }
}
\NewDocumentCommand \l@mysubsection { s m m } {
  \__myreport_toc_line:nnnnnnn {#1} {#2} {#3} { subsection } { \normalsize } { } { always }
}
\NewDocumentCommand \l@mysubsubsection { s m m } {
  \__myreport_toc_line:nnnnnnn {#1} {#2} {#3} { subsubsection } { \normalsize } { } { always }
}
\NewDocumentCommand \l@myfigure { m m } {
  \l@mysection* { \myfigurename \space #1 } {#2}
}
\NewDocumentCommand \l@mytable { m m } {
  \l@mysection* { \mytablename \space #1 } {#2}
}
\NewDocumentCommand \l@myequation { m m } {
  \l@mysection* { \myequationname \space #1 } {#2}
}
\NewDocumentCommand \l@myprogram { m m } {
  \l@mysection* { \myprogramname \space #1 } {#2}
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%% BIBLIOGRAPHY %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \mybibliography(*): the bibliography (label bib) at the front-matter level        %
% (part, chapter or section), the entries of no category first, then one            %
% heading per category of mypackage, one level below. *: no TOC lines.              %
% Biblatex headings myreport/<level> (unnumbered) and myreport/<level>/toc          %
% (unnumbered, with a TOC line).                                                    %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \__myreport_bib_heading:nnn {<level>} {<in TOC: true/false>} {<title>}
\cs_new_protected:Npn \__myreport_bib_heading:nnn #1#2#3 {
  \__myreport_heading_any:nnn {#1} { } {#3}
  \mypackage_anchor_name:n {#3}
  \bool_if:nT {#2} { \mypackage_add_to_toc:nn {#1} {#3} }
  \markboth {#3} {#3}
}
\cs_generate_variant:Nn \__myreport_bib_heading:nnn { V }
\clist_map_inline:Nn \c_mypackage_levels_clist {
  \defbibheading { myreport / #1 } [ \mybibname ] {
    \__myreport_bib_heading:nnn {#1} { \c_false_bool } {##1}
  }
  \defbibheading { myreport / #1 / toc } [ \mybibname ] {
    \__myreport_bib_heading:nnn {#1} { \c_true_bool } {##1}
  }
}
\tl_new:N \l__myreport_bib_level_tl
\tl_new:N \l__myreport_bib_toc_tl
\NewDocumentCommand \mybibliography { s } {
  \bool_set_true:N \l_mypackage_bibliography_bool
  \clearpage
  \__myreport_region:n { bib }
  \UseHook { myreport/bibliography/before }
  \__myreport_front_label:nn { mybib } { bib }
  \tl_set:Ne \l__myreport_bib_level_tl { \__myreport_front_level: }
  \IfBooleanTF {#1} {
    \tl_clear:N \l__myreport_bib_toc_tl
    \__myreport_bib_heading:Vnn \l__myreport_bib_level_tl { \c_false_bool } { \mybibname }
  } {
    \tl_set:Nn \l__myreport_bib_toc_tl { / toc }
    \__myreport_bib_heading:Vnn \l__myreport_bib_level_tl { \c_true_bool } { \mybibname }
  }
  \printbibliography [ heading = none , filter = mypackage/none ]
  \seq_map_inline:Nn \g_mypackage_bib_categories_seq {
    \use:e {
      \exp_not:N \printbibliography [
        heading = myreport / \mypackage_index_level:e { \int_eval:n { \mypackage_level_index:V { \l__myreport_bib_level_tl } + 1} } \l__myreport_bib_toc_tl,
        filter = mypackage / ##1,
        title = { \mypackage_bib_category_name:n {##1} },
      ]
    }
  }
  \UseHook { myreport/bibliography/after }
  \bool_set_false:N \l_mypackage_bibliography_bool
}
\ExplSyntaxOff
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
