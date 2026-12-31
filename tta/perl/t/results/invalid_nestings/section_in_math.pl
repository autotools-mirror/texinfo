use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'section_in_math'} = '*document_root C3
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *paragraph C2
   {normal_text:Some }
   *normal_command@math C1 l2
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:aa }
     *balanced_braces C3 l2
      {normal_text:{x^2\\n}
      {empty_line:\\n}
      {normal_text:}}
 *normal_command@section C3 l4 {sec1}
 |section_heading_number:{1}
 |section_level:{2}
 |section_number:{1}
 |target_identifier:{sec1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:sec1}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   {normal_text:More }
   *normal_command@math C1 l6
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {normal_text:in math}
     {ignorable_leading_space:\\n}
     {empty_line:\\n}
 *normal_command@section C1 l8 {sec2}
 |section_heading_number:{2}
 |section_level:{2}
 |section_number:{2}
 |target_identifier:{sec2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:sec2}
    {ignorable_leading_space:\\n}
';


$result_texis{'section_in_math'} = '
Some @math{aa {x^2

}@section sec1

More @math{ in math

@section sec2
';


$result_texts{'section_in_math'} = 'Some aa {x^2

}1 sec1
======

More in math
2 sec2
======
';

$result_errors{'section_in_math'} = '* W l4|@section should not appear anywhere inside @math
 warning: @section should not appear anywhere inside @math

* E l2|misplaced {
 misplaced {

* E l2|@section seen before @math closing brace
 @section seen before @math closing brace

* W l8|@section should not appear anywhere inside @math
 warning: @section should not appear anywhere inside @math

* E l6|@section seen before @math closing brace
 @section seen before @math closing brace

';

$result_nodes_list{'section_in_math'} = '';

$result_sections_list{'section_in_math'} = '1|sec1
 section_directions:
  next->sec2
 toplevel_directions:
  next->sec2
2|sec2
 section_directions:
  prev->sec1
 toplevel_directions:
  prev->sec1
';

$result_sectioning_root{'section_in_math'} = 'level: 1
list:
 1|sec1
 2|sec2
';

$result_headings_list{'section_in_math'} = '';

1;
