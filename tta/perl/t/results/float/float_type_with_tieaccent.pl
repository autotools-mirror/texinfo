use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'float_type_with_tieaccent'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@float C3 l1
  |float_number:{1}
  |float_type:{A 1͡a 第͡H ê͡一 and text}
  |global_command_number:{1}
  |target_identifier:{label}
   *arguments_line C2
    *line_arg C7
     {ignorable_leading_space: }
     {normal_text:A }
     *normal_command@tieaccent C1 l1
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:1a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@tieaccent C1 l1
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:第H}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@tieaccent C1 l1
      *brace_arg C4
       {ignorable_delimiter:{}
       *normal_command@^ C1 l1
        *following_arg C1
         {normal_text:e}
       {normal_text:一 and text}
       {ignorable_delimiter:}}
    *line_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:label}
     {ignorable_space_after:\\n}
   *paragraph C1
    {normal_text:inside\\n}
   *normal_command@end C1 l3
   |text_arg:{float}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l5
  |float_type:{A 1͡a 第͡H ê͡一 and text}
  |global_command_number:{1}
   *line_arg C8
    {ignorable_leading_space: }
    {normal_text:A }
    *normal_command@tieaccent C1 l5
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:1a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@tieaccent C1 l5
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:第H}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@tieaccent C1 l5
     *brace_arg C4
      {ignorable_delimiter:{}
      *normal_command@^ C1 l5
       *following_arg C1
        {normal_text:e}
      {normal_text:一 and text}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
';


$result_texis{'float_type_with_tieaccent'} = '@float A @tieaccent{1a} @tieaccent{第H} @tieaccent{@^e一 and text}, label
inside
@end float

@listoffloats A @tieaccent{1a} @tieaccent{第H} @tieaccent{@^e一 and text}
';


$result_texts{'float_type_with_tieaccent'} = 'A 1a[ 第H[ e^一 and text[, label
inside

';

$result_errors{'float_type_with_tieaccent'} = '';

$result_floats{'float_type_with_tieaccent'} = 'A 1͡a 第͡H ê͡一 and text: 1
 F1: {label}
';

$result_nodes_list{'float_type_with_tieaccent'} = '';

$result_sections_list{'float_type_with_tieaccent'} = '';

$result_sectioning_root{'float_type_with_tieaccent'} = '';

$result_headings_list{'float_type_with_tieaccent'} = '';


$result_converted{'plaintext'}->{'float_type_with_tieaccent'} = 'inside

A 1͡a 第͡H ê͡一 and text 1

* Menu:

* A 1͡a 第͡H ê͡一 and text 1: label.        

';


$result_converted{'html'}->{'float_type_with_tieaccent'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Untitled Document</title>

<meta name="description" content="Untitled Document">
<meta name="keywords" content="Untitled Document">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">



</head>

<body>
<div class="float" id="label">
<p>inside
</p><div class="type-number-float"><p><strong class="strong">A 1&#865;a 第&#865;H &ecirc;&#865;一 and text 1</strong></p></div></div>
<dl class="listoffloats">
<dt><a href="#label">A 1&#865;a 第&#865;H &ecirc;&#865;一 and text 1</a></dt><dd></dd>
</dl>



</body>
</html>
';

$result_converted_errors{'html'}->{'float_type_with_tieaccent'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';


$result_converted{'xml'}->{'float_type_with_tieaccent'} = '<float identifier="label" type="A 1͡a 第͡H ê͡一 and text" number="1" endspaces=" "><floattype> A <accent type="tieaccent">1a</accent> <accent type="tieaccent">第H</accent> <accent type="tieaccent"><accent type="circ" bracketed="off">e</accent>一 and text</accent></floattype><floatname> label</floatname>
<para>inside
</para></float>

<listoffloats type="A 1͡a 第͡H ê͡一 and text"> A <accent type="tieaccent">1a</accent> <accent type="tieaccent">第H</accent> <accent type="tieaccent"><accent type="circ" bracketed="off">e</accent>一 and text</accent></listoffloats>
';


$result_converted{'latex'}->{'float_type_with_tieaccent'} = '\\documentclass{book}
\\usepackage{amsfonts}
\\usepackage{amsmath}
\\usepackage[gen]{eurosym}
\\usepackage{textcomp}
\\usepackage[utf8]{inputenc}
\\usepackage[T1]{fontenc}
% This is used to provide a default no-operation \'keyval\' definition
% of the "alt" key in the "Gin" ("Graphics Inclusion") family used
% by graphicx.  This prevents an "alt" attribute generating an error in
% older versions of graphicx.
\\makeatletter
\\providecommand\\KV@Gin@alt{}
\\makeatother
\\usepackage{graphicx}
\\usepackage{etoolbox}
\\usepackage{titleps}
\\usepackage{float}
% use hidelinks to remove boxes around links to be similar to Texinfo TeX
\\usepackage[hidelinks]{hyperref}

\\makeatletter
\\newcommand{\\Texinfothechapterheading}{}
\\newtitlemark{\\Texinfothechapterheading}%
\\newcommand{\\Texinfoheadingchaptername}{\\chaptername}
\\newtitlemark{\\Texinfoheadingchaptername}%
\\newcommand{\\Texinfosettitle}{No Title}%

\\newcommand{\\Texinfounnumberedchapter}[1]{\\chapter*{#1}
\\addcontentsline{toc}{chapter}{\\protect\\textbf{#1}}%
\\renewcommand{\\Texinfothechapterheading}{}%
\\chaptermark{#1}%
}%

\\newcommand{\\Texinfounnumberedpart}[1]{\\part*{#1}
\\addcontentsline{toc}{part}{\\protect\\textbf{#1}}%
}%

\\newcommand{\\Texinfounnumberedsection}[1]{\\section*{#1}
\\addcontentsline{toc}{section}{\\protect\\textbf{#1}}%
\\sectionmark{#1}%
}%

\\newcommand{\\Texinfounnumberedsubsection}[1]{\\subsection*{#1}
\\addcontentsline{toc}{subsection}{\\protect\\textbf{#1}}%
}%

\\newcommand{\\Texinfounnumberedsubsubsection}[1]{\\subsubsection*{#1}
\\addcontentsline{toc}{subsubsection}{\\protect\\textbf{#1}}%
}%

\\newcommand{\\Texinfochapter}[1]{\\chapter{#1}
\\renewcommand{\\Texinfothechapterheading}{\\Texinfoheadingchaptername{} \\thechapter{} }%
}%

% new float for type `A 1͡a 第͡H ê͡一 and text\'
\\newfloat{TexinfoFloatAaDiHeYiandtext}{htb}{tfl}[chapter]
\\floatname{TexinfoFloatAaDiHeYiandtext}{A \\t{1a} \\t{第H} \\t{\\^{e}一 and text}}
% redefine the \\mainmatter command such that it does not clear page
% as if in double page
\\renewcommand\\mainmatter{\\clearpage\\@mainmattertrue\\pagenumbering{arabic}}
\\newenvironment{Texinfopreformatted}{%
  \\par\\GNUTobeylines\\obeyspaces\\frenchspacing\\parskip=\\z@\\parindent=\\z@}{}
{\\catcode`\\^^M=13 \\gdef\\GNUTobeylines{\\catcode`\\^^M=13 \\def^^M{\\null\\par}}}
\\newenvironment{Texinfoindented}{\\begin{list}{}{}\\item\\relax}{\\end{list}}

% used for substitutions in commands
\\newcommand{\\Texinfoplaceholder}[1]{}

\\newpagestyle{single}{\\sethead[\\Texinfothechapterheading{}\\chaptertitle{}][][\\thepage]
                              {\\Texinfothechapterheading{}\\chaptertitle{}}{}{\\thepage}}

% allow line breaking at underscore
\\let\\Texinfounderscore\\_
\\renewcommand{\\_}{\\Texinfounderscore\\discretionary{}{}{}}
\\renewcommand{\\includegraphics}[1]{\\fbox{FIG \\detokenize{#1}}}

\\makeatother
% set default for @setchapternewpage
\\makeatletter
\\patchcmd{\\chapter}{\\if@openright\\cleardoublepage\\else\\clearpage\\fi}{\\Texinfoplaceholder{setchapternewpage placeholder}\\clearpage}{}{}
\\makeatother
\\pagestyle{single}%

\\begin{document}
\\begin{TexinfoFloatAaDiHeYiandtext}
inside
\\label{anchor:label}%
\\end{TexinfoFloatAaDiHeYiandtext}

\\listof{TexinfoFloatAaDiHeYiandtext}{}
\\end{document}
';

1;
