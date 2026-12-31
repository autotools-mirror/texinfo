use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'unknown_node_direction_novalidate'} = '*document_root C2
 *before_node_section C1
  *preamble C2
   *normal_command@novalidate C1 l1
    *line_following_arg C1
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l3 {one arg2}
 |node_number:{1}
 |target_identifier:{one-arg2}
  *arguments_line C2
   *argument C2
    {ignorable_leading_space: }
    {normal_text:one arg2}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{two-arg}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:two arg}
    {ignorable_space_after:\\n}
';


$result_texis{'unknown_node_direction_novalidate'} = '@novalidate

@node one arg2, two arg
';


$result_texts{'unknown_node_direction_novalidate'} = '
';

$result_errors{'unknown_node_direction_novalidate'} = '';

$result_nodes_list{'unknown_node_direction_novalidate'} = '1|one arg2
';

$result_sections_list{'unknown_node_direction_novalidate'} = '';

$result_sectioning_root{'unknown_node_direction_novalidate'} = '';

$result_headings_list{'unknown_node_direction_novalidate'} = '';

1;
