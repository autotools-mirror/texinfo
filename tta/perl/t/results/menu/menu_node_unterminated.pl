use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'menu_node_unterminated'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C3 l1 {first}
 |node_number:{1}
 |target_identifier:{first}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:first}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C5 l4
    {normal_text:* }
    *menu_entry_name C1
     {normal_text:Example}
    {normal_text:: }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Examples-of-Login-Verification-Functions}
     {normal_text:Examples of Login Verification Functions}
    {normal_text:\\n}
   *normal_command@end C1 l5
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'menu_node_unterminated'} = '@node first

@menu
* Example: Examples of Login Verification Functions
@end menu
';


$result_texts{'menu_node_unterminated'} = '
* Example: Examples of Login Verification Functions
';

$result_errors{'menu_node_unterminated'} = '* E l4|@menu reference to nonexistent node `Examples of Login Verification Functions\'
 @menu reference to nonexistent node `Examples of Login Verification Functions\'

';

$result_nodes_list{'menu_node_unterminated'} = '1|first
 menus:
  Examples of Login Verification Functions
';

$result_sections_list{'menu_node_unterminated'} = '';

$result_sectioning_root{'menu_node_unterminated'} = '';

$result_headings_list{'menu_node_unterminated'} = '';

1;
