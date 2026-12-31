use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'node_in_copying_not_closed'} = '*document_root C3
 *before_node_section C1
  *preamble C1
   *normal_command@copying C5 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    {empty_line:\\n}
    *paragraph C1
     {normal_text:This is an unterminatted copyright notice\\n}
    {empty_line:\\n}
    {empty_line:\\n}
 *normal_command@node C1 l6 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C3 l7 {Top section}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top section}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@insertcopying C1 l9
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
';


$result_texis{'node_in_copying_not_closed'} = '@copying

This is an unterminatted copyright notice


@node Top
@top Top section

@insertcopying
';


$result_texts{'node_in_copying_not_closed'} = 'Top section
***********

';

$result_errors{'node_in_copying_not_closed'} = '* E l6|@node seen before @end copying
 @node seen before @end copying

';

$result_nodes_list{'node_in_copying_not_closed'} = '1|Top
 associated_section: Top section
 associated_title_command: Top section
';

$result_sections_list{'node_in_copying_not_closed'} = '1|Top section
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'node_in_copying_not_closed'} = 'level: -1
list:
 1|Top section
';

$result_headings_list{'node_in_copying_not_closed'} = '';

1;
