use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'float_in_style_command'} = '*document_root C1
 *before_node_section C3
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:\\n}
  *normal_command@float C5 l2
  |float_number:{1}
  |float_type:{A}
  |global_command_number:{1}
  |target_identifier:{B}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:A}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:B}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:in float\\n}
   *normal_command@caption C1 l4
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:Caption}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l5
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
';


$result_texis{'float_in_style_command'} = '@code{
@float A, B
in float
@caption{Caption}
@end float
';


$result_texts{'float_in_style_command'} = '
A, B
in float
';

$result_errors{'float_in_style_command'} = '* E l1|@code missing closing brace
 @code missing closing brace

* E l6|misplaced }
 misplaced }

';

$result_floats{'float_in_style_command'} = 'A: 1
 F1: {B}
  C: Caption
';

$result_nodes_list{'float_in_style_command'} = '';

$result_sections_list{'float_in_style_command'} = '';

$result_sectioning_root{'float_in_style_command'} = '';

$result_headings_list{'float_in_style_command'} = '';

1;
