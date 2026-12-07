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

\newcommand{\DocumentType}{\relax}
\newcommand{\AuthorGender}{\relax}
\newcommand{\CoverType}{\relax}
\newcommand{\ClassificationType}{\relax}
\newcounter{whileloop} \setcounter{whileloop}{0}
\newcommand{\@i}{whileloop}

\DeclareOption{tg}{%
	\renewcommand{\DocumentType}{tg}%
	\renewcommand{\CoverType}{tg}%
	\renewcommand{\ClassificationType}{TC}
}

\DeclareOption{msc}{%
	\renewcommand{\DocumentType}{msc}%
	\renewcommand{\CoverType}{thesis}%
	\renewcommand{\ClassificationType}{DM}
}

\DeclareOption{dsc}{%
	\renewcommand{\DocumentType}{dsc}%
	\renewcommand{\CoverType}{thesis}%
	\renewcommand{\ClassificationType}{TD}
}

\DeclareOption{msp}{%
	\renewcommand{\DocumentType}{msp}%
	\renewcommand{\CoverType}{thesis}%
	\renewcommand{\ClassificationType}{DM}
}


\DeclareOption{quali}{%
	\renewcommand{\DocumentType}{quali}%
	\renewcommand{\CoverType}{thesis}
}

\DeclareOption{male}{%
	\renewcommand{\AuthorGender}{male}%
}

\DeclareOption{female}{%
	\renewcommand{\AuthorGender}{female}%
}

\newcommand{\itatex@secrecylevel@ostensive}{~\ ~}
\newcommand{\itatex@secrecylevel@reserved}{~\ ~}
\newcommand{\itatex@secrecylevel@secret}{~\ ~}
\DeclareOption{ostensive}{%
	\renewcommand{\itatex@secrecylevel@ostensive}{~X~}
	\renewcommand{\itatex@secrecylevel@reserved}{~\ ~}
	\renewcommand{\itatex@secrecylevel@secret}{~\ ~}
}
\DeclareOption{reserved}{%
	\renewcommand{\itatex@secrecylevel@ostensive}{~\ ~}
	\renewcommand{\itatex@secrecylevel@reserved}{~X~}
	\renewcommand{\itatex@secrecylevel@secret}{~\ ~}
}
\DeclareOption{secret}{%
	\renewcommand{\itatex@secrecylevel@ostensive}{~\ ~}
	\renewcommand{\itatex@secrecylevel@reserved}{~\ ~}
	\renewcommand{\itatex@secrecylevel@secret}{~X~}
}



\DeclareOption*{%
	\PassOptionsToClass{\CurrentOption}{book}
}

\ExecuteOptions{msc,female,ostensive}
\ProcessOptions\relax

\LoadClass[a4paper,12pt]{book}

\RequirePackage{ifthen}
\RequirePackage{calc}
\RequirePackage{setspace}
\RequirePackage{lastpage}
\RequirePackage{bookmark}
\RequirePackage{graphicx}
\RequirePackage{babel}
\RequirePackage{mfirstuc}
\RequirePackage{fancyhdr}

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

\InputIfFileExists{texts/default.def}{}{}
\InputIfFileExists{texts/pt-br.def}{}{}
\InputIfFileExists{texts/eng.def}{}{}

\InputIfFileExists{coverpages/\CoverType.tex}{}{}
\InputIfFileExists{coverpages/cip.tex}{}{}

\InputIfFileExists{helpers/macros.tex}{}{}
\InputIfFileExists{helpers/envs.tex}{}{}
\InputIfFileExists{helpers/controls.tex}{}{}
\InputIfFileExists{helpers/sections.tex}{}{}

\def\pagenumbering#1{%
	\gdef\thepage{\csname @#1\endcsname
		\c@page}%
}

\setcounter{secnumdepth}{5}

% Set page lengths (margins, headers, footers etc.)

\onehalfspacing

\setlength\voffset{-1in}
\setlength\hoffset{-1in}
\setlength\topmargin{0mm}
\setlength\headsep{3mm}

\setlength\oddsidemargin{3cm}%
\ifthenelse{\boolean{@twoside}}{%
	\setlength\evensidemargin{2cm}%

}{%
	\setlength\evensidemargin{3cm}%
}

