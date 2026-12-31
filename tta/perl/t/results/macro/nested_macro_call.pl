use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nested_macro_call'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{machin}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:machin}
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:(machin)\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C4 l5
   |formal_args:A{}
   |macro_name:{truc}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:truc}
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@machin{}\\n}
    {raw:\\n}
    *normal_command@end C1 l8
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   {normal_text:Before (machin)\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:7>
    >*macro_call@truc C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<start;2><p:7>
    >*macro_call@machin C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;2><p:15>
   >macro_expansion<end;1><p:16>
   {normal_text: after truc.\\n}
';


$result_texis{'nested_macro_call'} = '@macro machin{}
(machin)
@end macro

@macro truc{}
@machin{}

@end macro

Before (machin)
 after truc.
';


$result_texts{'nested_macro_call'} = '

Before (machin)
 after truc.
';

$result_errors{'nested_macro_call'} = '';

$result_nodes_list{'nested_macro_call'} = '';

$result_sections_list{'nested_macro_call'} = '';

$result_sectioning_root{'nested_macro_call'} = '';

$result_headings_list{'nested_macro_call'} = '';

1;
