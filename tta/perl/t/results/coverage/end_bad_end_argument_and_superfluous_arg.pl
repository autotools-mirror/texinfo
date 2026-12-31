use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'end_bad_end_argument_and_superfluous_arg'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@quotation C2 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C2
    {normal_text:In quotation\\n}
    *normal_command@end C1 l3
    |text_arg:{: }
     *argument C4
      {ignorable_leading_space: }
      {normal_text:: }
      *normal_command@code C1 l3
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in c}
        {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
';


$result_texis{'end_bad_end_argument_and_superfluous_arg'} = '@quotation
In quotation
@end : @code{in c}
';


$result_texts{'end_bad_end_argument_and_superfluous_arg'} = 'In quotation
';

$result_errors{'end_bad_end_argument_and_superfluous_arg'} = '* W l3|@code should not appear in @end
 warning: @code should not appear in @end

* E l3|bad argument to @end: : @code{in c}
 bad argument to @end: : @code{in c}

* E l1|no matching `@end quotation\'
 no matching `@end quotation\'

';

$result_nodes_list{'end_bad_end_argument_and_superfluous_arg'} = '';

$result_sections_list{'end_bad_end_argument_and_superfluous_arg'} = '';

$result_sectioning_root{'end_bad_end_argument_and_superfluous_arg'} = '';

$result_headings_list{'end_bad_end_argument_and_superfluous_arg'} = '';

1;