\setlength\textwidth{16cm}
\setlength\textheight{250mm-0.5\headsep}
\setlength\headheight{3cm-0.5\headsep}
\setlength{\parindent}{3.5em}
\setlength{\parskip}{1ex}

\newcommand{\workarea}[1]{%
	\renewcommand{\@workarea}{#1}
}

\newcommand{\workcourse}[1]{%
	\renewcommand{\@workcourse}{#1}
}

\newcommand{\workareabr}[1]{%
	\renewcommand{\@workareabr}{#1}
}
\newcommand{\@workareabr}{\empty}

\newcommand{\workcoursebr}[1]{%
	\renewcommand{\@workcoursebr}{#1}
}
\newcommand{\@workcoursebr}{\empty}

\newcommand{\author@a}{\empty}
\newcommand{\defauthor@a}{%
	\ifthenelse{\equal{\AuthorGender}{male}}%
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
	\ifdefstring{\AuthorGender}{male}{%
		\ifnum\value{c@author}=1 \def\a@o{\a@o@m@s}\else \def\a@o{\a@o@m@p}\fi
	}{%
		\ifnum\value{c@author}=1 \def\a@o{\a@o@f@s}\else \def\a@o{\a@o@f@p}\fi
	}%
}%
%

\renewcommand{\author}[2][\empty]{%
	\def\author@name{#2}
	\gdef\@author{%
		\ifthenelse{\equal{#1}{\empty}}{}{%
			#1~%
		}%
		#2
	}%
	\@addauthor{#1}{#2}%
}

\newcounter{c@author} \setcounter{c@author}{0}
\newcommand{\@addauthor}[2]{%
	\stepcounter{c@author}
	\expandafter\def\csname @author\Roman{c@author}\endcsname{%
		\ifthenelse{\equal{#1}{\empty}}{}{%
			#1~%
		}%
		#2
	}%
	\expandafter\def\csname author\Roman{c@author}@name\endcsname{%
		#2%
	}%
	\expandafter\def\csname author\Roman{c@author}@last\endcsname{\TheLastWord{%
			#2%
		}}%
	\expandafter\def\csname author\Roman{c@author}@first\endcsname{\RemoveTheLastWord{%
			#2%
		}}%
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

\newcommand{\@address}{\@empty}

\newcounter{c@address} \setcounter{c@address}{0}
\newcommand{\@addaddress}[1]{%
	\stepcounter{c@address}%
	\expandafter\def\csname @address\Roman{c@address}\endcsname{#1}%
}

\newcommand{\author@address}{%
	\setcounter{\@i}{0}%
	\newcounter{@temp} \setcounter{@temp}{\value{c@author}}
	\whiledo{\value{\@i}<\value{@temp}}{%
		\stepcounter{\@i}
		\noindent\begin{minipage}{.5\textwidth}
			\rule{6cm}{.1pt}\par%
			\csname author\Roman{\@i}@name\endcsname\par%
			\csname @address\Roman{\@i}\endcsname\par%
		\end{minipage}%
		\ifthenelse{\isodd{\value{\@i}}}{\hfill}{\par\vfill\par}%
	}%  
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

\newcounter{c@adv}\setcounter{c@adv}{0}
\newcommand{\advisor}[5]{%
	\def\adv@prof{\csname #2@#1\endcsname}%
	\def\adv@title{\csname #3@#1\endcsname}%
	\def\adv@name{#4}%
	\def\adv@text{\csname adv@#1\endcsname}%
	\def\adv@inst{#5}%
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

\newcounter{c@coadv}\setcounter{c@coadv}{0}
\newcommand{\coadvisor}[5]{%
	\def\coadv@prof{\csname #2@#1\endcsname}%
	\def\coadv@title{\csname #3@#1\endcsname}%
	\def\coadv@name{#4}%
	\def\coadv@text{\csname adv@#1\endcsname}%
	\def\coadv@inst{#5}%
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

\newcounter{c@memb}\setcounter{c@memb}{0}
\newcommand{\member}[6]{%
	\def\subs@prof{\csname #2@#1\endcsname}%
	\def\subs@title{\csname #3@#1\endcsname}%
	\def\subs@name{#4}
	\def\subs@text{\csname #5@#1\endcsname}%
	\def\subs@inst{#6}%
	\@addmember{#1}{#2}{#3}{#4}{#5}{#6}
}

\newcommand{\@addmember}[6]{%
	\stepcounter{c@memb}
	\expandafter\def\csname memb\Roman{c@memb}@prof\endcsname{\csname #2@#1\endcsname}%
	\expandafter\def\csname memb\Roman{c@memb}@title\endcsname{\csname #3@#1\endcsname}%
	\expandafter\def\csname memb\Roman{c@memb}@name\endcsname{#4}
	\expandafter\def\csname memb\Roman{c@memb}@text\endcsname{\csname #5@#1\endcsname}%
	\expandafter\def\csname memb\Roman{c@memb}@inst\endcsname{#6}%
}

\newcommand{\memb@line}{%
	\begin{tabular*}{\textwidth}{
			@{\extracolsep{0pt}}l
			@{\extracolsep{.5em}}l
			@{\extracolsep{\fill}}c
			@{\extracolsep{0pt}}l
			c
			r
		}
		\setcounter{\@i}{0}%
		\whiledo{\value{\@i}<\value{c@memb}}{%
			\stepcounter{\@i}%
			\csname memb\Roman{\@i}@prof\endcsname%
			\csname memb\Roman{\@i}@title\endcsname\@sep%
			\csname memb\Roman{\@i}@name\endcsname\@sep%
			\hfill\@sep%
			\csname memb\Roman{\@i}@text\endcsname\@sep%
			-\@sep%
			\csname memb\Roman{\@i}@inst\endcsname\\
		}
	\end{tabular*}
}

\newcommand{\sub@line}{%
	\setcounter{\@i}{0}
	\whiledo{\value{\@i}<\value{c@subs}}{%
		\stepcounter{\@i}
		\csname subs\Roman{\@i}@prof\endcsname{}~%
		\csname subs\Roman{\@i}@title\endcsname{}~%
		\csname subs\Roman{\@i}@name\endcsname\par%
		\vspace{-\parskip}\csname subs\Roman{\@i}@text\endcsname%
		\vfill\par
	}
}

\newcommand{\abstract}[2]{
	\expandafter\def\csname abstract@#1\endcsname{#2}
}

\newcommand{\printabstract}{%
	\begin{otherlanguage}{brazilian}%
		\chapter*{\abstractname}%
		\abstract@brazilian%
	\end{otherlanguage}%

	\begin{otherlanguage}{english}%
		\chapter*{\abstractname}%
		\abstract@english%
	\end{otherlanguage}%
}

\newcommand{\keywords}[1]{\renewcommand{\@keywords}{#1}}

\newcommand{\@keywords}{\@empty}

\newcommand{\regkeywords}[1]{\renewcommand{\@regkeywords}{#1}}

\newcommand{\@regkeywords}{\@empty}

\AtBeginDocument{%
	\@ifpackageloaded{biblatex}{%
		\setlength{\bibnamesep}{0ex}%
		\setlength{\bibparsep}{-1.5ex}

		\defbibheading{bibliography}[\refname]{%
			\chapter*{#1}%
			\addcontentsline{toc}{chapter}{#1}%
			\markboth{\MakeUppercase#1}{\MakeUppercase#1}
			\vspace{-\itemsep}
		}
	}{}

	\defauthor@a \defa@o
	\RequirePackage{datetime2}
	\DTMsetup{useregional}
	\newcommand{\itatex@date}{\DTMdate{\@date}}
	\DTMsavedate{itatexdate}{\@date}
	\newcommand{\date@year}{\DTMfetchyear{itatexdate}}
	\pagestyle{plain}
}

\newcommand{\registerdate}[1]{%
	\def\@registerdate{#1}
}
\newcommand{\@printregisterdate}{%
	\@registerdate
}

\newcommand{\registernumber}[1]{
	\renewcommand{\registernumber@number}{#1}
}
\newcommand{\registernumber@number}{\empty}

\newcommand{\makeregisterpage}{%
	\singlespacing
	\footnotesize
	\setlength{\baselineskip}{0.1\baselineskip}
	\setlength{\linewidth}{15cm}
	\setlength{\parskip}{.1em}
	\setlength{\extrarowheight}{2pt}
	\setlength{\tabcolsep}{0pt}
	\thispagestyle{empty}
	\DTMsetup{datesep={/}}
	\begin{otherlanguage}{brazilian}

		\begin{titlepage}
			\centering
			\begin{tabular}{|
					p{4.5cm}|
					p{3.3cm}|
					p{4.2cm}|
					p{3cm}|
				}
				\hline
				\multicolumn{4}{|c|}{}                                                                                       \\
				\multicolumn{4}{|c|}{\normalsize\MakeUppercase{Folha de registro do documento}}                              \\
				\multicolumn{4}{|c|}{}                                                                                       \\
				\hline

				$^{1.}$~{\scriptsize{}CLASSIFICAÇÃO/TIPO} &
				$^{2.}$~{\scriptsize{}DATA}               &
				$^{3.}$~{\scriptsize{}DOCUMENTO Nº}       &
				$^{4.}$~{\scriptsize{}Nº DE PÁGINAS}                                                                         \\

				\centering\ClassificationType             &
				\centering\@printregisterdate             &
				\centering\registernumber@number          &
				\centering\pageref{itatex:DocumentEnd}                                          \tabularnewline
				\hline

				\multicolumn{4}{|l|}{$^{5.}$ \scriptsize TÍTULO E SUBTÍTULO:}                                                \\
				\multicolumn{4}{|p{15cm}|}{\foreignlanguage{\document@language}{\bfseries\@title}}                           \\
				\hline

				\multicolumn{4}{|l|}{$^{6.}$~\scriptsize\MakeUppercase{\author@a}:}                                          \\
				\multicolumn{4}{|l|}{\bfseries\@authors}                                                                     \\
				\hline


				\multicolumn{4}{|l|}{$^{7.}$~\scriptsize \MakeUppercase{instituição(ões)/órgão(s) interno(s)/divisão(ões)}:} \\
				\multicolumn{4}{|l|}{\bfseries\ITA~--~ITA}                                                                   \\
				\hline

				\multicolumn{4}{|l|}{$^{8.}$~\scriptsize\MakeUppercase{palavras-chave sugeridas pel\a@o{} \author@a}:}       \\
				\multicolumn{4}{|p{15cm}|}{\begin{regkwords}\foreignlanguage{\document@language}{\@keywords}\end{regkwords}} \\
				\hline

				\multicolumn{4}{|l|}{$^{9.}$~\scriptsize\MakeUppercase{palavras-chave resultantes de indexação}:}            \\
				\multicolumn{4}{|p{15cm}|}{\begin{regkwords}\@regkeywords\end{regkwords}}                                    \\
				\hline

				\multicolumn{4}{|p{15cm}|}{$^{10.}$~{\scriptsize\MakeUppercase{apresentação}:}\hfill
					(\document@presentation@national)~\textbf{Nacional}\hspace{3ex}
					(\document@presentation@international)~\textbf{Internacional}\hspace{1ex}}                          \\
				\multicolumn{4}{|p{15cm}|}{%
					ITA, São José dos Campos. Curso de \capitalisewords{\course}. Programa de Pós-Graduação
					em \@workcoursebr. Área de \@workareabr.
					Orientador:~\adv@prof\ \adv@title\ \adv@name. Defesa em {\DTMsetstyle{ddmmyyyy}\DTMdate{\@date}}.
					Publicada em \date@year.
				}            \\
				\hline

				\multicolumn{4}{|l|}{$^{11.}$ \scriptsize RESUMO:}                                                           \\
				\multicolumn{4}{|p{15cm}|}{
					\csname abstract@\document@language \endcsname
				}                                                               \\
				\hline

				\multicolumn{4}{|l|}{$^{12.}$~\scriptsize GRAU DE SIGILO:}                                                   \\
				\multicolumn{4}{|c|}{}                                                                                       \\
				\multicolumn{4}{|c|}{
					(\itatex@secrecylevel@ostensive) \textbf{OSTENSIVO} \hspace{2.0cm}
					(\itatex@secrecylevel@reserved) \textbf{RESERVADO} \hspace{2.0cm}
					(\itatex@secrecylevel@secret) \textbf{SECRETO}
				}                                           \\
				\multicolumn{4}{|c|}{}                                                                                       \\
				\hline
			\end{tabular}
		\end{titlepage}
	\end{otherlanguage}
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

	\cleardoublepage
	\ifthenelse{\NOT\(\equal{\DocumentType}{quali}\)}{
		\pdfbookmark[0]{Folha de Registro do Documento}{Folha de Registro do Documento}
		\makeregisterpage
	}{}
}
