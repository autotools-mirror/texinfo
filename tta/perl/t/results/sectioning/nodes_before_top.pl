use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nodes_before_top'} = '*document_root C7
 *before_node_section C1
  *preamble
 *normal_command@node C4 l1 {first}
 |node_number:{1}
 |target_identifier:{first}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:first}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C5
   |manual_content:A{2|2}
    {ignorable_delimiter:,}
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l4
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node-in-menu-before-top}
     {normal_text:node in menu before top}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l5
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l7 {node in menu before top}
 |node_number:{2}
 |target_identifier:{node-in-menu-before-top}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:node in menu before top}
   *argument C1
    {ignorable_delimiter:,}
   *argument C1
    {ignorable_delimiter:,}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{first}
    {ignorable_delimiter:,}
    {normal_text:first}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l9 {Top}
 |node_number:{3}
 |target_identifier:{Top}
  *arguments_line C3
   *argument C2
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C1
    {ignorable_delimiter:,}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{first}
    {ignorable_delimiter:,}
    {normal_text:first}
    {ignorable_leading_space:\\n}
 *normal_command@top C4 l10 {top section}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top section}
    {ignorable_leading_space: \\n}
  {empty_line:\\n}
  *normal_command@menu C3 l12
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l13
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{second-node}
     {normal_text:second node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l14
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l16 {second node}
 |node_number:{4}
 |target_identifier:{second-node}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:second node}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C1 l17 {a chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a chapter}
    {ignorable_leading_space:\\n}
';


$result_texis{'nodes_before_top'} = '@node first, Top, ,(dir)

@menu
* node in menu before top::
@end menu

@node node in menu before top,,,first

@node Top,,first
@top top section 

@menu
* second node::
@end menu

@node second node
@chapter a chapter
';


$result_texts{'nodes_before_top'} = '
* node in menu before top::


top section
***********

* second node::

1 a chapter
***********
';

$result_errors{'nodes_before_top'} = '* W l1|node `first\' not in menu
 warning: node `first\' not in menu

';

$result_nodes_list{'nodes_before_top'} = '1|first
 menus:
  node in menu before top
 node_directions:
  next->Top
  up->(dir)
2|node in menu before top
 node_directions:
  up->first
3|Top
 associated_section: top section
 associated_title_command: top section
 menus:
  second node
 node_directions:
  prev->first
4|second node
 associated_section: 1 a chapter
 associated_title_command: 1 a chapter
 node_directions:
  up->Top
';

$result_sections_list{'nodes_before_top'} = '1|top section
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->a chapter
 section_children:
  1|a chapter
2|a chapter
 associated_anchor_command: second node
 associated_node: second node
 section_directions:
  up->top section
 toplevel_directions:
  prev->top section
  up->top section
';

$result_sectioning_root{'nodes_before_top'} = 'level: -1
list:
 1|top section
';

$result_headings_list{'nodes_before_top'} = '';


$result_converted{'latex_text'}->{'nodes_before_top'} = '\\begin{document}
\\label{anchor:first}%


\\label{anchor:node-in-menu-before-top}%

\\label{anchor:Top}%
\\Texinfochapter{{a chapter}}
\\label{anchor:second-node}%
';

1;
