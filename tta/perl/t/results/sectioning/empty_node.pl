use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_node'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C2 l1
  *arguments_line C1
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l3
  *arguments_line C4
   *argument C1
    {ignorable_leading_space: }
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{next}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:next}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{prev}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:prev}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{up}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:up}
    {ignorable_leading_space:\\n}
';


$result_texis{'empty_node'} = '@node

@node , next, prev, up
';


$result_texts{'empty_node'} = '
';

$result_errors{'empty_node'} = '* E l1|empty argument in @node
 empty argument in @node

* E l3|empty argument in @node
 empty argument in @node

';

$result_nodes_list{'empty_node'} = '';

$result_sections_list{'empty_node'} = '';

$result_sectioning_root{'empty_node'} = '';

$result_headings_list{'empty_node'} = '';

1;
