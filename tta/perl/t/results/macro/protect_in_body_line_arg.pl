use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'protect_in_body_line_arg'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg1|arg2}
   |macro_name:{macroone}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:macroone}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:arg1}
      {ignorable_space_after: }
     *line_following_arg C6
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg2}
      {ignorable_space_after: }
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:result: @emph{\\arg1\\} protected \\\\ -> \\\\arg1\\\\ @emph{\\arg2\\}\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C7
   {normal_text:result: }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@macroone
   *normal_command@emph C1 l5:@macroone
    *brace_arg C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text: protected \\ -> \\arg1\\ }
   *normal_command@emph C1 l5:@macroone
   >SOURCEMARKS
   >macro_expansion<end;1>
    *brace_arg C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@samp C1 l5
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:f\\irst arg}
     {ignorable_delimiter:}}
   {normal_text:, second arg\\n}
';


$result_texis{'protect_in_body_line_arg'} = '@macro macroone { arg1 , arg2 }
result: @emph{\\arg1\\} protected \\\\ -> \\\\arg1\\\\ @emph{\\arg2\\}
@end macro

result: @emph{} protected \\ -> \\arg1\\ @emph{} @samp{f\\irst arg}, second arg
';


$result_texts{'protect_in_body_line_arg'} = '
result:  protected \\ -> \\arg1\\  f\\irst arg, second arg
';

$result_errors{'protect_in_body_line_arg'} = '* W l5|@macroone defined with zero or more than one argument should be invoked with {}
 warning: @macroone defined with zero or more than one argument should be invoked with {}

';

$result_nodes_list{'protect_in_body_line_arg'} = '';

$result_sections_list{'protect_in_body_line_arg'} = '';

$result_sectioning_root{'protect_in_body_line_arg'} = '';

$result_headings_list{'protect_in_body_line_arg'} = '';

1;
