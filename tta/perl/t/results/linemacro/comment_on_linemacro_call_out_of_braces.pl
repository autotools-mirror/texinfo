use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comment_on_linemacro_call_out_of_braces'} = '*document_root C1
 *before_node_section C6
  *preamble C2
   *normal_command@linemacro C5 l1
   |formal_args:A{a|b|c}
   |macro_name:{lm}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:lm}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:a}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:c}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:first |\\a\\|\\n}
    {raw:second |\\b\\|\\n}
    {raw:third |\\c\\|\\n}
    *normal_command@end C1 l5
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C4
   {normal_text:first |something protected|\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1>
    >*linemacro_call@lm C2
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:something protected}
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:}
   {normal_text:second ||\\n}
   {normal_text:third ||}
   >SOURCEMARKS
   >linemacro_expansion<end;1><p:8>
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:comment {in braces}}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C4
   {normal_text:first ||\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;2>
    >*linemacro_call@lm C1
     >*line_following_arg C1
      >{raw:}
   {normal_text:second ||\\n}
   {normal_text:third ||}
   >SOURCEMARKS
   >linemacro_expansion<end;2><p:8>
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:comment early n l m}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C5
   {normal_text:first |aaa\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;3>
    >*linemacro_call@lm C3
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:aaa\\n  }
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:rest}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:}
   {normal_text:  |\\n}
   {normal_text:second |rest|\\n}
   {normal_text:third ||}
   >SOURCEMARKS
   >linemacro_expansion<end;3><p:8>
   *normal_command@comment C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:on second {line comment}}
     {ignorable_space_after:\\n}
';


$result_texis{'comment_on_linemacro_call_out_of_braces'} = '@linemacro lm {a, b, c}
first |\\a\\|
second |\\b\\|
third |\\c\\|
@end linemacro

first |something protected|
second ||
third ||@c comment {in braces}

first ||
second ||
third ||@c comment early n l m

first |aaa
  |
second |rest|
third ||@comment on second {line comment}
';


$result_texts{'comment_on_linemacro_call_out_of_braces'} = '
first |something protected|
second ||
third ||
first ||
second ||
third ||
first |aaa
  |
second |rest|
third ||';

$result_errors{'comment_on_linemacro_call_out_of_braces'} = '';

$result_nodes_list{'comment_on_linemacro_call_out_of_braces'} = '';

$result_sections_list{'comment_on_linemacro_call_out_of_braces'} = '';

$result_sectioning_root{'comment_on_linemacro_call_out_of_braces'} = '';

$result_headings_list{'comment_on_linemacro_call_out_of_braces'} = '';

1;
