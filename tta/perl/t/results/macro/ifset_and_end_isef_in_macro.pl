use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ifset_and_end_isef_in_macro'} = '*document_root C1
 *before_node_section C1
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{beginifset}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:beginifset}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@ifset a\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{}
   |macro_name:{endifset}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:endifset}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@end ifset\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@beginifset
   >ignored_conditional_block<1><p:1>
    >*normal_command@ifset C3 l9:@beginifset
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:a}
       >>SOURCEMARKS
       >>macro_expansion<end;1><p:1>
       >{ignorable_space_after:\\n}
     >{raw:in ifset\\n}
     >{raw:@endifset\\n}
';


$result_texis{'ifset_and_end_isef_in_macro'} = '@macro beginifset {}
@ifset a
@end macro

@macro endifset {}
@end ifset
@end macro

';


$result_texts{'ifset_and_end_isef_in_macro'} = '

';

$result_errors{'ifset_and_end_isef_in_macro'} = '* E l9:@beginifset|no matching `@end ifset\'
 no matching `@end ifset\' (possibly involving @beginifset)

';

$result_nodes_list{'ifset_and_end_isef_in_macro'} = '';

$result_sections_list{'ifset_and_end_isef_in_macro'} = '';

$result_sectioning_root{'ifset_and_end_isef_in_macro'} = '';

$result_headings_list{'ifset_and_end_isef_in_macro'} = '';

1;
