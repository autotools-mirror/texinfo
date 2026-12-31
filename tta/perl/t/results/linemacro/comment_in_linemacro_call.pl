use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comment_in_linemacro_call'} = '*document_root C1
 *before_node_section C2
  *preamble C2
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
    {raw:c \\a\\ d\\n}
    {raw:\\b\\\\n}
    *normal_command@end C1 l4
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C4
   {normal_text:c }
   >SOURCEMARKS
   >linemacro_expansion<start;1>
    >*linemacro_call@lm C2
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@code{\\nsomething @comment in}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:out}
   *normal_command@code C1 l7:@lm
    *brace_arg C6
     {ignorable_delimiter:{}
     {normal_text:\\n}
     {normal_text:something }
     *normal_command@comment C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:in} d}
       {ignorable_space_after:\\n}
     {normal_text:out\\n}
     >SOURCEMARKS
     >linemacro_expansion<end;1><p:3>
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:next\\n}
';


$result_texis{'comment_in_linemacro_call'} = '@linemacro lm {a, b}
c \\a\\ d
\\b\\
@end linemacro

c @code{
something @comment in} d
out
}
next
';


$result_texts{'comment_in_linemacro_call'} = '
c 
something out

next
';

$result_errors{'comment_in_linemacro_call'} = '';

$result_nodes_list{'comment_in_linemacro_call'} = '';

$result_sections_list{'comment_in_linemacro_call'} = '';

$result_sectioning_root{'comment_in_linemacro_call'} = '';

$result_headings_list{'comment_in_linemacro_call'} = '';

1;
