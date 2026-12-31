use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_ifset'} = '*document_root C1
 *before_node_section C1
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{macroone}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:macroone}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@end ifset\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >ignored_conditional_block<1><p:1>
    >*normal_command@ifset C4 l5
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:a}
       >{ignorable_space_after:\\n}
     >{raw:@macroone\\n}
     >{raw:in ifset\\n}
     >*normal_command@end C1 l8
     >|text_arg:{ifset}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifset}
       >{ignorable_space_after:\\n}
';


$result_texis{'macro_in_ifset'} = '@macro macroone {arg}
@end ifset
@end macro

';


$result_texts{'macro_in_ifset'} = '
';

$result_errors{'macro_in_ifset'} = '';

$result_nodes_list{'macro_in_ifset'} = '';

$result_sections_list{'macro_in_ifset'} = '';

$result_sectioning_root{'macro_in_ifset'} = '';

$result_headings_list{'macro_in_ifset'} = '';

1;
