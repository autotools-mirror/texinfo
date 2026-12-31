use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'command_in_end_expanded_raw_command_empty_after'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   *normal_command@tex C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *rawpreformatted C1
     {normal_text:In TeX\\n}
    *normal_command@end C1 l3
    |text_arg:{tex}
     *argument C4
      {ignorable_leading_space: }
      {normal_text:tex}
      *normal_command@asis C1 l3
       *argument C2
        {ignorable_delimiter:{}
        {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
';


$result_texis{'command_in_end_expanded_raw_command_empty_after'} = '@tex
In TeX
@end tex@asis{}
';


$result_texts{'command_in_end_expanded_raw_command_empty_after'} = 'In TeX
';

$result_errors{'command_in_end_expanded_raw_command_empty_after'} = '* W l3|@asis should not appear in @end
 warning: @asis should not appear in @end

* E l3|bad argument to @end: tex@asis{}
 bad argument to @end: tex@asis{}

';

$result_nodes_list{'command_in_end_expanded_raw_command_empty_after'} = '';

$result_sections_list{'command_in_end_expanded_raw_command_empty_after'} = '';

$result_sectioning_root{'command_in_end_expanded_raw_command_empty_after'} = '';

$result_headings_list{'command_in_end_expanded_raw_command_empty_after'} = '';

1;
