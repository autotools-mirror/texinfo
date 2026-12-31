use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'newline_and_continuation_in_brace'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@linemacro C3 l2
   |formal_args:A{first|second|rest}
   |macro_name:{mylinecommand}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mylinecommand}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:first}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:second}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:rest}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@defline category \\first\\ \\second\\ \\rest\\\\n}
    *normal_command@end C1 l4
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *normal_command@defblock C3 l6
   *arguments_line C1
    *line_arg C1
    >SOURCEMARKS
    >linemacro_expansion<start;1>
     >*linemacro_call@mylinecommand C3
      >*line_following_arg C2
       >{ignorable_leading_space: }
       >{raw:a@code{b c}d}
      >*line_following_arg C4
       >{ignorable_leading_space: }
       >{ignorable_delimiter:{}
       >{raw:some arg @\\n   b}
       >{ignorable_delimiter:}}
      >*line_following_arg C2
       >{ignorable_leading_space: }
       >{raw:{next @\\n   last} line}
     {ignorable_leading_space:\\n}
   *normal_command@defline C1 l9:@mylinecommand
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *line_arg C15
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:category}
     {spaces: }
     *def_name C1
      *def_line_arg C3
       {normal_text:a}
       *normal_command@code C1 l9:@mylinecommand
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:b c}
         {ignorable_delimiter:}}
       {normal_text:d}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:some}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces:    }
     >SOURCEMARKS
     >defline_continuation<1><p:1>
     *def_arg C1
      *def_line_arg C1
       {normal_text:b}
     {spaces: }
     *def_arg C1
      *bracketed_arg C1 l9:@mylinecommand
       {normal_text:next    last}
       >SOURCEMARKS
       >defline_continuation<2><p:5>
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:line}
       >SOURCEMARKS
       >linemacro_expansion<end;1><p:4>
     {ignorable_space_after:\\n}
   *normal_command@end C1 l10
   |text_arg:{defblock}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:defblock}
     {ignorable_space_after:\\n}
';


$result_texis{'newline_and_continuation_in_brace'} = '
@linemacro mylinecommand {first, second, rest}
@defline category \\first\\ \\second\\ \\rest\\
@end linemacro

@defblock
@defline category a@code{b c}d some arg    b {next    last} line
@end defblock
';


$result_texts{'newline_and_continuation_in_brace'} = '
category: ab cd some arg    b next    last line
';

$result_errors{'newline_and_continuation_in_brace'} = '';

$result_nodes_list{'newline_and_continuation_in_brace'} = '';

$result_sections_list{'newline_and_continuation_in_brace'} = '';

$result_sectioning_root{'newline_and_continuation_in_brace'} = '';

$result_headings_list{'newline_and_continuation_in_brace'} = '';

1;
