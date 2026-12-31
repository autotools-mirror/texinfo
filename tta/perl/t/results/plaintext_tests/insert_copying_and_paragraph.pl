use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'insert_copying_and_paragraph'} = '*document_root C1
 *before_node_section C3
  *preamble C2
   *normal_command@copying C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:In copying.\\n}
    *normal_command@end C1 l3
    |text_arg:{copying}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:Insertcopying\\n}
  *normal_command@insertcopying C1 l6
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
';


$result_texis{'insert_copying_and_paragraph'} = '@copying
In copying.
@end copying

Insertcopying
@insertcopying
';


$result_texts{'insert_copying_and_paragraph'} = '
Insertcopying
';

$result_errors{'insert_copying_and_paragraph'} = '';

$result_nodes_list{'insert_copying_and_paragraph'} = '';

$result_sections_list{'insert_copying_and_paragraph'} = '';

$result_sectioning_root{'insert_copying_and_paragraph'} = '';

$result_headings_list{'insert_copying_and_paragraph'} = '';


$result_converted{'plaintext'}->{'insert_copying_and_paragraph'} = 'Insertcopying
   In copying.
';

1;
