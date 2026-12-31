use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'float_without_type'} = '*document_root C2
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble
 *normal_command@node C5 l2 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C3 l4
  |float_type:{a}
  |global_command_number:{1}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:a}
    *argument C2
     {ignorable_delimiter:,}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:aa\\n}
   *normal_command@end C1 l6
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l8
  |float_type:{a}
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a}
    {ignorable_leading_space:\\n}
';


$result_texis{'float_without_type'} = '
@node Top

@float a,
aa
@end float

@listoffloats a
';


$result_texts{'float_without_type'} = '
a
aa

';

$result_errors{'float_without_type'} = '';

$result_floats{'float_without_type'} = 'a: 1
 F
';

$result_nodes_list{'float_without_type'} = '1|Top
';

$result_sections_list{'float_without_type'} = '';

$result_sectioning_root{'float_without_type'} = '';

$result_headings_list{'float_without_type'} = '';


$result_converted{'info'}->{'float_without_type'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

aa

a

* Menu:



Tag Table:
Node: Top27

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
