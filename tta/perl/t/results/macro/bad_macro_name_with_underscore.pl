use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_macro_name_with_underscore'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   *normal_command@macro C3 l1
   |formal_args:A{arg1|arg2}
   |macro_name:{the_macro}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:the_macro}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:arg1}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg2}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:In macro\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
';


$result_texis{'bad_macro_name_with_underscore'} = '@macro the_macro {arg1, arg2}
In macro
@end macro
';


$result_texts{'bad_macro_name_with_underscore'} = '';

$result_errors{'bad_macro_name_with_underscore'} = '';

$result_nodes_list{'bad_macro_name_with_underscore'} = '';

$result_sections_list{'bad_macro_name_with_underscore'} = '';

$result_sectioning_root{'bad_macro_name_with_underscore'} = '';

$result_headings_list{'bad_macro_name_with_underscore'} = '';

1;
