use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'next_no_prev_to_node'} = '*document_root C4
 *before_node_section C1
  *preamble
 *normal_command@node C4 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C4 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l4
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap-first-node}
     {normal_text:chap first node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{no-return}
     {normal_text:no return}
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
 *normal_command@node C2 l8 {chap first node}
 |node_number:{2}
 |target_identifier:{chap-first-node}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:chap first node}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{no-return}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:no return}
   *argument C1
    {ignorable_delimiter:,}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l10 {no return}
 |node_number:{3}
 |target_identifier:{no-return}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:no return}
   *argument C1
    {ignorable_delimiter:,}
   *argument C1
    {ignorable_delimiter:,}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space: \\n}
';


$result_texis{'next_no_prev_to_node'} = '@node Top

@menu
* chap first node::
* no return::
@end menu

@node chap first node, no return,, Top

@node no return,,, Top 
';


$result_texts{'next_no_prev_to_node'} = '
* chap first node::
* no return::


';

$result_errors{'next_no_prev_to_node'} = '';

$result_nodes_list{'next_no_prev_to_node'} = '1|Top
 menus:
  chap first node
  no return
 node_directions:
  next->chap first node
2|chap first node
 node_directions:
  next->no return
  up->Top
3|no return
 node_directions:
  up->Top
';

$result_sections_list{'next_no_prev_to_node'} = '';

$result_sectioning_root{'next_no_prev_to_node'} = '';

$result_headings_list{'next_no_prev_to_node'} = '';


$result_converted{'xml'}->{'next_no_prev_to_node'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap first node</nodenext></node>

<menu endspaces=" ">
<menuentry>* <menunode>chap first node</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>no return</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry></menu>

<node identifier="chap-first-node"><nodename> chap first node</nodename><nodenext> no return</nodenext><nodeprev></nodeprev><nodeup> Top</nodeup></node>

<node identifier="no-return"><nodename> no return</nodename><nodenext></nodenext><nodeprev></nodeprev><nodeup> Top</nodeup></node>
';

1;
