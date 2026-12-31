use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_caption'} = '*document_root C2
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
  *normal_command@float C5 l4
  |float_number:{1}
  |float_type:{a}
  |global_command_number:{1}
  |target_identifier:{b}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:a}
    *argument C3
     {ignorable_delimiter:,}
     {normal_text:b}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:aa\\n}
   *normal_command@caption C1 l6
    *argument C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l7
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l9
  |float_type:{a}
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a}
    {ignorable_leading_space:\\n}
';


$result_texis{'empty_caption'} = '
@node Top

@float a,b
aa
@caption{}
@end float

@listoffloats a
';


$result_texts{'empty_caption'} = '
a, b
aa

';

$result_errors{'empty_caption'} = '';

$result_floats{'empty_caption'} = 'a: 1
 F1: {b}
  C(E)
';

$result_nodes_list{'empty_caption'} = '1|Top
';

$result_sections_list{'empty_caption'} = '';

$result_sectioning_root{'empty_caption'} = '';

$result_headings_list{'empty_caption'} = '';


$result_converted{'info'}->{'empty_caption'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

aa

a 1: 

* Menu:

* a 1: b.                                


Tag Table:
Node: Top27
Ref: b61

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
