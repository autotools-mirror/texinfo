use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '*document_root C5
 *before_node_section C1
  *preamble
 *normal_command@node C4 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:Top node\\n}
  *normal_command@menu C4 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l4
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap-node}
     {normal_text:chap node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{third-node}
     {normal_text:third node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l6
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C4 l8 {chap node}
 |node_number:{2}
 |target_identifier:{chap-node}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:chap node}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{third-node}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:third node}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:Top}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:second node\\n}
  {empty_line:\\n}
 *normal_command@node C1 l12 {third node}
 |node_number:{3}
 |target_identifier:{third-node}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:third node}
   *argument C1
    {ignorable_delimiter:,}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{chap-node}
    {ignorable_delimiter:,}
    {normal_text:chap node}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@subsection C1 l13 {subsection}
 |section_heading_number:{1}
 |section_level:{3}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:subsection}
    {ignorable_leading_space:\\n}
';


$result_texis{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '@node Top
Top node
@menu
* chap node::
* third node::
@end menu

@node chap node, third node,Top,Top

second node

@node third node,,chap node,Top
@subsection subsection
';


$result_texts{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = 'Top node
* chap node::
* third node::


second node

1 subsection
------------
';

$result_errors{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '';

$result_nodes_list{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '1|Top
 menus:
  chap node
  third node
 node_directions:
  next->chap node
2|chap node
 node_directions:
  next->third node
  prev->Top
  up->Top
3|third node
 associated_section: 1 subsection
 associated_title_command: 1 subsection
 node_directions:
  prev->chap node
  up->Top
';

$result_sections_list{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '1|subsection
 associated_anchor_command: third node
 associated_node: third node
';

$result_sectioning_root{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = 'level: 2
list:
 1|subsection
';

$result_headings_list{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '';

$result_converted_errors{'file_html'}->{'nodes_after_top_before_section_texi2html_use_nodes_chapter'} = '* W nodes_after_top_before_section_texi2html_use_nodes_chapter.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
