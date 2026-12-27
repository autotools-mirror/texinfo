use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_macro_arg_simpler'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{macrooneone}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:macrooneone}
      {ignorable_space_after:\\n}
    {raw:a, macro2\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C4 l5
   |formal_args:A{text|arg}
   |macro_name:{macrothree}
    *arguments_line C3
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:macrothree}
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:text}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:\\text\\\\n}
    {raw:&&&& \\arg\\\\n}
    *normal_command@end C1 l8
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C2
   {normal_text:a, macro2text for macro2\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@macrothree C1
     >*brace_arg C1
      >{raw:@macrooneone{}text for macro2}
   >macro_expansion<start;2>
    >*macro_call@macrooneone C1
     >*brace_arg
   >macro_expansion<end;2><p:9>
   {normal_text:&&&& \\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:5>
';


$result_texis{'macro_in_macro_arg_simpler'} = '@macro macrooneone
a, macro2
@end macro

@macro macrothree{text, arg}
\\text\\
&&&& \\arg\\
@end macro

a, macro2text for macro2
&&&& 
';


$result_texts{'macro_in_macro_arg_simpler'} = '

a, macro2text for macro2
&&&& 
';

$result_errors{'macro_in_macro_arg_simpler'} = '';

$result_nodes_list{'macro_in_macro_arg_simpler'} = '';

$result_sections_list{'macro_in_macro_arg_simpler'} = '';

$result_sectioning_root{'macro_in_macro_arg_simpler'} = '';

$result_headings_list{'macro_in_macro_arg_simpler'} = '';

1;
