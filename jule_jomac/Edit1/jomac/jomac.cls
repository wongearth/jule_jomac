%JoMac LaTeX template
\def\update{2018/03/20 v1.0}

\newcommand{\journalclass}{jomac.cls}
\newcommand{\journalclassshort}{jomac}

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{jomac}[\update\ \journalclass]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions
\LoadClass{article}

%% PACKAGES
\RequirePackage{times} 
\RequirePackage{graphicx} 
\RequirePackage{latexsym,ifthen,rotating,calc,textcase,booktabs,color,endnotes}
\RequirePackage{amsfonts,amssymb,amsbsy,amsmath,amsthm}
\RequirePackage[errorshow]{tracefnt}
\RequirePackage{titlesec}
\RequirePackage{hhline} %table mixed contour
\RequirePackage{geometry} %page size
\RequirePackage[bottom]{footmisc} %bottom side footnote
\RequirePackage[alwaysadjust,flushleft]{paralist} %editing list parametes
\RequirePackage{fancyhdr} %editing header footer
\RequirePackage{caption} %editing captions


\graphicspath{ {figures/}}

\geometry{papersize={210mm,297mm}, left=17.5mm, right=17.5mm, columnsep=5mm, top=36mm, bottom=32mm, headsep=17.5mm, footskip=12mm, centering}
\pagestyle{fancy}
\twocolumn

%% FORMAT PARAMETERS
\hyphenpenalty=1000
\pretolerance=8000
\tolerance=9500
\hbadness=20000
\displaywidowpenalty=0
\clubpenalty=10000
\widowpenalty=10000
\lefthyphenmin=3
\righthyphenmin=3
\brokenpenalty=10000


%% FONT SIZES
\renewcommand{\large}{\fontsize{10}{10}\selectfont}
\newcommand{\titlesize}{\fontsize{16}{16}\selectfont}
\newcommand{\journal}{\fontsize{8}{8}\selectfont}

% JOURNAL HEADER
\fancyhead{}
\renewcommand{\footrulewidth}{0pt}
\fancyhead[R]{\rm\journal{ISSN 1590-8844}\rm\journal\textbf{\\International Journal of Mechanics and Control, Vol. XX, No. XX, 20XX}}

% FOOTER
\fancyfoot{}
\renewcommand{\headrulewidth}{0pt}
\fancyfoot[C]{\thepage}

%% AFFILIATION
\def\affiliation#1{\gdef\@affiliation{#1}}
\let\@affiliation\@empty
\def\affilnum#1{${}^{\text{{#1}}}$}% affiliation macro

% ABSTRACT
\def\abstract#1{%
\gdef\@abstract{\linespread{1.2}\selectfont\begin{minipage}[c]{\textwidth-40mm}{\begin{center}
  ABSTRACT
  \end{center}\vspace{10pt}#1}\end{minipage}}}
\let\@abstract\@empty

%% KEYWORDS
\def\keywords#1{%
  \gdef\@keywords{\begin{minipage}[c]{\textwidth-40mm}{\begin{center}
  Keywords: #1
  \end{center}}\end{minipage}}}
\let\@keywords\@empty

%% TITLE SECTION
\renewcommand\maketitle{\par\twocolumn [\@maketitle] \label{FirstPage}\@corrauth}
\def\@maketitle{%
\begin{center}\rm%
\vskip 6pt%
{\center\titlesize{\@title}\par}%
\vskip 24pt%
{\large{{\@author}}}
\vskip 18pt%
{\large{{\@affiliation}}}
\vskip 30pt%
{\noindent\large\@abstract\par}
\vskip 6pt
{\noindent\large\@keywords\par}
\vskip 36pt
\end{center}
}

%% CONTACT AUTHORS FOOTNOTE
\def\footnoterule{\kern 5\p@
  \noindent\rule{\columnwidth}{1.5pt}
  \vspace{-3mm}}
\renewcommand{\thefootnote}{\fnsymbol{footnote}}
\long\def\@makefntext#1{\noindent{$\m@th^{\@thefnmark}$}#1\\\\}
\def\corrauth#1{\gdef\@corrauth{%
\footnotetext[0]{\rm\large\linespread{1.2}\selectfont #1}}}
\let\@corrauth\@empty

%% SECTIONING
% section
\renewcommand{\section}{\@startsection{section}{1}{\z@}{17pt}{6pt\setlength{\parindent}{0pt}}{\rm\large\raggedright}}

% subsection
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}{12pt}{0.1pt\setlength{\parindent}{0pt}}{\rm\large\raggedright}}

% subsubsection
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{\z@}{6pt}{0.1pt\setlength{\parindent}{0pt}}{\rm\large\raggedright}}

% paragraph
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}{6pt}{0.1pt\setlength{\parindent}{0pt}}{\rm\large\raggedright}}

%% LISTS
  \let\itemize\compactitem
  \let\enditemize\endcompactitem
  \let\enumerate\compactenum
  \let\endenumerate\endcompactenum
  \let\description\compactdesc
  \let\enddescription\endcompactdesc
  \pltopsep=0pt
  \plitemsep=0pt
  \plparsep=0pt
%   \setdefaultleftmargin{0em}{2.2em}{1.87em}{1.7em}{1.2em}{0.8em}
  
% unordered list symbols
\renewcommand{\labelitemi}{$\bullet$}
\renewcommand{\labelitemii}{$\bullet$}
\renewcommand{\labelitemiii}{$\bullet$}
\renewcommand{\labelitemiv}{$\bullet$}

% ordered list symbols
\renewcommand{\labelenumi}{\arabic{enumi}.}
\renewcommand{\labelenumii}{\arabic{enumii}.}
\renewcommand{\labelenumiii}{\arabic{enumiii}.}
\renewcommand{\labelenumiv}{\arabic{enumiv}.}

%% EQUATIONS
\mathindent=0pt
%% CAPTIONS
% figures
\DeclareCaptionLabelSeparator{jomacfig}{  }
\captionsetup[figure]{font=large,labelfont={rm,rm}, textfont=rm, labelsep=jomacfig, justification=centering, singlelinecheck=false}

% tables
\DeclareCaptionLabelSeparator{jomactab}{ - }
\renewcommand{\thetable}{\Roman{table}}
\captionsetup[table]{position=above,labelsep=jomactab, font=large, labelfont={rm,rm}, justification=centering,textfont=rm, skip=2pt,singlelinecheck=false}

%% REFERENCES
\renewcommand\refname{REFERENCES}
\let\OLDthebibliography\thebibliography
\renewcommand\thebibliography[1]{%
  \OLDthebibliography{#1}
  \setlength{\parskip}{0pt}
  \setlength{\itemsep}{0pt}  
}