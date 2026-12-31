use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'cartouche_in_style_command'} = '*document_root C1
 *before_node_section C4
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:\\n}
  *normal_command@cartouche C3 l2
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:cartouche\\n}
   *normal_command@end C1 l4
   |text_arg:{cartouche}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:cartouche}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'cartouche_in_style_command'} = '@code{
@cartouche
cartouche
@end cartouche

';


$result_texts{'cartouche_in_style_command'} = '
cartouche

';

$result_errors{'cartouche_in_style_command'} = '* E l1|@code missing closing brace
 @code missing closing brace

* E l5|misplaced }
 misplaced }

';

$result_nodes_list{'cartouche_in_style_command'} = '';

$result_sections_list{'cartouche_in_style_command'} = '';

$result_sectioning_root{'cartouche_in_style_command'} = '';

$result_headings_list{'cartouche_in_style_command'} = '';

1;
