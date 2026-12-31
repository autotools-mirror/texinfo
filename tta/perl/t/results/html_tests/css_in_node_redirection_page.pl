use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'css_in_node_redirection_page'} = '*document_root C3
 *before_node_section C1
  *preamble C2
   *normal_command@documentlanguage C1 l1
   |global_command_number:{1}
   |text_arg:{en}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:en}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C3 l4 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@sansserif C1 l6
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:SANS}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@anchor C1 l7
   |target_identifier:{spot}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:spot}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
';


$result_texis{'css_in_node_redirection_page'} = '@documentlanguage en

@node Top
@top top

@sansserif{SANS}.
@anchor{spot}
';


$result_texts{'css_in_node_redirection_page'} = '
top
***

SANS.
';

$result_errors{'css_in_node_redirection_page'} = '';

$result_nodes_list{'css_in_node_redirection_page'} = '1|Top
 associated_section: top
 associated_title_command: top
';

$result_sections_list{'css_in_node_redirection_page'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'css_in_node_redirection_page'} = 'level: -1
list:
 1|top
';

$result_headings_list{'css_in_node_redirection_page'} = '';

1;
