use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'example_in_style_command'} = '*document_root C1
 *before_node_section C3
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:\\n}
  *normal_command@example C3 l2
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:example\\n}
   *normal_command@end C1 l4
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
';


$result_texis{'example_in_style_command'} = '@code{
@example
example
@end example
';


$result_texts{'example_in_style_command'} = '
example
';

$result_errors{'example_in_style_command'} = '* E l1|@code missing closing brace
 @code missing closing brace

* E l5|misplaced }
 misplaced }

';

$result_nodes_list{'example_in_style_command'} = '';

$result_sections_list{'example_in_style_command'} = '';

$result_sectioning_root{'example_in_style_command'} = '';

$result_headings_list{'example_in_style_command'} = '';

1;
