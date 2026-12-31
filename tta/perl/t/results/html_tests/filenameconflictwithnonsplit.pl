use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'filenameconflictwithnonsplit'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C5 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l4
  |target_identifier:{filenameconflictwithnonsplit}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:filenameconflictwithnonsplit}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'filenameconflictwithnonsplit'} = '@node Top
@top top

@anchor{filenameconflictwithnonsplit}

';


$result_texts{'filenameconflictwithnonsplit'} = 'top
***


';

$result_errors{'filenameconflictwithnonsplit'} = '';

$result_nodes_list{'filenameconflictwithnonsplit'} = '1|Top
 associated_section: top
 associated_title_command: top
';

$result_sections_list{'filenameconflictwithnonsplit'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'filenameconflictwithnonsplit'} = 'level: -1
list:
 1|top
';

$result_headings_list{'filenameconflictwithnonsplit'} = '';

1;
