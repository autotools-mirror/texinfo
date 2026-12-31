use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_math'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C6 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Some }
   *normal_command@math C1 l3
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:A + B }
     *normal_command@anchor C1 l3
     |target_identifier:{in-math}
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in math}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text: and after.\\n}
  {empty_line:\\n}
  *normal_command@displaymath C11 l5
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   {normal_text:f(x) = }
   *normal_command@anchor C1 l6
   |target_identifier:{equal-point}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:equal point}
     {ignorable_delimiter:}}
   {ignorable_leading_space: }
   {normal_text:\\frac}
   *balanced_braces C1 l6
    {normal_text:{a}}
   *balanced_braces C1 l6
    {normal_text:{b}}
   {normal_text: }
   *normal_command@anchor C1 l6
   |target_identifier:{displm-point}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:displm point}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l7
   |text_arg:{displaymath}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:displaymath}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
';


$result_texis{'anchor_in_math'} = '@node Top

Some @math{A + B @anchor{in math}} and after.

@displaymath
f(x) = @anchor{equal point} \\frac{a}{b} @anchor{displm point}
@end displaymath

';


$result_texts{'anchor_in_math'} = '
Some A + B  and after.

f(x) = \\frac{a}{b} 
';

$result_errors{'anchor_in_math'} = '* W l3|@anchor should not appear anywhere inside @math
 warning: @anchor should not appear anywhere inside @math

';

$result_nodes_list{'anchor_in_math'} = '1|Top
';

$result_sections_list{'anchor_in_math'} = '';

$result_sectioning_root{'anchor_in_math'} = '';

$result_headings_list{'anchor_in_math'} = '';


$result_converted{'info'}->{'anchor_in_math'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

Some A + B and after.

f(x) = \\frac{a}{b}


Tag Table:
Node: Top27
Ref: in math71
Ref: equal point90
Ref: displm point102

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
