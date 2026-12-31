use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_on_vtable_item'} = '*document_root C7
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
 *normal_command@chapter C4 l5 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@vtable C6 l7
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code l7
     {ignorable_leading_space:\\n}
   *before_item C1
    {empty_line:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l9
     |element_node:{chap}
     |index_entry:I{vr,1}
      *argument C4
       {ignorable_leading_space: }
       *normal_command@anchor C1 l9
       |target_identifier:{label1}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:label1}
         {ignorable_delimiter:}}
       {normal_text:label1}
       {ignorable_leading_space:\\n}
    *table_definition C2
     *paragraph C1
      {normal_text:Text1\\n}
     {empty_line:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l12
     |element_node:{chap}
     |index_entry:I{vr,2}
      *argument C5
       {ignorable_leading_space: }
       *normal_command@anchor C1 l12
       |target_identifier:{label2}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:label2}
         {ignorable_delimiter:}}
       {ignorable_leading_space: }
       {normal_text:label2}
       {ignorable_leading_space:\\n}
    *table_definition C2
     *paragraph C1
      {normal_text:Text2\\n}
     {empty_line:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l15
     |element_node:{chap}
     |index_entry:I{vr,3}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:lab3}
       {ignorable_leading_space:\\n}
    *table_definition C1
     {empty_line:\\n}
   *normal_command@end C1 l17
   |text_arg:{vtable}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:vtable}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l19 {Idx}
 |node_isindex:{1}
 |node_number:{3}
 |target_identifier:{Idx}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Idx}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C5 l20 {Idx}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Idx}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l22
  |global_command_number:{1}
  |misc_args:A{vr}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:vr}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C1 l24
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{label1}
     {ignorable_delimiter:{}
     {normal_text:label1}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'anchor_on_vtable_item'} = '@node Top
@top top

@node chap
@chapter Chap

@vtable @code

@item @anchor{label1}label1
Text1

@item @anchor{label2} label2
Text2

@item lab3

@end vtable

@node Idx
@chapter Idx

@printindex vr

@xref{label1}.
';


$result_texts{'anchor_on_vtable_item'} = 'top
***

1 Chap
******


label1
Text1

label2
Text2

lab3


2 Idx
*****


label1.
';

$result_errors{'anchor_on_vtable_item'} = '';

$result_nodes_list{'anchor_on_vtable_item'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  next->Idx
  prev->Top
  up->Top
3|Idx
 associated_section: 2 Idx
 associated_title_command: 2 Idx
 node_directions:
  prev->chap
  up->Top
';

$result_sections_list{'anchor_on_vtable_item'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
  2|Idx
2|Chap
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  next->Idx
  up->top
 toplevel_directions:
  next->Idx
  prev->top
  up->top
3|Idx
 associated_anchor_command: Idx
 associated_node: Idx
 section_directions:
  prev->Chap
  up->top
 toplevel_directions:
  prev->Chap
  up->top
';

$result_sectioning_root{'anchor_on_vtable_item'} = 'level: -1
list:
 1|top
';

$result_headings_list{'anchor_on_vtable_item'} = '';

$result_indices_sort_strings{'anchor_on_vtable_item'} = 'vr:
 lab3
 label1
 label2
';


$result_converted{'html'}->{'anchor_on_vtable_item'} = '<!DOCTYPE html>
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
<link href="#Idx" rel="index" title="Idx">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
a.summary-letter-printindex {text-decoration: none}
span:hover a.copiable-link {visibility: visible}
td.printindex-index-entry {vertical-align: top; padding-left: 1.5em}
td.printindex-index-section {vertical-align: top; padding-left: 1em}
th.index-letter-header-printindex {text-align: left}
</style>


</head>

<body>
<div class="top-level-extent" id="Top">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#chap" accesskey="n" rel="next">Chap</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#Idx" title="Index" rel="index">Index</a>]</span></p>
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>

<ul class="mini-toc">
<li><a href="#chap" accesskey="1">Chap</a></li>
<li><a href="#Idx" accesskey="2">Idx</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="chap">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#Idx" accesskey="n" rel="next">Idx</a></span></span>, <span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">top</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">top</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#Idx" title="Index" rel="index">Index</a>]</span></p>
<h2 class="chapter" id="Chap"><span>1 Chap<a class="copiable-link" href="#Chap"> &para;</a></span></h2>

<dl class="vtable">
<dt><a id="index-label1"></a><span><code class="code"><a class="anchor" id="label1"></a>label1</code><a class="copiable-link" href="#index-label1"> &para;</a></span></dt>
<dd><p>Text1
</p>
</dd>
<dt><a id="index-label2"></a><span><code class="code"><a class="anchor" id="label2"></a>label2</code><a class="copiable-link" href="#index-label2"> &para;</a></span></dt>
<dd><p>Text2
</p>
</dd>
<dt><a id="index-lab3"></a><span><code class="code">lab3</code><a class="copiable-link" href="#index-lab3"> &para;</a></span></dt>
</dl>

<hr>
</div>
<div class="chapter-level-extent" id="Idx">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#chap" accesskey="p" rel="prev">Chap</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">top</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#Idx" title="Index" rel="index">Index</a>]</span></p>
<h2 class="chapter" id="Idx-1"><span>2 Idx<a class="copiable-link" href="#Idx-1"> &para;</a></span></h2>

<div class="printindex vr-printindex">
<table class="index-entries-printindex vr-entries-printindex">
<tr><td colspan="2"><hr></td></tr>
<tr><th class="index-letter-header-printindex vr-letter-header-printindex" colspan="2" id="Idx_vr_letter-L">L</th></tr>
<tr><td class="printindex-index-entry"><a href="#index-lab3"><code>lab3</code></a></td><td class="printindex-index-section"><a href="#chap">chap</a></td></tr>
<tr><td class="printindex-index-entry"><a href="#index-label1"><code>label1</code></a></td><td class="printindex-index-section"><a href="#chap">chap</a></td></tr>
<tr><td class="printindex-index-entry"><a href="#index-label2"><code>label2</code></a></td><td class="printindex-index-section"><a href="#chap">chap</a></td></tr>
<tr><td colspan="2"><hr></td></tr>
</table>
</div>

<p>See <a class="xref" href="#label1">label1</a>.
</p></div>
</div>



</body>
</html>
';

$result_converted_sort_strings{'html'}->{'anchor_on_vtable_item'} = 'vr:
 lab3
 label1
 label2
';

1;
