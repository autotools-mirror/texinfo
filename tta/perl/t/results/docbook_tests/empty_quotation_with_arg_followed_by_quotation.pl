use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_quotation_with_arg_followed_by_quotation'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@quotation C2 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:something}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l2
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@quotation C3 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:In quotation\\n}
   *normal_command@end C1 l6
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
';


$result_texis{'empty_quotation_with_arg_followed_by_quotation'} = '@quotation something
@end quotation

@quotation
In quotation
@end quotation
';


$result_texts{'empty_quotation_with_arg_followed_by_quotation'} = 'something

In quotation
';

$result_errors{'empty_quotation_with_arg_followed_by_quotation'} = '';

$result_nodes_list{'empty_quotation_with_arg_followed_by_quotation'} = '';

$result_sections_list{'empty_quotation_with_arg_followed_by_quotation'} = '';

$result_sectioning_root{'empty_quotation_with_arg_followed_by_quotation'} = '';

$result_headings_list{'empty_quotation_with_arg_followed_by_quotation'} = '';


$result_converted{'docbook'}->{'empty_quotation_with_arg_followed_by_quotation'} = '<blockquote></blockquote>
<blockquote><para>In quotation
</para></blockquote>';

1;
