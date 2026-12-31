use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'double_copying'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   *normal_command@copying C6 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    {empty_line:\\n}
    *paragraph C1
     {normal_text:This is a copyright notice\\n}
    {empty_line:\\n}
    *normal_command@copying C3 l5
     *arguments_line C1
      *argument C1
       {ignorable_leading_space:\\n}
     *paragraph C1
      {normal_text:And a second one (?)\\n}
     *normal_command@end C1 l7
     |text_arg:{copying}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:copying}
       {ignorable_leading_space:\\n}
    *normal_command@end C1 l8
    |text_arg:{copying}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_leading_space:\\n}
';


$result_texis{'double_copying'} = '@copying

This is a copyright notice

@copying
And a second one (?)
@end copying
@end copying
';


$result_texts{'double_copying'} = '';

$result_errors{'double_copying'} = '* W l5|@copying should not appear in @copying block
 warning: @copying should not appear in @copying block

* W l5|multiple @copying
 warning: multiple @copying

';

$result_nodes_list{'double_copying'} = '';

$result_sections_list{'double_copying'} = '';

$result_sectioning_root{'double_copying'} = '';

$result_headings_list{'double_copying'} = '';

1;
