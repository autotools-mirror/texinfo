use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'paragraph_no_paragraph'} = '*document_root C1
 *before_node_section C5
  *preamble C4
   *normal_command@linemacro C3 l1
   |formal_args:A{a|b|c}
   |macro_name:{mycommand}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mycommand}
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
    {raw:\\a\\, \\b\\ \\c\\\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@*
   {normal_text: }
   >SOURCEMARKS
   >linemacro_expansion<start;1><p:1>
    >*linemacro_call@mycommand C3
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@anchor{aa}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:definite}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:and @code{more}}
  *normal_command@anchor C1 l5:@mycommand
  |target_identifier:{aa}
   *brace_arg C3
    {ignorable_delimiter:{}
    {normal_text:aa}
    {ignorable_delimiter:}}
  *paragraph C3
   {normal_text:, definite and }
   *normal_command@code C1 l5:@mycommand
   >SOURCEMARKS
   >linemacro_expansion<end;1>
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:more}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C5
   {normal_text:Some text a\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;2><p:10>
    >*linemacro_call@mycommand C3
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:a\\n  protected}
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:in}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@var{the\\n call}}
   {normal_text:  protected, in }
   *normal_command@var C1 l9:@mycommand
   >SOURCEMARKS
   >linemacro_expansion<end;2>
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:the\\n}
     {normal_text: call}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:and after.\\n}
';


$result_texis{'paragraph_no_paragraph'} = '@linemacro mycommand {a, b, c}
\\a\\, \\b\\ \\c\\
@end linemacro

@* @anchor{aa}, definite and @code{more}

Some text a
  protected, in @var{the
 call}
and after.
';


$result_texts{'paragraph_no_paragraph'} = '

 , definite and more

Some text a
  protected, in the
 call
and after.
';

$result_errors{'paragraph_no_paragraph'} = '';

$result_nodes_list{'paragraph_no_paragraph'} = '';

$result_sections_list{'paragraph_no_paragraph'} = '';

$result_sectioning_root{'paragraph_no_paragraph'} = '';

$result_headings_list{'paragraph_no_paragraph'} = '';

1;
