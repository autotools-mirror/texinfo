use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'non_automatic_top_node_up_and_url'} = 'U0 unit{C3}{N:Top}{s:@top internal top node up}
unit_directions:D[next->[U1]]
UNIT_DIRECTIONS
This: [U0]
Forward: [U1]
NodeNext: [U1]
NodeForward: [U1]
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C4
   *line_arg C2
    {ignorable_leading_space: }
    {normal_text:Top}
   *line_arg C3
   |node_content:A{2|2}
   |normalized_target:{chap}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:chap}
   *line_arg C4
   |node_content:A{2|3}
   |normalized_target:{GNU-manuals}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    *normal_command@acronym C2 l1
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:GNU}
     *brace_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      *normal_command@acronym C1 l1
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:GNU}
        {ignorable_delimiter:}}
      {normal_text:\'s Not Unix}
      {ignorable_delimiter:}}
    {normal_text: manuals}
   *line_arg C5
   |node_content:A{2|3}
   |normalized_target:{GNU-manuals}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    *normal_command@acronym C2 l1
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:GNU}
     *brace_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      *normal_command@acronym C1 l1
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:GNU}
        {ignorable_delimiter:}}
      {normal_text:\'s Not Unix}
      {ignorable_delimiter:}}
    {normal_text: manuals}
    {ignorable_space_after:\\n}
 *normal_command@top C4 l2 {internal top node up}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:internal top node up}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l4
   *arguments_line C1
    *line_arg C1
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
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
U1 unit{C1}{N:chap}
unit_directions:D[prev->[U0]]
UNIT_DIRECTIONS
This: [U1]
Back: [U0]
FastBack: [U0]
NodePrev: [U0]
NodeBack: [U0]
 *normal_command@node C1 l8 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C4
   *line_arg C2
    {ignorable_leading_space: }
    {normal_text:chap}
   *line_arg C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *line_arg C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *line_arg C5
   |node_content:A{2|3}
   |normalized_target:{GNU-manuals}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    *normal_command@acronym C2 l8
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:GNU}
     *brace_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      *normal_command@acronym C1 l8
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:GNU}
        {ignorable_delimiter:}}
      {normal_text:\'s Not Unix}
      {ignorable_delimiter:}}
    {normal_text: manuals}
    {ignorable_space_after:\\n}
';


$result_texis{'non_automatic_top_node_up_and_url'} = '@node Top, chap, @acronym{GNU, @acronym{GNU}\'s Not Unix} manuals, @acronym{GNU, @acronym{GNU}\'s Not Unix} manuals
@top internal top node up

@menu
* chap::
@end menu

@node chap, , Top, @acronym{GNU, @acronym{GNU}\'s Not Unix} manuals
';


$result_texts{'non_automatic_top_node_up_and_url'} = 'internal top node up
********************

* chap::

';

$result_errors{'non_automatic_top_node_up_and_url'} = '* E l1|Prev reference to nonexistent `@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals\'
 Prev reference to nonexistent `@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals\'

* E l1|Up reference to nonexistent `@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals\'
 Up reference to nonexistent `@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals\'

* E l8|Up reference to nonexistent `@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals\'
 Up reference to nonexistent `@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals\'

';

$result_nodes_list{'non_automatic_top_node_up_and_url'} = '1|Top
 associated_section: internal top node up
 associated_title_command: internal top node up
 menus:
  chap
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'non_automatic_top_node_up_and_url'} = '1|internal top node up
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'non_automatic_top_node_up_and_url'} = 'level: -1
list:
 1|internal top node up
';

$result_headings_list{'non_automatic_top_node_up_and_url'} = '';


$result_converted{'info'}->{'non_automatic_top_node_up_and_url'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: chap,  Up: @acronym{GNU, @acronym{GNU}\'s Not Unix} manuals

internal top node up
********************

* Menu:

* chap::


File: ,  Node: chap,  Prev: Top


Tag Table:
Node: Top27
Node: chap178

End Tag Table


Local Variables:
coding: utf-8
End:
');


$result_converted{'html'}->{'non_automatic_top_node_up_and_url'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>internal top node up</title>

<meta name="description" content="internal top node up">
<meta name="keywords" content="internal top node up">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<link href="#Top" rel="start" title="Top">
<link href="https://www.gnu.org/manual/" rel="up" title="@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
</style>


</head>

<body>
<div class="top-level-extent" id="Top">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#chap" accesskey="n" rel="next">chap</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="https://www.gnu.org/manual/" accesskey="u" rel="up">@acronym{GNU, @acronym{GNU}\'s Not Unix} manuals</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h1 class="top" id="internal-top-node-up"><span>internal top node up<a class="copiable-link" href="#internal-top-node-up"> &para;</a></span></h1>


<hr>
<a class="node-id" id="chap"></a><p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">internal top node up</a></span></span><span class="nav-button"> &nbsp; </span></p>
<h4 class="node"><span>chap<a class="copiable-link" href="#chap"> &para;</a></span></h4>
</div>



</body>
</html>
';

1;
