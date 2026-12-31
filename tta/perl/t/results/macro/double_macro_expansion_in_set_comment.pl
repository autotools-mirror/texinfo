use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'double_macro_expansion_in_set_comment'} = '*document_root C1
 *before_node_section C1
  *preamble C5
   *normal_command@macro C3 l1
   |formal_args:A{a}
   |macro_name:{mymac}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:mymac}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:a}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@set flag \\a\\ @comment in \\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{b}
   |macro_name:{callmymac}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:callmymac}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:b}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@mymac{\\b\\} here\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@callmymac C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:vv}
      >{ignorable_delimiter:}}
   >macro_expansion<start;2><p:1>
    >*macro_call@mymac C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:vv}
      >{ignorable_delimiter:}}
   *normal_command@set C2
    *argument C2
     {ignorable_leading_space: }
     {raw:flag}
    *argument C4
     {ignorable_leading_space: }
     {raw:vv}
     {ignorable_leading_space: }
     *normal_command@comment C1
      *argument C3
       {ignorable_leading_space: }
       {raw:in  here after}
       >SOURCEMARKS
       >macro_expansion<end;2><p:3>
       >macro_expansion<end;1><p:8>
       {ignorable_leading_space: \\n}
';


$result_texis{'double_macro_expansion_in_set_comment'} = '@macro mymac {a}
@set flag \\a\\ @comment in 
@end macro

@macro callmymac {b}
@mymac{\\b\\} here
@end macro

@set flag vv @comment in  here after 
';


$result_texts{'double_macro_expansion_in_set_comment'} = '

';

$result_errors{'double_macro_expansion_in_set_comment'} = '';

$result_nodes_list{'double_macro_expansion_in_set_comment'} = '';

$result_sections_list{'double_macro_expansion_in_set_comment'} = '';

$result_sectioning_root{'double_macro_expansion_in_set_comment'} = '';

$result_headings_list{'double_macro_expansion_in_set_comment'} = '';

1;
