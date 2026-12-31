use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'test_fill_gaps_in_sectioning'} = '*document_root C6
 *before_node_section C1
  *preamble
 *normal_command@top C2 l1 {top}
 |section_level:{0}
 |section_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@chapter C2 l3 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
 |target_identifier:{Chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@section C2 l5 {Section}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{3}
 |target_identifier:{Section}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Section}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@unnumberedsubsec C2 {@asis{}}
 |section_level:{3}
 |section_number:{4}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    *normal_command@asis C1
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@subsubsection C1 l7 {There}
 |section_level:{4}
 |section_number:{5}
 |target_identifier:{There}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:There}
    {ignorable_leading_space:\\n}
';


$result_texis{'test_fill_gaps_in_sectioning'} = '@top top

@chapter Chap

@section Section

@unnumberedsubsec @asis{}

@subsubsection There
';


$result_texts{'test_fill_gaps_in_sectioning'} = 'top
***

1 Chap
******

1.1 Section
===========


There
.....
';

$result_errors{'test_fill_gaps_in_sectioning'} = '';

$result_nodes_list{'test_fill_gaps_in_sectioning'} = '';

$result_sections_list{'test_fill_gaps_in_sectioning'} = '1|top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
 section_children:
  1|Section
3|Section
 section_directions:
  up->Chap
 section_children:
  1|@asis{}
4|@asis{}
 section_directions:
  up->Section
 section_children:
  1|There
5|There
 section_directions:
  up->@asis{}
';

$result_sectioning_root{'test_fill_gaps_in_sectioning'} = 'level: -1
list:
 1|top
';

$result_headings_list{'test_fill_gaps_in_sectioning'} = '';

1;
