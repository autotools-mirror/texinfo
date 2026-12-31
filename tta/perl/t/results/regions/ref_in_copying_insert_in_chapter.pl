use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ref_in_copying_insert_in_chapter'} = '*document_root C7
 *before_node_section C1
  *preamble C2
   *normal_command@copying C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *paragraph C2
     *normal_command@ref C1 l2
      *argument C3
      |node_content:A{1|1}
      |normalized_target:{GFDL}
       {ignorable_delimiter:{}
       {normal_text:GFDL}
       {ignorable_delimiter:}}
     {normal_text:\\n}
    *normal_command@end C1 l3
    |text_arg:{copying}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l5 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l6 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l8 {Intro}
 |node_number:{2}
 |target_identifier:{Intro}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Intro}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C6 l9 {Introduction}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Introduction}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@insertcopying C1 l11
  |global_command_number:{1}
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l13
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l14
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{GFDL}
     {normal_text:GFDL}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l15
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l17 {GFDL}
 |node_number:{3}
 |target_identifier:{GFDL}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:GFDL}
    {ignorable_leading_space:\\n}
 *normal_command@section C2 l18 {GFDL}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:GFDL}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'ref_in_copying_insert_in_chapter'} = '@copying
@ref{GFDL}
@end copying

@node Top
@top top

@node Intro
@chapter Introduction

@insertcopying

@menu
* GFDL::
@end menu

@node GFDL
@section GFDL

';


$result_texts{'ref_in_copying_insert_in_chapter'} = '
top
***

1 Introduction
**************


* GFDL::

1.1 GFDL
========

';

$result_errors{'ref_in_copying_insert_in_chapter'} = '';

$result_nodes_list{'ref_in_copying_insert_in_chapter'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->Intro
2|Intro
 associated_section: 1 Introduction
 associated_title_command: 1 Introduction
 menus:
  GFDL
 node_directions:
  prev->Top
  up->Top
3|GFDL
 associated_section: 1.1 GFDL
 associated_title_command: 1.1 GFDL
 node_directions:
  up->Intro
';

$result_sections_list{'ref_in_copying_insert_in_chapter'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Introduction
 section_children:
  1|Introduction
2|Introduction
 associated_anchor_command: Intro
 associated_node: Intro
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
 section_children:
  1|GFDL
3|GFDL
 associated_anchor_command: GFDL
 associated_node: GFDL
 section_directions:
  up->Introduction
';

$result_sectioning_root{'ref_in_copying_insert_in_chapter'} = 'level: -1
list:
 1|top
';

$result_headings_list{'ref_in_copying_insert_in_chapter'} = '';


$result_converted{'info'}->{'ref_in_copying_insert_in_chapter'} = Encode::encode('utf-8', 'This is , produced from .

*note GFDL::


File: ,  Node: Top,  Next: Intro,  Up: (dir)

top
***

* Menu:

* Intro::

 -- The Detailed Node Listing --

Introduction

* GFDL::


File: ,  Node: Intro,  Prev: Top,  Up: Top

1 Introduction
**************

*note GFDL::

* Menu:

* GFDL::


File: ,  Node: GFDL,  Up: Intro

1.1 GFDL
========


Tag Table:
Node: Top41
Node: Intro176
Node: GFDL286

End Tag Table


Local Variables:
coding: utf-8
End:
');


$result_converted{'html'}->{'ref_in_copying_insert_in_chapter'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<!-- GFDL -->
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
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#Intro" accesskey="n" rel="next">Introduction</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>

<ul class="mini-toc">
<li><a href="#Intro" accesskey="1">Introduction</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="Intro">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">top</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">top</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h2 class="chapter" id="Introduction"><span>1 Introduction<a class="copiable-link" href="#Introduction"> &para;</a></span></h2>

<p><a class="ref" href="#GFDL">GFDL</a>
</p>

<ul class="mini-toc">
<li><a href="#GFDL" accesskey="1">GFDL</a></li>
</ul>
<hr>
<div class="section-level-extent" id="GFDL">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Intro" accesskey="u" rel="up">Introduction</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h3 class="section" id="GFDL-1"><span>1.1 GFDL<a class="copiable-link" href="#GFDL-1"> &para;</a></span></h3>

</div>
</div>
</div>



</body>
</html>
';


$result_converted{'latex_text'}->{'ref_in_copying_insert_in_chapter'} = '
\\begin{document}
\\label{anchor:Top}%
\\Texinfochapter{{Introduction}}
\\label{anchor:Intro}%

\\hyperref[anchor:GFDL]{Section~\\ref*{anchor:GFDL} [GFDL], page~\\pageref*{anchor:GFDL}}


\\section{{GFDL}}
\\label{anchor:GFDL}%

';

1;
