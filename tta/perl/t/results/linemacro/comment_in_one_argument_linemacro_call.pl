use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comment_in_one_argument_linemacro_call'} = '*document_root C1
 *before_node_section C4
  *preamble C2
   *normal_command@linemacro C3 l1
   |formal_args:A{a}
   |macro_name:{lm}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:lm}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:a}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:c \\a\\ d\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:c }
   >SOURCEMARKS
   >linemacro_expansion<start;1>
    >*linemacro_call@lm C1
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@code{something @comment in} out}
   *normal_command@code C1 l5:@lm
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:something }
     *normal_command@comment C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:in} out d}
       >SOURCEMARKS
       >linemacro_expansion<end;1><p:9>
       {ignorable_space_after:\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:next\\n}
';


$result_texis{'comment_in_one_argument_linemacro_call'} = '@linemacro lm {a}
c \\a\\ d
@end linemacro

c @code{something @comment in} out d
}

next
';


$result_texts{'comment_in_one_argument_linemacro_call'} = '
c something 

next
';

$result_errors{'comment_in_one_argument_linemacro_call'} = '';

$result_nodes_list{'comment_in_one_argument_linemacro_call'} = '';

$result_sections_list{'comment_in_one_argument_linemacro_call'} = '';

$result_sectioning_root{'comment_in_one_argument_linemacro_call'} = '';

$result_headings_list{'comment_in_one_argument_linemacro_call'} = '';

1;
