use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'node_referenced_in_ref'} = '*document_root C4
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
    |normalized_target:{chap-first-level-node}
     {normal_text:chap first level node}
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
  *paragraph C2
   *normal_command@ref C1 l7
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{second-level-node}
     {ignorable_delimiter:{}
     {normal_text:second level node}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
 *normal_command@node C2 l9 {chap first level node}
 |node_number:{2}
 |target_identifier:{chap-first-level-node}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap first level node}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l11 {second level node}
 |node_number:{3}
 |target_identifier:{second-level-node}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:second level node}
    {ignorable_leading_space:\\n}
';


$result_texis{'node_referenced_in_ref'} = '@node Top

@menu
* chap first level node::
@end menu

@ref{second level node}.

@node chap first level node

@node second level node
';


$result_texts{'node_referenced_in_ref'} = '
* chap first level node::

second level node.


';

$result_errors{'node_referenced_in_ref'} = '* W l11|node `second level node\' not in menu
 warning: node `second level node\' not in menu

';

$result_nodes_list{'node_referenced_in_ref'} = '1|Top
 menus:
  chap first level node
 node_directions:
  next->chap first level node
2|chap first level node
 node_directions:
  prev->Top
  up->Top
3|second level node
';

$result_sections_list{'node_referenced_in_ref'} = '';

$result_sectioning_root{'node_referenced_in_ref'} = '';

$result_headings_list{'node_referenced_in_ref'} = '';

1;
