use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_empty_text'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{emptystring}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:emptystring}
      {ignorable_leading_space:\\n}
    {raw:\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@indentedblock C3 l5
   *arguments_line C1
    *argument C1
    >SOURCEMARKS
    >macro_expansion<start;1>
     >*macro_call@emptystring C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;1>
     {ignorable_leading_space:\\n}
   *paragraph C2
    *normal_command@@
    {normal_text:.\\n}
   *normal_command@end C1 l7
   |text_arg:{indentedblock}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:indentedblock}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_empty_text'} = '@macro emptystring

@end macro

@indentedblock
@@.
@end indentedblock
';


$result_texts{'macro_in_empty_text'} = '
@.
';

$result_errors{'macro_in_empty_text'} = '';

$result_nodes_list{'macro_in_empty_text'} = '';

$result_sections_list{'macro_in_empty_text'} = '';

$result_sectioning_root{'macro_in_empty_text'} = '';

$result_headings_list{'macro_in_empty_text'} = '';

1;
