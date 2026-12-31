use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ifclear_in_macro'} = '*document_root C1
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
    {raw:@ifclear notes \\n}
    {raw:\\arg\\\\n}
    {raw:@end ifclear\\n}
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
    >*normal_command@ifclear C1 l9:@note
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
   >|text_arg:{ifclear}
    >*argument C3
     >{ignorable_leading_space: }
     >{normal_text:ifclear}
     >>SOURCEMARKS
     >>macro_expansion<end;1><p:7>
     >{ignorable_leading_space:\\n}
';


$result_texis{'ifclear_in_macro'} = '@macro note {arg}
@ifclear notes 
\\arg\\
@end ifclear
@end macro

arg

';


$result_texts{'ifclear_in_macro'} = '
arg

';

$result_errors{'ifclear_in_macro'} = '';

$result_nodes_list{'ifclear_in_macro'} = '';

$result_sections_list{'ifclear_in_macro'} = '';

$result_sectioning_root{'ifclear_in_macro'} = '';

$result_headings_list{'ifclear_in_macro'} = '';

1;
