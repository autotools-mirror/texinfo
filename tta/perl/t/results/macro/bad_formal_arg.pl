use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_formal_arg'} = '*document_root C1
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C5
   *normal_command@macro C3 l2
   |macro_name:{bad}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:bad}
      {ignorable_space_after:  }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:not_empty}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:in bad macro\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l6
   |macro_name:{badspace}
    *arguments_line C3
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:badspace}
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:first}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:in 2arg}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:bad space\\n}
    *normal_command@end C1 l8
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C6 l10
   |macro_name:{abar}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:abar}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw::::}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:in bar\\n}
    {raw:@macro foo {? aaa}\\n}
    {raw:in macro foo\\n}
    {raw:@end macro\\n}
    *normal_command@end C1 l15
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
';


$result_texis{'bad_formal_arg'} = '
@macro bad  { , not_empty}
in bad macro
@end macro

@macro badspace{first, in 2arg}
bad space
@end macro

@macro abar {:::}
in bar
@macro foo {? aaa}
in macro foo
@end macro
@end macro
';


$result_texts{'bad_formal_arg'} = '

';

$result_errors{'bad_formal_arg'} = '* E l2|bad or empty @macro formal argument: 
 bad or empty @macro formal argument: 

* E l6|bad or empty @macro formal argument: in 2arg
 bad or empty @macro formal argument: in 2arg

* E l10|bad or empty @macro formal argument: :::
 bad or empty @macro formal argument: :::

';

$result_nodes_list{'bad_formal_arg'} = '';

$result_sections_list{'bad_formal_arg'} = '';

$result_sectioning_root{'bad_formal_arg'} = '';

$result_headings_list{'bad_formal_arg'} = '';

1;
