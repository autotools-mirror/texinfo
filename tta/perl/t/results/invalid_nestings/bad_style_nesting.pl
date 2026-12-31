use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_style_nesting'} = '*document_root C1
 *before_node_section C3
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:\\n}
  *normal_command@quotation C3 l2
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:in quotation\\n}
   *normal_command@end C1 l4
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
';


$result_texis{'bad_style_nesting'} = '@code{
@quotation
in quotation
@end quotation
';


$result_texts{'bad_style_nesting'} = '
in quotation
';

$result_errors{'bad_style_nesting'} = '* E l1|@code missing closing brace
 @code missing closing brace

* E l3|misplaced }
 misplaced }

';

$result_nodes_list{'bad_style_nesting'} = '';

$result_sections_list{'bad_style_nesting'} = '';

$result_sectioning_root{'bad_style_nesting'} = '';

$result_headings_list{'bad_style_nesting'} = '';

1;
