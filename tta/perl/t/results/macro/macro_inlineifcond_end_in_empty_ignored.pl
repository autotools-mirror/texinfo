use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_inlineifcond_end_in_empty_ignored'} = '*document_root C1
 *before_node_section C4
  *preamble C1
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{setargendignored}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:setargendignored}
      {ignorable_leading_space:\\n}
    {raw:ag,\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
  *paragraph C3
   {normal_text:Toto }
   *normal_command@inlineifset C2 l4
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:flag}
     >SOURCEMARKS
     >macro_expansion<start;1><p:2>
      >*macro_call@setargendignored C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw:}
     >SOURCEMARKS
     >macro_expansion<end;1>
     {ignorable_delimiter:}}
   {normal_text:. After.\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Again with space }
   *normal_command@inlineifset C2 l6
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:flag}
     >SOURCEMARKS
     >macro_expansion<start;2><p:2>
      >*macro_call@setargendignored C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: }
     >SOURCEMARKS
     >macro_expansion<end;2>
     {ignorable_delimiter:}}
   {normal_text:. After.\\n}
';


$result_texis{'macro_inlineifcond_end_in_empty_ignored'} = '@macro setargendignored
ag,
@end macro
Toto @inlineifset{flag,}. After.

Again with space @inlineifset{flag, }. After.
';


$result_texts{'macro_inlineifcond_end_in_empty_ignored'} = 'Toto . After.

Again with space . After.
';

$result_errors{'macro_inlineifcond_end_in_empty_ignored'} = '';

$result_nodes_list{'macro_inlineifcond_end_in_empty_ignored'} = '';

$result_sections_list{'macro_inlineifcond_end_in_empty_ignored'} = '';

$result_sectioning_root{'macro_inlineifcond_end_in_empty_ignored'} = '';

$result_headings_list{'macro_inlineifcond_end_in_empty_ignored'} = '';

1;
