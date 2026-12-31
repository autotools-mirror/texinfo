use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'two_nodes_at_the_end_texi2html'} = '*document_root C7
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
 *normal_command@top C4 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C5 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter-1}
     {normal_text:chapter 1}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l6
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node-after-chapter-1}
     {normal_text:node after chapter 1}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l7
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{last-node-in-chapter-1}
     {normal_text:last node in chapter 1}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l8
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l10 {chapter 1}
 |node_number:{2}
 |target_identifier:{chapter-1}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:chapter 1}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{node-after-chapter-1}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:node after chapter 1}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C2 l11 {chapter c1}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter c1}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C4 l13 {node after chapter 1}
 |node_number:{3}
 |target_identifier:{node-after-chapter-1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:node after chapter 1}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:in node after chapter 1\\n}
  {empty_line:\\n}
 *normal_command@node C1 l17 {last node in chapter 1}
 |node_number:{4}
 |target_identifier:{last-node-in-chapter-1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:last node in chapter 1}
    {ignorable_leading_space:\\n}
';


$result_texis{'two_nodes_at_the_end_texi2html'} = '@node Top
@top top

@menu
* chapter 1::
* node after chapter 1::
* last node in chapter 1::
@end menu

@node chapter 1, node after chapter 1, Top, Top
@chapter chapter c1

@node node after chapter 1

in node after chapter 1

@node last node in chapter 1
';


$result_texts{'two_nodes_at_the_end_texi2html'} = 'top
***

* chapter 1::
* node after chapter 1::
* last node in chapter 1::

1 chapter c1
************


in node after chapter 1

';

$result_errors{'two_nodes_at_the_end_texi2html'} = '* W l7|unexpected node `last node in chapter 1\' in menu
 warning: unexpected node `last node in chapter 1\' in menu

';

$result_nodes_list{'two_nodes_at_the_end_texi2html'} = '1|Top
 associated_section: top
 associated_title_command: top
 menus:
  chapter 1
  node after chapter 1
  last node in chapter 1
 node_directions:
  next->chapter 1
2|chapter 1
 associated_section: 1 chapter c1
 associated_title_command: 1 chapter c1
 node_directions:
  next->node after chapter 1
  prev->Top
  up->Top
3|node after chapter 1
 node_directions:
  next->last node in chapter 1
  prev->chapter 1
  up->Top
4|last node in chapter 1
 node_directions:
  prev->node after chapter 1
  up->Top
';

$result_sections_list{'two_nodes_at_the_end_texi2html'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chapter c1
 section_children:
  1|chapter c1
2|chapter c1
 associated_anchor_command: chapter 1
 associated_node: chapter 1
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'two_nodes_at_the_end_texi2html'} = 'level: -1
list:
 1|top
';

$result_headings_list{'two_nodes_at_the_end_texi2html'} = '';

1;
