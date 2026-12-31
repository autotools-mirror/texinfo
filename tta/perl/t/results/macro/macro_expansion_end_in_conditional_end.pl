use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_expansion_end_in_conditional_end'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@macro C5 l1
   |formal_args:A{}
   |macro_name:{beginendcond}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:beginendcond}
      {ignorable_leading_space:\\n}
    {raw:@ifset flag\\n}
    {raw:Defined\\n}
    {raw:@end if\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@set C2
    *argument C2
     {ignorable_leading_space: }
     {raw:flag}
    *argument C3
     {ignorable_leading_space: }
     {raw:1}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@beginendcond C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifset C1 l9:@beginendcond
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:flag}
       >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:Defined\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:8>
    >*normal_command@end C1 l9:@beginendcond
    >|text_arg:{ifset}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifset}
      >>SOURCEMARKS
      >>macro_expansion<end;1><p:2>
      >{ignorable_leading_space:\\n}
';


$result_texis{'macro_expansion_end_in_conditional_end'} = '@macro beginendcond
@ifset flag
Defined
@end if
@end macro

@set flag 1

Defined
';


$result_texts{'macro_expansion_end_in_conditional_end'} = '

Defined
';

$result_errors{'macro_expansion_end_in_conditional_end'} = '';

$result_nodes_list{'macro_expansion_end_in_conditional_end'} = '';

$result_sections_list{'macro_expansion_end_in_conditional_end'} = '';

$result_sectioning_root{'macro_expansion_end_in_conditional_end'} = '';

$result_headings_list{'macro_expansion_end_in_conditional_end'} = '';

1;
