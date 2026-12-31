use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'equivalent_nodes_defined_linked'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C4 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C2
   *argument C2
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{chap}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    *normal_command@asis C1 l1
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:chap}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l4
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap}
     *normal_command@strong C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:chap}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l5
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C9 l7 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C3 l9
  |float_type:{Figure}
  |global_command_number:{1}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:Figure}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     *normal_command@samp C1 l9
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:chap}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:A figure\\n}
   *normal_command@end C1 l11
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l13
  |float_type:{Figure}
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Figure}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to node }
   *normal_command@ref C1 l15
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chap}
     {ignorable_delimiter:{}
     {normal_text:chap}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C9
   {normal_text:Ref to }
   *normal_command@@
   {normal_text:samp}
   *normal_command@{
   {normal_text:chap}
   *normal_command@}
   {normal_text: }
   *normal_command@ref C1 l17
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chap}
     {ignorable_delimiter:{}
     *normal_command@samp C1 l17
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:chap}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'equivalent_nodes_defined_linked'} = '@node Top, @asis{chap}

@menu
* @strong{chap}::
@end menu

@node chap

@float Figure, @samp{chap}
A figure
@end float

@listoffloats Figure

Ref to node @ref{chap}.

Ref to @@samp@{chap@} @ref{@samp{chap}}.
';


$result_texts{'equivalent_nodes_defined_linked'} = '
* chap::


Figure, chap
A figure


Ref to node chap.

Ref to @samp{chap} chap.
';

$result_errors{'equivalent_nodes_defined_linked'} = '* E l9|@float `@samp{chap}\' previously defined
 @float `@samp{chap}\' previously defined

* EC l7|here is the previous definition as @node
 here is the previous definition as @node

* W l17|@ref to `@samp{chap}\', different from node name `chap\'
 warning: @ref to `@samp{chap}\', different from node name `chap\'

* W l1|Next pointer `@asis{chap}\' (for node `Top\') different from node name `chap\'
 warning: Next pointer `@asis{chap}\' (for node `Top\') different from node name `chap\'

* W l4|@menu entry node name `@strong{chap}\' different from node name `chap\'
 warning: @menu entry node name `@strong{chap}\' different from node name `chap\'

';

$result_floats{'equivalent_nodes_defined_linked'} = 'Figure: 1
 F
';

$result_nodes_list{'equivalent_nodes_defined_linked'} = '1|Top
 menus:
  @strong{chap}
 node_directions:
  next->chap
2|chap
 node_directions:
  up->Top
';

$result_sections_list{'equivalent_nodes_defined_linked'} = '';

$result_sectioning_root{'equivalent_nodes_defined_linked'} = '';

$result_headings_list{'equivalent_nodes_defined_linked'} = '';


$result_converted{'info'}->{'equivalent_nodes_defined_linked'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: chap,  Up: (dir)

* Menu:

* *chap*::


File: ,  Node: chap,  Up: Top

A figure

Figure

* Menu:

* Figure: ‘chap’.                        

   Ref to node *note chap::.

   Ref to @samp{chap} *note chap::.


Tag Table:
Node: Top27
Node: chap95

End Tag Table


Local Variables:
coding: utf-8
End:
');


$result_converted{'html'}->{'equivalent_nodes_defined_linked'} = '<!DOCTYPE html>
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

<link href="#Top" rel="start" title="Top">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
td.menu-entry-description {vertical-align: top; padding-left: 1em}
td.menu-entry-destination {vertical-align: top}
</style>


</head>

<body>
<a class="node-id" id="Top"></a><p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#chap" accesskey="n" rel="next">chap</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h1 class="node"><span>Top<a class="copiable-link" href="#Top"> &para;</a></span></h1>

<table class="menu">
<tr><td class="menu-entry-destination">&bull; <a href="#chap" accesskey="1"><strong class="strong">chap</strong></a>:</td><td class="menu-entry-description">
</td></tr>
</table>

<hr>
<a class="node-id" id="chap"></a><p class="nav-panel">
<span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">Top</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h4 class="node"><span>chap<a class="copiable-link" href="#chap"> &para;</a></span></h4>

<div class="float">
<p>A figure
</p><div class="type-number-float"><p><strong class="strong">Figure</strong></p></div></div>
<dl class="listoffloats">
</dl>

<p>Ref to node <a class="ref" href="#chap">chap</a>.
</p>
<p>Ref to @samp{chap} <a class="ref" href="#chap">chap</a>.
</p>


</body>
</html>
';

$result_converted_errors{'html'}->{'equivalent_nodes_defined_linked'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
