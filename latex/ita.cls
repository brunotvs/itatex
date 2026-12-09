%% ==============================================================================
% This is the new ITA LateX class - classe de documento com padrões do ITA
% written by
%              Bruno Thiago Rego Valeriano Silva - brunothiagorvs@gmail.com
%                  For suggestions and questions -  https://github.com/brunotvs/itatex.git
%
% inspired by the work of:
%              Fábio Fagundes Silveira           -  ffs [at] ita [dot] br
%              Benedito C. O. Maciel             -  bcmaciel [at] ita [dot] br
%              Giovani Volnei Meinertz           -  giovani [at] ita [dot] br
%              Hudson Alberto Bode               -  bode [at] ita [dot]br
%              P. I. Braga de Queiroz            -  pi [at] ita [dot] br
%              Jorge A. B. Gripp                 -  gripp [at] ita [dot] br
%              Juliano Monte-Mor                 -  jamontemor [at] yahoo [dot] com [dot] br
%              Tarcisio A. B. Gripp              -  tarcisio.gripp [at] gmail [dot] com
%
% last updated: 
%        $Id: ita.cls 2019-10-07$
%        $HeadURL: http://www.apgita.org.br/apgita/teses-e-latex.php $
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%%   http://www.latex-project.org/lppl.txt
%% and version 1.3 or later is part of all distributions of LaTeX
%% version 2005/12/01 or later.
%%
%% This work has the LPPL maintenance status `maintained'.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ita}[2019/10/07 ITA class for scientific documents]

\newcommand{\@program@area}[1]{%
	\@workprogram%
	\if\@workarea\empty%
		\relax
	\else
		#1\@fieldof%
	\fi
}%

\newcommand{\ita@pagelimit}{9999}
\newcommand{\DocumentType}{\relax}
\newcommand{\AuthorGender}{\relax}
\newcommand{\CoverType}{\relax}
\newcommand{\ClassificationType}{\relax}
\newcounter{whileloop} \setcounter{whileloop}{0}
\newcommand{\@i}{whileloop}

\newcommand{\setpagelimit}[1]{\renewcommand{\ita@pagelimit}{#1}}
\newcommand{\@presentedas}{\worklevel}

\def\documenttype@tg{tg}
\def\covertype@tg{tg}
\def\classificationtype@tg{TC}

\def\documenttype@msc{msc}
\def\covertype@msc{thesis}
\def\classificationtype@msc{DM}

\def\documenttype@dsc{dsc}
\def\covertype@dsc{thesis}
\def\classificationtype@dsc{TD}

\def\documenttype@msp{msp}
\def\covertype@msp{thesis}
\def\classificationtype@msp{DM}

\def\documenttype@esp{esp}
\def\covertype@esp{tcc}
\def\classificationtype@esp{TC}

\newcommand{\WorkType}[1]{
	\edef\DocumentType{\@nameuse{documenttype@#1}}%
	\edef\CoverType{\@nameuse{covertype@#1}}%
	\edef\ClassificationType{\@nameuse{classificationtype@#1}}
}

\newif\if@qualifying \@qualifyingfalse
\newcommand{\qualifying}{
	\@qualifyingtrue
	\renewcommand{\CoverType}{quali}
}

\DeclareOption{tg}{%
	\WorkType{tg}
}

\DeclareOption{esp}{%
	\WorkType{esp}
}

\DeclareOption{msc}{%
	\WorkType{msc}
}

\DeclareOption{dsc}{%
	\WorkType{dsc}
}

\DeclareOption{msp}{%
	\WorkType{msp}
}

\DeclareOption{quali}{%
	\@qualifyingtrue
	\renewcommand{\CoverType}{quali}
}

\newcommand{\DefineSecrecyLevels}{
	\def\itatex@secrecylevel@ostensive{~\ ~}
	\def\itatex@secrecylevel@reserved{~\ ~}
	\def\itatex@secrecylevel@secret{~\ ~}
}
\DefineSecrecyLevels

\newcommand{\SecrecyLevel}[1]{
	\DefineSecrecyLevels
	\@ifundefined{itatex@secrecylevel@#1}{\ClassError{ita}{There is no secrecy level ``#1''. Use one of ``ostensive'', ``reserved'', or ``secret''}{Check available secrecy levels}}{}
	\@namedef{itatex@secrecylevel@#1}{~X~}
}

\DeclareOption{ostensive}{%
	\DefineSecrecyLevels
	\SecrecyLevel{ostensive}
}
\DeclareOption{reserved}{%
	\DefineSecrecyLevels
	\SecrecyLevel{reserved}
}
\DeclareOption{secret}{%
	\DefineSecrecyLevels
	\SecrecyLevel{secret}
}

\DeclareOption*{%
	\PassOptionsToClass{\CurrentOption}{book}
}

\ExecuteOptions{msc,ostensive}
\ProcessOptions\relax

\LoadClass[a4paper,12pt]{book}

\PassOptionsToPackage{brazilian}{babel}
\PassOptionsToPackage{portuges}{datetime2}

\RequirePackage{array}
\RequirePackage{bookmark}
\RequirePackage{calc}
\RequirePackage{caption}
\RequirePackage{emptypage}
\RequirePackage{etoolbox}
\RequirePackage{fancyhdr}
\RequirePackage{float}
\RequirePackage{ifthen}
\RequirePackage{mfirstuc}
\RequirePackage{setspace}
\RequirePackage{tikzpagenodes}
\RequirePackage{tikz}
\RequirePackage{xparse}


\hypersetup{hidelinks}

\DeclareCaptionListFormat{format}{#1~#2~--}
\captionsetup{listformat=format,margin=10pt,labelfont=normal,labelsep=endash,textformat=period}

\floatstyle{plain}
\restylefloat{figure}
\DeclareCaptionListFormat{figure}{\figurename~#2~--}
\captionsetup[figure]{listformat=figure}

\floatstyle{plaintop}
\restylefloat{table}
\DeclareCaptionListFormat{table}{\tablename~#2~--}
\captionsetup[table]{listformat=table}

\floatstyle{plaintop}
\newfloat{frame}{htpb}{lofr}[chapter]
\floatname{frame}{Frame}
\DeclareCaptionListFormat{frame}{\framename~#2~--}
\captionsetup[frame]{listformat=frame}

\floatstyle{plaintop}
\newfloat{listing}{htbp}{lolt}[chapter]
\floatname{listing}{Listing}
\DeclareCaptionListFormat{listing}{\listingname~#2~--}
\captionsetup[listing]{listformat=listing}

\floatstyle{plaintop}
\newfloat{algorithm}{htbp}{loalg}[chapter]
\floatname{algorithm}{Algorithm}
\DeclareCaptionListFormat{algorithm}{\algorithmname~#2~--}
\captionsetup[algorithm]{listformat=algorithm}

\def\listoffigures{\listof{figure}{\listfigurename}}
\def\listoftables{\listof{table}{\listtablename}}
\def\listofframes{\listof{frame}{\listframename}}
\def\listoflistings{\listof{listing}{\listlistingname}}
\def\listofalgorithms{\listof{algorithm}{\listalgorithmname}}


\fancypagestyle{plain}{
	\fancyhf{}
	\renewcommand{\headrulewidth}{0pt}
	\ifthenelse{\boolean{@twoside}}{%
		\fancyhead[RO, LE]{\thepage}
		\fancyhead[LO, RE]{\empty}

	}{%
		\fancyhead[L]{\empty}
		\fancyhead[R]{\thepage}
	}
}


% Set page lengths (margins, headers, footers etc.)

\onehalfspacing

\newlength{\vpadding}
\newlength{\bottomheight}

\setlength\hoffset{-1in}
\setlength\voffset{-1in}

\setlength\evensidemargin{2cm}%
\setlength\oddsidemargin{3cm}%


\setlength\textwidth{\paperwidth-\evensidemargin-\oddsidemargin}

\setlength\vpadding{1ex}

\setlength\topmargin{0cm}

\setlength\bottomheight{2cm}

\setlength\headheight{3cm-2\vpadding}
\setlength\headsep{2\vpadding}
\setlength\textheight{\paperheight-\topmargin-\headheight-\headsep-\bottomheight}

\setlength\footskip{\bottomheight-1cm}
\setlength{\parindent}{3.5em}
\setlength{\parskip}{1ex}


\InputIfFileExists{programs/default.def}{}{}

\InputIfFileExists{coverpages/cip.tex}{}{}
\InputIfFileExists{coverpages/register.tex}{}{}

\InputIfFileExists{helpers/macros.tex}{}{}
\InputIfFileExists{helpers/envs.tex}{}{}
\InputIfFileExists{helpers/controls.tex}{}{}
\InputIfFileExists{helpers/sections.tex}{}{}

\renewcommand{\footnote}{
	\ClassError{ITA}{No footnote allowed}{Remove footnote}
}

\def\pagenumbering#1{%
	\gdef\thepage{\csname @#1\endcsname
		\c@page}%
}

\setcounter{secnumdepth}{5}

\newcommand{\author@a}{\empty}
\newcommand{\defauthor@a}{%
	\ifthenelse{\equal{\AuthorGender}{he}}%
	{%
		\ifthenelse{\equal{\thec@author}{1}}
		{%
			\renewcommand{\author@a}{\author@m@s}%
		}{%
			\renewcommand{\author@a}{\author@m@p}%
		}
	}{%
		\ifthenelse{\equal{\thec@author}{1}}
		{%
			\renewcommand{\author@a}{\author@f@s}%
		}{%
			\renewcommand{\author@a}{\author@f@p}%
		}
	}
}

\def\defa@o{%
	\ifdefstring{\AuthorGender}{he}{%
		\ifnum\value{c@author}=1 \def\a@o{\a@o@m@s}\else \def\a@o{\a@o@m@p}\fi
	}{%
		\ifnum\value{c@author}=1 \def\a@o{\a@o@f@s}\else \def\a@o{\a@o@f@p}\fi
	}%
}%
%

\renewcommand{\author}[4][\empty]{%
	\ifthenelse{\( \equal{#2}{he} \OR \equal{#2}{she} \)}{
		\relax
	}{
		\ClassError{ita}{First argument must be 'he' or 'she', was #2 instead}{}
	}

	\ifthenelse{\equal{\AuthorGender}{he}}{
		\renewcommand{\AuthorGender}{he}
	}{
		\renewcommand{\AuthorGender}{#2}
	}

	\def\author@name{#3~#4}
	\gdef\@author{%
		\ifthenelse{\equal{#1}{\empty}}{}{%
			#1~%
		}%
		#3~#4
	}%
	\@addauthor{#1}{#3}{#4}%
}

\newcounter{c@author} \setcounter{c@author}{0}
\newcommand{\@addauthor}[3]{%
	\stepcounter{c@author}
	\expandafter\def\csname @author\Roman{c@author}\endcsname{%
		\ifthenelse{\equal{#1}{\empty}}{}{%
			#1~%
		}%
		#2~#3
	}%
	\expandafter\def\csname author\Roman{c@author}@name\endcsname{%
		#2~#3%
	}%
	\expandafter\def\csname author\Roman{c@author}@first\endcsname{%
		#2%
	}%
	\expandafter\def\csname author\Roman{c@author}@last\endcsname{%
		#3%
	}%
}

\newcommand{\@authors}{%
	\setcounter{\@i}{0}%
	\whiledo{\value{\@i}<\value{c@author}}{%
		\ifthenelse{\value{\@i}<\value{c@author}\and\value{\@i}>0}{, }{}%
		\stepcounter{\@i}%        
		\csname author\Roman{\@i}@name\endcsname%        
	}%
}

\newcommand{\@Authors}{%
	\setcounter{\@i}{0}%
	\whiledo{\value{\@i}<\value{c@author}}{%
		\stepcounter{\@i}%        
		\csname @author\Roman{\@i}\endcsname\par%        
	}%
}


\newcommand{\address}[1]{%
	\renewcommand{\@address}{#1}%
	\@addaddress{#1}
}

\newcounter{c@streetaddress} \setcounter{c@streetaddress}{0}
\newcommand{\streetaddress}[3]{
	\stepcounter{c@streetaddress}%
	\expandafter\def\csname @streetaddress@type\Roman{c@streetaddress}\endcsname{#1}%
	\expandafter\def\csname @streetaddress@name\Roman{c@streetaddress}\endcsname{#2}%
	\expandafter\def\csname @streetaddress@number\Roman{c@streetaddress}\endcsname{#3}%
}

\newcounter{c@addresscomplement} \setcounter{c@addresscomplement}{0}
\newcommand{\addresscomplement}[2]{
	\stepcounter{c@addresscomplement}%
	\expandafter\def\csname @addresscomplement@type\Roman{c@addresscomplement}\endcsname{#1}%
	\expandafter\def\csname @addresscomplement@number\Roman{c@addresscomplement}\endcsname{#2}%
}

\newcounter{c@addressdistrict} \setcounter{c@addressdistrict}{0}
\newcommand{\addressdistrict}[1]{
	\stepcounter{c@addressdistrict}%
	\expandafter\def\csname @addressdistrict@name\Roman{c@addressdistrict}\endcsname{#1}%
}

\newcounter{c@addresscity} \setcounter{c@addresscity}{0}
\newcommand{\addresscity}[1]{
	\stepcounter{c@addresscity}%
	\expandafter\def\csname @addresscity@name\Roman{c@addresscity}\endcsname{#1}%
}

\newcounter{c@addressstate} \setcounter{c@addressstate}{0}
\newcommand{\addressstate}[2]{
	\stepcounter{c@addressstate}%
	\expandafter\def\csname @addressstate@name\Roman{c@addressstate}\endcsname{#1}%
	\expandafter\def\csname @addressstate@acronym\Roman{c@addressstate}\endcsname{#2}%
}

\newcounter{c@addresscode} \setcounter{c@addresscode}{0}
\newcommand{\addresscode}[1]{
	\stepcounter{c@addresscode}%
	\expandafter\def\csname @addresscode\Roman{c@addresscode}\endcsname{#1}%
}

\newcommand{\@address}{\@empty}

\newcounter{c@address} \setcounter{c@address}{0}
\newcommand{\@addaddress}[1]{%
	\stepcounter{c@address}%
	\expandafter\def\csname @address\Roman{c@address}\endcsname{#1}%
}


\newcommand{\authors@ref@n}{0}
\newcommand{\authors@ref}{%
	\setcounter{\@i}{\authors@ref@n}%
	\whiledo{\value{\@i}<\value{c@author}}{%
		\ifthenelse{\value{\@i}<\value{c@author}\and\value{\@i}>0}{; }{}%
		\stepcounter{\@i}%
		\MakeUppercase{\csname author\Roman{\@i}@last\endcsname}, %        
		\csname author\Roman{\@i}@first\endcsname{}%        
	}%
}

\newcounter{c@cip} \setcounter{c@cip}{1}
\newcommand{\cip@authors}{%
	\setcounter{\@i}{1}%
	\whiledo{\value{\@i}<\value{c@author}}{%
		\stepcounter{\@i}%
		\Roman{c@cip}.~%
		\csname author\Roman{\@i}@name\endcsname. %        
		\stepcounter{c@cip}%
	}%
}

\newcommand{\author@last}{\TheLastWord{\author@name}}
\newcommand{\author@first}{\RemoveTheLastWord{\author@name}}

\newcommand{\@CDU}{\empty}
\newcommand{\CDU}[1]{\renewcommand{\@CDU}{CDU~#1}}

\newcommand{\@sep}{&}

% \subscriber{f or m [gender]}{prof or blank}{d or m [title]}
%           {name}{adv or coadv or rec}
\newcounter{c@subs}\setcounter{c@subs}{0}
\newcommand{\subscriber}[6]{%
	\def\subs@prof{\csname #2@#1\endcsname}%
	\def\subs@title{\csname #3@#1\endcsname}%
	\def\subs@name{#4}
	\def\subs@text{\csname #5@#1\endcsname}%
	\def\subs@inst{#6}%
	\@addsubscriber{#1}{#2}{#3}{#4}{#5}{#6}
}

\newcommand{\@addsubscriber}[6]{%
	\stepcounter{c@subs}
	\expandafter\def\csname subs\Roman{c@subs}@prof\endcsname{\csname #2@#1\endcsname}%
	\expandafter\def\csname subs\Roman{c@subs}@title\endcsname{\csname #3@#1\endcsname}%
	\expandafter\def\csname subs\Roman{c@subs}@name\endcsname{#4}
	\expandafter\def\csname subs\Roman{c@subs}@text\endcsname{\csname #5@#1\endcsname}%
	\expandafter\def\csname subs\Roman{c@subs}@inst\endcsname{#6}%
}

\newcommand{\AdvisorGender}{she}
\newcounter{c@adv}\setcounter{c@adv}{0}
\newcommand{\advisor}[5]{%
	\ifthenelse{\equal{\AdvisorGender}{he}}{
		\renewcommand{\AdvisorGender}{he}
	}{
		\renewcommand{\AdvisorGender}{#1}
	}
	\@addadvisor{#1}{#2}{#3}{#4}{#5}%
	\@addsubscriber{#1}{#2}{#3}{#4}{adv}{#5}%
	\@addmember{#1}{#2}{#3}{#4}{adv}{#5}%
}

\newcommand{\@addadvisor}[5]{%
	\stepcounter{c@adv}%
	\expandafter\def\csname adv\Roman{c@adv}@prof\endcsname{\csname #2@#1\endcsname}%
	\expandafter\def\csname adv\Roman{c@adv}@title\endcsname{\csname #3@#1\endcsname}%
	\expandafter\def\csname adv\Roman{c@adv}@name\endcsname{#4}%
	\expandafter\def\csname adv\Roman{c@adv}@text\endcsname{\csname adv@#1\endcsname}%
	\expandafter\def\csname adv\Roman{c@adv}@inst\endcsname{#5}%
}

\newcommand{\adv@plain}{%
	\setcounter{\@i}{0}%
	\whiledo{\value{\@i}<\value{c@adv}}{%
		\ifthenelse{\value{\@i}<\value{c@adv}\and\value{\@i}>0}{, }{}%
		\stepcounter{\@i}%
		\csname adv\Roman{\@i}@prof\endcsname~%
		\csname adv\Roman{\@i}@title\endcsname~%
		\csname adv\Roman{\@i}@name\endcsname%    
	}%
}

\newcommand{\CoadvisorGender}{she}
\newcounter{c@coadv}\setcounter{c@coadv}{0}
\newcommand{\coadvisor}[5]{%
	\ifthenelse{\equal{\CoadvisorGender}{he}}{
		\renewcommand{\CoadvisorGender}{he}
	}{
		\renewcommand{\CoadvisorGender}{#1}
	}
	\@addcoadvisor{#1}{#2}{#3}{#4}{#5}%
	\@addsubscriber{#1}{#2}{#3}{#4}{coadv}{#5}%
	\@addmember{#1}{#2}{#3}{#4}{adv}{#5}%
}

\newcommand{\@addcoadvisor}[5]{%
	\stepcounter{c@coadv}%
	\expandafter\def\csname coadv\Roman{c@coadv}@prof\endcsname{\csname #2@#1\endcsname}%
	\expandafter\def\csname coadv\Roman{c@coadv}@title\endcsname{\csname #3@#1\endcsname}%
	\expandafter\def\csname coadv\Roman{c@coadv}@name\endcsname{#4}%
	\expandafter\def\csname coadv\Roman{c@coadv}@text\endcsname{\csname coadv@#1\endcsname}%
	\expandafter\def\csname coadv\Roman{c@coadv}@inst\endcsname{#5}%
}

\newcommand{\coadv@plain}{%
	\setcounter{\@i}{0}%
	\whiledo{\value{\@i}<\value{c@coadv}}{%
		\ifthenelse{\value{\@i}<\value{c@coadv}\and\value{\@i}>0}{, }{}%
		\stepcounter{\@i}%
		\csname coadv\Roman{\@i}@prof\endcsname~%
		\csname coadv\Roman{\@i}@title\endcsname~%
		\csname coadv\Roman{\@i}@name\endcsname%     
	}%
}

\newcommand{\chairperson}[5]{%
	\@addmember{#1}{#2}{#3}{#4}{pres}{#5}
}


\newcommand{\internalmember}[5]{%
	\@addmember{#1}{#2}{#3}{#4}{memi}{#5}
}

\newcommand{\externalmember}[5]{%
	\@addmember{#1}{#2}{#3}{#4}{meme}{#5}
}

\newcounter{c@memb}\setcounter{c@memb}{0}
\newcommand{\@addmember}[6]{%
	\stepcounter{c@memb}
	\expandafter\def\csname memb\Roman{c@memb}@prof\endcsname{\csname #2@#1\endcsname}%
	\expandafter\def\csname memb\Roman{c@memb}@title\endcsname{\csname #3@#1\endcsname}%
	\expandafter\def\csname memb\Roman{c@memb}@name\endcsname{#4}
	\expandafter\def\csname memb\Roman{c@memb}@text\endcsname{\csname #5@#1\endcsname}%
	\expandafter\def\csname memb\Roman{c@memb}@inst\endcsname{#6}%
}

\DeclareDocumentCommand{\program}{m m O{@}}{
	\@ifundefined{#1@#2}{\ClassError{ita}{There is no programm named #1-#2}{Check available programs}}{}
	\@ifundefined{#1@#2@#3}{\ClassError{ita}{Invalid area for the program #1-#2 - area #3}{
			Check your program areas. Command usage \\program\{XX\}\{SIGLA\}\{AREA\}
		}}{}


	\def\@workcourse{\@nameuse{@#1}}
	\def\@workprogram{\@nameuse{#1@#2}}
	\def\@workarea{\@nameuse{#1@#2@#3}}
}

\newcommand{\abstract}[2]{
	\expandafter\def\csname abstract@#1\endcsname{#2}
}

\newcommand{\printabstract}[1]{%
	\begin{otherlanguage}{#1}%
		\chapter{\abstractname}%
		\@nameuse{abstract@#1}%
	\end{otherlanguage}%
}

\newcommand{\keywords}[1]{\renewcommand{\@keywords}{#1}}
\newcommand{\@keywords}{\@empty}

\newcommand{\regkeywords}[1]{\renewcommand{\@regkeywords}{#1}}
\newcommand{\@regkeywords}{\@empty}

\newcommand{\registerdate}[1]{%
	\def\@registerdate{\DTMdate{#1}}
}
\newcommand{\@printregisterdate}{%
	\@registerdate
}

\newcommand{\registernumber}[1]{
	\renewcommand{\registernumber@number}{#1}
}
\newcommand{\registernumber@number}{\empty}


\AtEndPreamble{
	\makeatletter
	\InputIfFileExists{coverpages/\CoverType.tex}{}{}
	\makeatother

	\defauthor@a
	\defa@o

	\@ifpackageloaded{babel}{}
	{
		\RequirePackage{babel}
	}%

	\@ifpackageloaded{datetime2}{}
	{
		\RequirePackage{datetime2}

		\DTMsetup{useregional}
	}

	\newcommand{\itatex@date}{\DTMdate{\@date}}
	\DTMsavedate{itatexdate}{\@date}
	\newcommand{\date@year}{\DTMfetchyear{itatexdate}}

	\@for\ita@lang:=\bbl@loaded\do{%
		\makeatletter
		\InputIfFileExists{texts/ita-\ita@lang.def}{}{}%
		\InputIfFileExists{programs/programs-\ita@lang.def}{}{}%
		\makeatother
	}%

}

\AtBeginDocument{%
	\pagestyle{plain}

	\newcounter{c@mainpages}
	\setcounter{c@mainpages}{\numexpr\getpagerefnumber{itatex:BeginMainMatter}-\getpagerefnumber{itatex:BeginBackMatter}}
	\ifnum\value{c@mainpages}>\ita@pagelimit\relax
		\ClassWarningNoLine{ita}{Relatorio com \the\ita@textpages\space paginas textuais
			Introducao ate Conclusao. O limite e \ita@pagelimit}%
	\fi
}



\AtEndDocument{%
	\label{itatex:DocumentEnd}
	\edef\document@language{\languagename}
	\iflanguage{brazilian}{
		\newcommand{\document@presentation@national}{~X~}
		\newcommand{\document@presentation@international}{~\ ~}
	}{
		\newcommand{\document@presentation@national}{~\ ~}
		\newcommand{\document@presentation@international}{~X~}
	}

	\ifthenelse{\NOT\(\equal{\DocumentType}{quali}\)}{
		\pdfbookmark[0]{Folha de Registro do Documento}{bookmark:\thechapter}
		\makeregisterpage
	}{}
}
