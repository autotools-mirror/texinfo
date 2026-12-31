use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'zero_argument_comment'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{foo}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:foo}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_delimiter:@c foo c\\n}
    {raw:in foo\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{}
   |macro_name:{abar}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:abar}
     *line_following_arg C1
      {ignorable_delimiter:@comment bar comment\\n}
    {raw:in bar\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C2
      {ignorable_leading_space: }
      {normal_text:macro}
';


$result_texis{'zero_argument_comment'} = '@macro foo {}@c foo c
in foo
@end macro

@macro abar@comment bar comment
in bar
@end macro';


$result_texts{'zero_argument_comment'} = '
';

$result_errors{'zero_argument_comment'} = '';

$result_nodes_list{'zero_argument_comment'} = '';

$result_sections_list{'zero_argument_comment'} = '';

$result_sectioning_root{'zero_argument_comment'} = '';

$result_headings_list{'zero_argument_comment'} = '';

1;
