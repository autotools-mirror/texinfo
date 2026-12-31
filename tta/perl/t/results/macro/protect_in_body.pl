use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'protect_in_body'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg1|arg2}
   |macro_name:{macroone}
    *arguments_line C3
     *argument C3
      {ignorable_leading_space: }
      {raw:macroone}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:arg1}
      {ignorable_leading_space: }
     *argument C6
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg2}
      {ignorable_leading_space: }
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:result: @emph{\\arg1\\} protected \\\\ -> \\\\arg1\\\\ @emph{\\arg2\\}\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C5
   {normal_text:the result: }
   >SOURCEMARKS
   >macro_expansion<start;1><p:4>
    >*macro_call@macroone C3
     >{space_after_cmd_before_arg: }
     >*argument C3
      >{ignorable_delimiter:{}
      >{ignorable_leading_space: }
      >{raw:@samp{f\\irst arg}}
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:second arg }
      >{ignorable_delimiter:}}
   *normal_command@emph C1 l5:@macroone
    *argument C3
     {ignorable_delimiter:{}
     *normal_command@samp C1 l5:@macroone
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:f\\irst arg}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text: protected \\ -> \\arg1\\ }
   *normal_command@emph C1 l5:@macroone
   >SOURCEMARKS
   >macro_expansion<end;1>
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:second arg }
     {ignorable_delimiter:}}
   {normal_text: after macro.\\n}
';


$result_texis{'protect_in_body'} = '@macro macroone { arg1 , arg2 }
result: @emph{\\arg1\\} protected \\\\ -> \\\\arg1\\\\ @emph{\\arg2\\}
@end macro

the result: @emph{@samp{f\\irst arg}} protected \\ -> \\arg1\\ @emph{second arg } after macro.
';


$result_texts{'protect_in_body'} = '
the result: f\\irst arg protected \\ -> \\arg1\\ second arg  after macro.
';

$result_errors{'protect_in_body'} = '';

$result_nodes_list{'protect_in_body'} = '';

$result_sections_list{'protect_in_body'} = '';

$result_sectioning_root{'protect_in_body'} = '';

$result_headings_list{'protect_in_body'} = '';

1;
