use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_macro_arg'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C6
   *normal_command@macro C3 l2
   |formal_args:A{}
   |macro_name:{macroone}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:macroone}
      {ignorable_leading_space:\\n}
    {raw:a, @macrotwo\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l6
   |formal_args:A{arg}
   |macro_name:{macrotwo}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:macrotwo}
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:hello \\arg\\ after arg\\n}
    *normal_command@end C1 l8
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C4 l10
   |formal_args:A{text|arg}
   |macro_name:{macrothree}
    *arguments_line C3
     *argument C2
      {ignorable_leading_space: }
      {raw:macrothree}
     *argument C2
      {ignorable_delimiter:{}
      {raw:text}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:\\text\\\\n}
    {raw:&&&& \\arg\\\\n}
    *normal_command@end C1 l13
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   {normal_text:a, hello text for macro2 after arg\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@macrothree C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:@macroone{}text for macro2}
      >{ignorable_delimiter:}}
   >macro_expansion<start;2>
    >*macro_call@macroone C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<start;3><p:3>
    >*macro_call_line@macrotwo C1
     >*argument C1
      >{normal_text:text for macro2}
      >>SOURCEMARKS
      >>macro_expansion<end;2>
   >macro_expansion<end;3><p:34>
   {normal_text:&&&& \\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:5>
';


$result_texis{'macro_in_macro_arg'} = '
@macro macroone
a, @macrotwo
@end macro

@macro macrotwo{arg}
hello \\arg\\ after arg
@end macro

@macro macrothree{text, arg}
\\text\\
&&&& \\arg\\
@end macro

a, hello text for macro2 after arg
&&&& 
';


$result_texts{'macro_in_macro_arg'} = '


a, hello text for macro2 after arg
&&&& 
';

$result_errors{'macro_in_macro_arg'} = '';

$result_nodes_list{'macro_in_macro_arg'} = '';

$result_sections_list{'macro_in_macro_arg'} = '';

$result_sectioning_root{'macro_in_macro_arg'} = '';

$result_headings_list{'macro_in_macro_arg'} = '';

1;
