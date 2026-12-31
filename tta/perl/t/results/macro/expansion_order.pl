use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'expansion_order'} = '*document_root C1
 *before_node_section C3
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{bidule}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:bidule}
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@machin{}\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C4 l5
   |formal_args:A{}
   |macro_name:{machin}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:machin}
      {ignorable_leading_space:\\n}
    {raw:\\\\arg\\\\\\n}
    {raw:\\n}
    *normal_command@end C1 l8
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:\\arg\\\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@bidule C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:ab}
      >{ignorable_delimiter:}}
   >macro_expansion<start;2>
    >*macro_call@machin C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;2><p:6>
   >macro_expansion<end;1><p:6>
  {empty_line:\\n}
';


$result_texis{'expansion_order'} = '@macro bidule{arg}
@machin{}
@end macro

@macro machin
\\\\arg\\\\

@end macro

\\arg\\

';


$result_texts{'expansion_order'} = '

\\arg\\

';

$result_errors{'expansion_order'} = '';

$result_nodes_list{'expansion_order'} = '';

$result_sections_list{'expansion_order'} = '';

$result_sectioning_root{'expansion_order'} = '';

$result_headings_list{'expansion_order'} = '';

1;
