use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ref_in_preformatted'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C6 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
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
    |normalized_target:{chap-nnn-the-node-name}
     {normal_text:chap nnn the node name}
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
  *normal_command@example C3 l7
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C3
    {normal_text:Now }
    *normal_command@ref C1 l8
     *argument C4
     |node_content:A{1|2}
     |normalized_target:{chap-nnn-the-node-name}
      {ignorable_delimiter:{}
      {normal_text:chap nnn the\\n}
      {normal_text:node name}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 l10
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l12 {chap nnn the node name}
 |node_number:{2}
 |target_identifier:{chap-nnn-the-node-name}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap nnn the node name}
    {ignorable_leading_space:\\n}
';


$result_texis{'ref_in_preformatted'} = '@node Top

@menu
* chap nnn the node name::
@end menu

@example
Now @ref{chap nnn the
node name}
@end example

@node chap nnn the node name
';


$result_texts{'ref_in_preformatted'} = '
* chap nnn the node name::

Now chap nnn the
node name

';

$result_errors{'ref_in_preformatted'} = '';

$result_nodes_list{'ref_in_preformatted'} = '1|Top
 menus:
  chap nnn the node name
 node_directions:
  next->chap nnn the node name
2|chap nnn the node name
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'ref_in_preformatted'} = '';

$result_sectioning_root{'ref_in_preformatted'} = '';

$result_headings_list{'ref_in_preformatted'} = '';


$result_converted{'html_text'}->{'ref_in_preformatted'} = '<h1 class="node" id="Top"><span>Top<a class="copiable-link" href="#Top"> &para;</a></span></h1>


<div class="example">
<pre class="example-preformatted">Now <a class="ref" href="#chap-nnn-the-node-name">chap nnn the
node name</a>
</pre></div>

<hr>
<h4 class="node" id="chap-nnn-the-node-name"><span>chap nnn the node name<a class="copiable-link" href="#chap-nnn-the-node-name"> &para;</a></span></h4>
';

1;
