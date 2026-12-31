use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'space_macro_after_end_verbatim'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{spaces}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:spaces}
      {ignorable_leading_space:\\n}
    {raw:\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@verbatim C3 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   {raw:in verbatim\\n}
   *normal_command@end C1 l7
   |text_arg:{verbatim}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:verbatim}
     {ignorable_leading_space: }
     >SOURCEMARKS
     >macro_expansion<start;1><p:1>
      >*macro_call@spaces C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;1><p:1>
';


$result_texis{'space_macro_after_end_verbatim'} = '@macro spaces

@end macro

@verbatim
in verbatim
@end verbatim ';


$result_texts{'space_macro_after_end_verbatim'} = '
in verbatim
';

$result_errors{'space_macro_after_end_verbatim'} = '';

$result_nodes_list{'space_macro_after_end_verbatim'} = '';

$result_sections_list{'space_macro_after_end_verbatim'} = '';

$result_sectioning_root{'space_macro_after_end_verbatim'} = '';

$result_headings_list{'space_macro_after_end_verbatim'} = '';

1;
