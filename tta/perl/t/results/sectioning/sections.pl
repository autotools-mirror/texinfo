use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'sections'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@chapter C1 l1 {a chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{1}
 |target_identifier:{a-chapter}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a chapter}
    {ignorable_leading_space:\\n}
';


$result_texis{'sections'} = '@chapter a chapter
';


$result_texts{'sections'} = '1 a chapter
***********
';

$result_errors{'sections'} = '';

$result_nodes_list{'sections'} = '';

$result_sections_list{'sections'} = '1|a chapter
';

$result_sectioning_root{'sections'} = 'level: 0
list:
 1|a chapter
';

$result_headings_list{'sections'} = '';

1;
