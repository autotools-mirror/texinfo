use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ifset_in_macro_set'} = '*document_root C1
 *before_node_section C3
  *preamble C2
   *normal_command@macro C5 l1
   |formal_args:A{arg}
   |macro_name:{note}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:note}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@ifset notes \\n}
    {raw:\\arg\\\\n}
    {raw:@end ifset\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@note C1
     >*argument C4
      >{ignorable_delimiter:{}
      >{ignorable_leading_space:\\n}
      >{raw:arg\\n}
      >{ignorable_delimiter:}}
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifset C1 l9:@note
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:notes}
       >{ignorable_leading_space: \\n}
  *paragraph C1
   {normal_text:arg\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<end;1><p:1>
   >*normal_command@end C1 l9:@note
   >|text_arg:{ifset}
    >*argument C3
     >{ignorable_leading_space: }
     >{normal_text:ifset}
     >>SOURCEMARKS
     >>macro_expansion<end;1><p:5>
     >{ignorable_leading_space:\\n}
';


$result_texis{'ifset_in_macro_set'} = '@macro note {arg}
@ifset notes 
\\arg\\
@end ifset
@end macro

arg

';


$result_texts{'ifset_in_macro_set'} = '
arg

';

$result_errors{'ifset_in_macro_set'} = '';

$result_nodes_list{'ifset_in_macro_set'} = '';

$result_sections_list{'ifset_in_macro_set'} = '';

$result_sectioning_root{'ifset_in_macro_set'} = '';

$result_headings_list{'ifset_in_macro_set'} = '';

1;
