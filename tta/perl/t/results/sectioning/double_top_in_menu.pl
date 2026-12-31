use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'double_top_in_menu'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C5 l1 {ToP}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C2
   *argument C2
    {ignorable_leading_space: }
    {normal_text:ToP}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:Top node\\n}
  {empty_line:\\n}
  *normal_command@menu C4 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Top}
     {normal_text:top}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l6
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Top}
     {normal_text:TOP}
    {normal_text::: }
    *menu_entry_description C1
     *preformatted C1
      {normal_text:myself\\n}
   *normal_command@end C1 l7
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l9 {top}
 |node_number:{2}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:top}
   *argument C1
    {ignorable_delimiter:,}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:ToP}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:second node.\\n}
';


$result_texis{'double_top_in_menu'} = '@node ToP, top
Top node

@menu
* top::
* TOP:: myself
@end menu

@node top,,ToP,Top
second node.
';


$result_texts{'double_top_in_menu'} = 'Top node

* top::
* TOP:: myself

second node.
';

$result_errors{'double_top_in_menu'} = '* E l9|@node `top\' previously defined
 @node `top\' previously defined

* EC l1|here is the previous definition as @node
 here is the previous definition as @node

* W l1|Next pointer `top\' (for node `ToP\') different from node name `ToP\'
 warning: Next pointer `top\' (for node `ToP\') different from node name `ToP\'

* W l9|Up pointer `Top\' (for node `top\') different from node name `ToP\'
 warning: Up pointer `Top\' (for node `top\') different from node name `ToP\'

* W l5|@menu entry node name `top\' different from node name `ToP\'
 warning: @menu entry node name `top\' different from node name `ToP\'

* W l6|@menu entry node name `TOP\' different from node name `ToP\'
 warning: @menu entry node name `TOP\' different from node name `ToP\'

';

$result_nodes_list{'double_top_in_menu'} = '1|ToP
 menus:
  top
  TOP
 node_directions:
  next->ToP
2|top
 node_directions:
  prev->ToP
  up->ToP
';

$result_sections_list{'double_top_in_menu'} = '';

$result_sectioning_root{'double_top_in_menu'} = '';

$result_headings_list{'double_top_in_menu'} = '';

1;
