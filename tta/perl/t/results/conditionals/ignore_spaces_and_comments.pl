use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ignore_spaces_and_comments'} = '*document_root C1
 *before_node_section C1
  *preamble C9
   *normal_command@ignore C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    {raw:No space no comment\\n}
    *normal_command@end C1 l3
    |text_arg:{ignore}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:ignore}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@ignore C3 l5
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:  \\n}
    {raw:Spaces no comment\\n}
    *normal_command@end C1 l7
    |text_arg:{ignore}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:ignore}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@ignore C3 l9
    *arguments_line C1
     *argument C1
      *normal_command@c C1
       *line_following_arg C3
        {ignorable_leading_space: }
        {raw:no space comment}
        {ignorable_space_after:\\n}
    {raw:Comment\\n}
    *normal_command@end C1 l11
    |text_arg:{ignore}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:ignore}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@ignore C3 l13
    *arguments_line C1
     *argument C2
      {ignorable_leading_space:  }
      *normal_command@comment C1
       *line_following_arg C3
        {ignorable_leading_space: }
        {raw:space comment}
        {ignorable_space_after:\\n}
    {raw:Space Comment\\n}
    *normal_command@end C1 l15
    |text_arg:{ignore}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:ignore}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@ignore C3 l17
    *arguments_line C1
     *argument C2
      {ignorable_leading_space: }
      *normal_command@c C1
       *line_following_arg C1
        {ignorable_leading_space:\\n}
    {raw:Space Comment no argument\\n}
    *normal_command@end C1 l19
    |text_arg:{ignore}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:ignore}
      {ignorable_space_after:\\n}
';


$result_texis{'ignore_spaces_and_comments'} = '@ignore
No space no comment
@end ignore

@ignore  
Spaces no comment
@end ignore

@ignore@c no space comment
Comment
@end ignore

@ignore  @comment space comment
Space Comment
@end ignore

@ignore @c
Space Comment no argument
@end ignore
';


$result_texts{'ignore_spaces_and_comments'} = '



';

$result_errors{'ignore_spaces_and_comments'} = '';

$result_nodes_list{'ignore_spaces_and_comments'} = '';

$result_sections_list{'ignore_spaces_and_comments'} = '';

$result_sectioning_root{'ignore_spaces_and_comments'} = '';

$result_headings_list{'ignore_spaces_and_comments'} = '';

1;
