use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comment_on_linemacro_call_macro_expansion'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@linemacro C4 l1
   |formal_args:A{a|b}
   |macro_name:{lm}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:lm}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:a}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:first |\\a\\|\\n}
    {raw:second |\\b\\|\\n}
    *normal_command@end C1 l4
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C4 l6
   |formal_args:A{a}
   |macro_name:{mymacro}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:a}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:macro \\a\\ text\\n}
    {raw:after arg\\n}
    *normal_command@end C1 l9
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C4
   {normal_text:macro first |a|\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C2
     >{space_after_cmd_before_arg: }
     >*brace_arg C2
      >{ignorable_leading_space:\\n}
      >{raw:@lm {a} @c in comment}
   >linemacro_expansion<start;1><p:6>
    >*linemacro_call@lm C2
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:a}
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:}
   {normal_text:second ||}
   >SOURCEMARKS
   >linemacro_expansion<end;1><p:9>
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:in comment text}
     {ignorable_space_after:\\n}
   {normal_text:after arg\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:9>
';


$result_texis{'comment_on_linemacro_call_macro_expansion'} = '@linemacro lm {a, b}
first |\\a\\|
second |\\b\\|
@end linemacro

@macro mymacro {a}
macro \\a\\ text
after arg
@end macro

macro first |a|
second ||@c in comment text
after arg
';


$result_texts{'comment_on_linemacro_call_macro_expansion'} = '

macro first |a|
second ||after arg
';

$result_errors{'comment_on_linemacro_call_macro_expansion'} = '';

$result_nodes_list{'comment_on_linemacro_call_macro_expansion'} = '';

$result_sections_list{'comment_on_linemacro_call_macro_expansion'} = '';

$result_sectioning_root{'comment_on_linemacro_call_macro_expansion'} = '';

$result_headings_list{'comment_on_linemacro_call_macro_expansion'} = '';

1;
