use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'test_xrefautomaticsectiontitle'} = '*document_root C5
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
 *normal_command@top C4 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap}
     {normal_text:chap}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l6
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l8 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C9 l9 {chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@xrefautomaticsectiontitle C1 l11
  |global_command_number:{1}
  |misc_args:A{on}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:on}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C1 l13
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chap}
     {ignorable_delimiter:{}
     {normal_text:chap}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@xrefautomaticsectiontitle C1 l15
  |global_command_number:{2}
  |misc_args:A{off}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:off}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C1 l17
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chap}
     {ignorable_delimiter:{}
     {normal_text:chap}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'test_xrefautomaticsectiontitle'} = '@node Top
@top top

@menu
* chap::
@end menu

@node chap
@chapter chapter

@xrefautomaticsectiontitle on

@xref{chap}.

@xrefautomaticsectiontitle off

@xref{chap}.
';


$result_texts{'test_xrefautomaticsectiontitle'} = 'top
***

* chap::

1 chapter
*********


chap.


chap.
';

$result_errors{'test_xrefautomaticsectiontitle'} = '';

$result_nodes_list{'test_xrefautomaticsectiontitle'} = '1|Top
 associated_section: top
 associated_title_command: top
 menus:
  chap
 node_directions:
  next->chap
2|chap
 associated_section: 1 chapter
 associated_title_command: 1 chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'test_xrefautomaticsectiontitle'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chapter
 section_children:
  1|chapter
2|chapter
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'test_xrefautomaticsectiontitle'} = 'level: -1
list:
 1|top
';

$result_headings_list{'test_xrefautomaticsectiontitle'} = '';


$result_converted{'html'}->{'test_xrefautomaticsectiontitle'} = '<!DOCTYPE html>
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
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#chap" accesskey="n" rel="next">chapter</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>


<ul class="mini-toc">
<li><a href="#chap" accesskey="1">chapter</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="chap">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">top</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">top</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h2 class="chapter" id="chapter"><span>1 chapter<a class="copiable-link" href="#chapter"> &para;</a></span></h2>


<p>See <a class="xref" href="#chap">chapter</a>.
</p>

<p>See <a class="xref" href="#chap">chap</a>.
</p></div>
</div>



</body>
</html>
';

1;
