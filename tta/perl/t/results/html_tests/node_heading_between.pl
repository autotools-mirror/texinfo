use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'node_heading_between'} = '*document_root C6
 *before_node_section C1
  *preamble C1
   *normal_command@settitle C1 l1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:node heading between}
     {ignorable_leading_space:\\n}
 *normal_command@node C1 l2 {Chapter}
 |node_number:{1}
 |target_identifier:{Chapter}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C2 l3 {Chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C3 l5 {Topic}
 |node_number:{2}
 |target_identifier:{Topic}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Topic}
    {ignorable_leading_space:\\n}
  *normal_command@subsubheading C1 l6
  |global_command_number:{1}
  |heading_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Topic}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l8 {Section}
 |node_number:{3}
 |target_identifier:{Section}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Section}
    {ignorable_leading_space:\\n}
 *normal_command@section C3 l9 {Section}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Section}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C1 l11
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Topic}
     {ignorable_delimiter:{}
     {normal_text:Topic}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'node_heading_between'} = '@settitle node heading between
@node Chapter
@chapter Chapter

@node Topic
@subsubheading Topic

@node Section
@section Section

@xref{Topic}
';


$result_texts{'node_heading_between'} = '1 Chapter
*********

Topic
.....

1.1 Section
===========

Topic
';

$result_errors{'node_heading_between'} = '';

$result_nodes_list{'node_heading_between'} = '1|Chapter
 associated_section: 1 Chapter
 associated_title_command: 1 Chapter
2|Topic
 associated_title_command: @subsubheading Topic
3|Section
 associated_section: 1.1 Section
 associated_title_command: 1.1 Section
 node_directions:
  up->Chapter
';

$result_sections_list{'node_heading_between'} = '1|Chapter
 associated_anchor_command: Chapter
 associated_node: Chapter
 section_children:
  1|Section
2|Section
 associated_anchor_command: Section
 associated_node: Section
 section_directions:
  up->Chapter
';

$result_sectioning_root{'node_heading_between'} = 'level: 0
list:
 1|Chapter
';

$result_headings_list{'node_heading_between'} = '1|Topic
 associated_anchor_command: Topic
';

1;
