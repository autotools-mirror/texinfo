use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'test_fill_gaps_in_sectioning_insert_nodes'} = '*document_root C11
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |added_element:{1}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l1 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l3 {Chap}
 |added_element:{1}
 |node_number:{2}
 |target_identifier:{Chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C2 l3 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l5 {Section}
 |added_element:{1}
 |node_number:{3}
 |target_identifier:{Section}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Section}
    {ignorable_leading_space:\\n}
 *normal_command@section C2 l5 {Section}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Section}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 {@asis{} [+1+]}
 |added_element:{1}
 |node_number:{4}
 |target_identifier:{-_005b_002b1_002b_005d}
  *arguments_line C1
   *argument C4
    {ignorable_leading_space: }
    *normal_command@asis C1
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: [+1+]}
    {ignorable_leading_space:\\n}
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
 *normal_command@node C1 l7 {There}
 |added_element:{1}
 |node_number:{5}
 |target_identifier:{There}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:There}
    {ignorable_leading_space:\\n}
 *normal_command@subsubsection C1 l7 {There}
 |section_level:{4}
 |section_number:{5}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:There}
    {ignorable_leading_space:\\n}
';


$result_texis{'test_fill_gaps_in_sectioning_insert_nodes'} = '@node Top
@top top

@node Chap
@chapter Chap

@node Section
@section Section

@node @asis{} [+1+]
@unnumberedsubsec @asis{}

@node There
@subsubsection There
';


$result_texts{'test_fill_gaps_in_sectioning_insert_nodes'} = 'top
***

1 Chap
******

1.1 Section
===========


There
.....
';

$result_errors{'test_fill_gaps_in_sectioning_insert_nodes'} = '';

$result_nodes_list{'test_fill_gaps_in_sectioning_insert_nodes'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->Chap
2|Chap
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
3|Section
 associated_section: 1.1 Section
 associated_title_command: 1.1 Section
 node_directions:
  up->Chap
4|@asis{} [+1+]
 associated_section: @asis{}
 associated_title_command: @asis{}
 node_directions:
  up->Section
5|There
 associated_section: There
 associated_title_command: There
 node_directions:
  up->@asis{} [+1+]
';

$result_sections_list{'test_fill_gaps_in_sectioning_insert_nodes'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: Chap
 associated_node: Chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
 section_children:
  1|Section
3|Section
 associated_anchor_command: Section
 associated_node: Section
 section_directions:
  up->Chap
 section_children:
  1|@asis{}
4|@asis{}
 associated_anchor_command: @asis{} [+1+]
 associated_node: @asis{} [+1+]
 section_directions:
  up->Section
 section_children:
  1|There
5|There
 associated_anchor_command: There
 associated_node: There
 section_directions:
  up->@asis{}
';

$result_sectioning_root{'test_fill_gaps_in_sectioning_insert_nodes'} = 'level: -1
list:
 1|top
';

$result_headings_list{'test_fill_gaps_in_sectioning_insert_nodes'} = '';

1;
