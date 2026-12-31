use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_ifset'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C3
   *normal_command@macro C3 l2
   |formal_args:A{}
   |macro_name:{truc}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:truc}
      {ignorable_leading_space: }
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:truc\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >ignored_conditional_block<1><p:1>
    >*normal_command@ifset C6 l6
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:a}
       >{ignorable_leading_space:\\n}
     >{raw:@unmacro truc\\n}
     >{raw:@macro truc{}\\n}
     >{raw:in ifset\\n}
     >{raw:@end macro\\n}
     >*normal_command@end C1 l11
     >|text_arg:{ifset}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifset}
       >{ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:truc\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@truc C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:4>
';


$result_texis{'macro_in_ifset'} = '
@macro truc {}
truc
@end macro


truc
';


$result_texts{'macro_in_ifset'} = '

truc
';

$result_errors{'macro_in_ifset'} = '';

$result_nodes_list{'macro_in_ifset'} = '';

$result_sections_list{'macro_in_ifset'} = '';

$result_sectioning_root{'macro_in_ifset'} = '';

$result_headings_list{'macro_in_ifset'} = '';

1;
