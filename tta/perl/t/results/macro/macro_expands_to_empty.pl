use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_expands_to_empty'} = '*document_root C1
 *before_node_section C2
  *preamble C3
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{foo}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:foo}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:\\arg\\\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@foo C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1>
  *paragraph C1
   {normal_text:aa\\n}
   >SOURCEMARKS
   >macro_expansion<start;2>
    >*macro_call@foo C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:aa}
      >{ignorable_delimiter:}}
   >macro_expansion<end;2><p:2>
';


$result_texis{'macro_expands_to_empty'} = '@macro foo {arg}
\\arg\\
@end macro


aa
';


$result_texts{'macro_expands_to_empty'} = '

aa
';

$result_errors{'macro_expands_to_empty'} = '';

$result_nodes_list{'macro_expands_to_empty'} = '';

$result_sections_list{'macro_expands_to_empty'} = '';

$result_sectioning_root{'macro_expands_to_empty'} = '';

$result_headings_list{'macro_expands_to_empty'} = '';

1;
