use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'contents_at_end_document'} = '*document_root C4
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l2 {contents at end document}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:contents at end document}
    {ignorable_space_after: \\n}
  {empty_line:\\n}
 *normal_command@chapter C3 l4 {chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@contents C1 l6
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
';


$result_texis{'contents_at_end_document'} = '@node Top
@top contents at end document 

@chapter chap

@contents
';


$result_texts{'contents_at_end_document'} = 'contents at end document
************************

1 chap
******

';

$result_errors{'contents_at_end_document'} = '';

$result_nodes_list{'contents_at_end_document'} = '1|Top
 associated_section: contents at end document
 associated_title_command: contents at end document
';

$result_sections_list{'contents_at_end_document'} = '1|contents at end document
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chap
 section_children:
  1|chap
2|chap
 section_directions:
  up->contents at end document
 toplevel_directions:
  prev->contents at end document
  up->contents at end document
';

$result_sectioning_root{'contents_at_end_document'} = 'level: -1
list:
 1|contents at end document
';

$result_headings_list{'contents_at_end_document'} = '';

1;
