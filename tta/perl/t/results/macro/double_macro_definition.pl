use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'double_macro_definition'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@macro C2 l1
   |formal_args:A{}
   |macro_name:{foo}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:foo}
      {ignorable_space_after:\\n}
    *normal_command@end C1 l2
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C2 l4
   |formal_args:A{}
   |macro_name:{foo}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:foo}
      {ignorable_space_after:\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
';


$result_texis{'double_macro_definition'} = '@macro foo
@end macro

@macro foo
@end macro
';


$result_texts{'double_macro_definition'} = '
';

$result_errors{'double_macro_definition'} = '* W l4|macro `foo\' previously defined
 warning: macro `foo\' previously defined

* W l1|here is the previous definition of `foo\'
 warning: here is the previous definition of `foo\'

';

$result_nodes_list{'double_macro_definition'} = '';

$result_sections_list{'double_macro_definition'} = '';

$result_sectioning_root{'double_macro_definition'} = '';

$result_headings_list{'double_macro_definition'} = '';

1;
