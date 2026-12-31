use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'a_comma_after_node'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C3 l1 {Commands}
 |node_number:{1}
 |target_identifier:{Commands}
  *arguments_line C3
   *argument C2
    {ignorable_leading_space: }
    {normal_text:Commands}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{Requirements}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Requirements}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Nodes-and-Menus}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Nodes and Menus}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:A comma in text, end.\\n}
';


$result_texis{'a_comma_after_node'} = '@node Commands, Requirements, Nodes and Menus

A comma in text, end.
';


$result_texts{'a_comma_after_node'} = '
A comma in text, end.
';

$result_errors{'a_comma_after_node'} = '* E l1|Next reference to nonexistent `Requirements\'
 Next reference to nonexistent `Requirements\'

* E l1|Prev reference to nonexistent `Nodes and Menus\'
 Prev reference to nonexistent `Nodes and Menus\'

';

$result_nodes_list{'a_comma_after_node'} = '1|Commands
';

$result_sections_list{'a_comma_after_node'} = '';

$result_sectioning_root{'a_comma_after_node'} = '';

$result_headings_list{'a_comma_after_node'} = '';

1;
