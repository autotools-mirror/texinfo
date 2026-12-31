use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_zero'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{zero}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:zero}
      {ignorable_leading_space:\\n}
    {raw:0\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   {normal_text:Macro\\n}
   {normal_text:0\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@zero C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:1>
';


$result_texis{'macro_zero'} = '@macro zero
0
@end macro

Macro
0
';


$result_texts{'macro_zero'} = '
Macro
0
';

$result_errors{'macro_zero'} = '';

$result_nodes_list{'macro_zero'} = '';

$result_sections_list{'macro_zero'} = '';

$result_sectioning_root{'macro_zero'} = '';

$result_headings_list{'macro_zero'} = '';

1;
