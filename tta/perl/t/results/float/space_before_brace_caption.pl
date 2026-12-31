use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'space_before_brace_caption'} = '*document_root C5
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l4 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C13 l5 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C5 l7
  |float_number:{1.1}
  |float_type:{a}
  |global_command_number:{1}
  |target_identifier:{b}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:a}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:b}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:HH\\n}
   *normal_command@caption C2 l9
    {space_after_cmd_before_arg: }
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:about something}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l10
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C5 l12
  |float_type:{a}
  |global_command_number:{2}
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:GG\\n}
   *normal_command@shortcaption C2 l14
    {space_after_cmd_before_arg: }
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:no label}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l15
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C5 l17
  |float_number:{1.1}
  |float_type:{}
  |global_command_number:{3}
  |target_identifier:{clab}
   *arguments_line C2
    *argument C1
     {ignorable_leading_space: }
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:clab}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:II\\n}
   *normal_command@caption C2 l19
    {space_after_cmd_before_arg: }
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:no type}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l20
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C5 l22
  |float_type:{}
  |global_command_number:{4}
   *arguments_line C1
    *argument C1
     {ignorable_leading_space: \\n}
   *paragraph C1
    {normal_text:JJ\\n}
   *normal_command@caption C2 l24
    {space_after_cmd_before_arg: }
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:nothing}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l25
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l27
  |float_type:{a}
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l29
  |float_type:{}
  |global_command_number:{2}
   *argument C1
    {ignorable_leading_space:\\n}
';


$result_texis{'space_before_brace_caption'} = '@node Top
@top top

@node chap
@chapter Chap

@float a, b
HH
@caption {about something}
@end float

@float a
GG
@shortcaption {no label}
@end float

@float , clab
II
@caption {no type}
@end float

@float 
JJ
@caption {nothing}
@end float

@listoffloats a

@listoffloats
';


$result_texts{'space_before_brace_caption'} = 'top
***

1 Chap
******

a, b
HH

a
GG

clab
II

JJ


';

$result_errors{'space_before_brace_caption'} = '';

$result_floats{'space_before_brace_caption'} = ': 2
 F1.1: {clab}
  C: no type
 F
  C: nothing
a: 2
 F1.1: {b}
  C: about something
 F
  S: no label
';

$result_nodes_list{'space_before_brace_caption'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'space_before_brace_caption'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'space_before_brace_caption'} = 'level: -1
list:
 1|top
';

$result_headings_list{'space_before_brace_caption'} = '';


$result_converted{'plaintext'}->{'space_before_brace_caption'} = 'top
***

1 Chap
******

HH

a 1.1: about something

GG

a: no label

II

1.1: no type

JJ

nothing

* Menu:

* a 1.1: b.                              about something

* Menu:

* 1.1: clab.                             no type

';


$result_converted{'html'}->{'space_before_brace_caption'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>top</title>

<meta name="description" content="top">
<meta name="keywords" content="top">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<link href="#Top" rel="start" title="Top">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
</style>


</head>

<body>
<div class="top-level-extent" id="Top">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#chap" accesskey="n" rel="next">Chap</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>

<ul class="mini-toc">
<li><a href="#chap" accesskey="1">Chap</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="chap">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">top</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">top</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h2 class="chapter" id="Chap"><span>1 Chap<a class="copiable-link" href="#Chap"> &para;</a></span></h2>

<div class="float" id="b">
<p>HH
</p><div class="caption"><p><strong class="strong">a 1.1: </strong>about something</p></div></div>
<div class="float">
<p>GG
</p><div class="shortcaption"><p><strong class="strong">a: </strong>no label</p></div></div>
<div class="float" id="clab">
<p>II
</p><div class="caption"><p><strong class="strong">1.1: </strong>no type</p></div></div>
<div class="float">
<p>JJ
</p><div class="caption"><p>nothing</p></div></div>
<dl class="listoffloats">
<dt><a href="#b">a 1.1</a></dt><dd class="caption-in-listoffloats"><p>about something</p></dd>
</dl>

<dl class="listoffloats">
<dt><a href="#clab">1.1</a></dt><dd class="caption-in-listoffloats"><p>no type</p></dd>
</dl>
</div>
</div>



</body>
</html>
';


$result_converted{'xml'}->{'space_before_brace_caption'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap</nodenext></node>
<top><sectiontitle> top</sectiontitle>

</top>
<node identifier="chap"><nodename> chap</nodename><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> Chap</sectiontitle>

<float identifier="b" type="a" number="1.1" endspaces=" "><floattype> a</floattype><floatname> b</floatname>
<para>HH
</para><caption> </caption>
</float>

<float type="a" endspaces=" "><floattype> a</floattype>
<para>GG
</para><shortcaption> </shortcaption>
</float>

<float identifier="clab" type="" number="1.1" endspaces=" "><floattype> </floattype><floatname> clab</floatname>
<para>II
</para><caption> </caption>
</float>

<float type="" endspaces=" "> 
<para>JJ
</para><caption> </caption>
</float>

<listoffloats type="a"> a</listoffloats>

<listoffloats type=""></listoffloats>
</chapter>
';


$result_converted{'latex'}->{'space_before_brace_caption'} = '\\documentclass{book}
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

\\hypersetup{pdftitle={top}}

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

% new float for type `\'
\\newfloat{TexinfoFloat}{htb}{tfl}[chapter]
\\floatname{TexinfoFloat}{}
% new float for type `a\'
\\newfloat{TexinfoFloata}{htb}{tfl}[chapter]
\\floatname{TexinfoFloata}{a}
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
\\label{anchor:Top}%
\\Texinfochapter{{Chap}}
\\label{anchor:chap}%

\\begin{TexinfoFloata}
HH
\\caption{about something}
\\label{anchor:b}%
\\end{TexinfoFloata}

\\begin{TexinfoFloata}
GG
\\caption{no label}
\\end{TexinfoFloata}

\\begin{TexinfoFloat}
II
\\caption{no type}
\\label{anchor:clab}%
\\end{TexinfoFloat}

\\begin{TexinfoFloat}
JJ
\\caption{nothing}
\\end{TexinfoFloat}

\\listof{TexinfoFloata}{}

\\listof{TexinfoFloat}{}
\\end{document}
';

1;
