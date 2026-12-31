use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_inlineifcond_end_in_empty_set'} = '*document_root C1
 *before_node_section C4
  *preamble C1
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{clearargendignored}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:clearargendignored}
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
   *normal_command@inlineifclear C2 l4
   |inline_index:{1}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:flag}
     >SOURCEMARKS
     >macro_expansion<start;1><p:2>
      >*macro_call@clearargendignored C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    *argument C2
     {ignorable_delimiter:,}
     >SOURCEMARKS
     >macro_expansion<end;1><p:1>
     {ignorable_delimiter:}}
   {normal_text:. After.\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Again with space }
   *normal_command@inlineifclear C2 l6
   |inline_index:{1}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:flag}
     >SOURCEMARKS
     >macro_expansion<start;2><p:2>
      >*macro_call@clearargendignored C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    *argument C3
     {ignorable_delimiter:,}
     >SOURCEMARKS
     >macro_expansion<end;2><p:1>
     {ignorable_leading_space: }
     {ignorable_delimiter:}}
   {normal_text:. After.\\n}
';


$result_texis{'macro_inlineifcond_end_in_empty_set'} = '@macro clearargendignored
ag,
@end macro
Toto @inlineifclear{flag,}. After.

Again with space @inlineifclear{flag, }. After.
';


$result_texts{'macro_inlineifcond_end_in_empty_set'} = 'Toto . After.

Again with space . After.
';

$result_errors{'macro_inlineifcond_end_in_empty_set'} = '';

$result_nodes_list{'macro_inlineifcond_end_in_empty_set'} = '';

$result_sections_list{'macro_inlineifcond_end_in_empty_set'} = '';

$result_sectioning_root{'macro_inlineifcond_end_in_empty_set'} = '';

$result_headings_list{'macro_inlineifcond_end_in_empty_set'} = '';

1;
