use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_end_call_in_ignored_inlinefmtifelse'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{inlinefirstfmt}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:inlinefirstfmt}
      {ignorable_leading_space:\\n}
    {raw:Toto @inlinefmtifelse{tex, before\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:Toto }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@inlinefirstfmt C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   *normal_command@inlinefmtifelse C3 l5:@inlinefirstfmt
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:tex}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw: before comma}
     >SOURCEMARKS
     >macro_expansion<end;1><p:7>
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:finish}
     {ignorable_delimiter:}}
   {normal_text: done.\\n}
';


$result_texis{'macro_end_call_in_ignored_inlinefmtifelse'} = '@macro inlinefirstfmt
Toto @inlinefmtifelse{tex, before
@end macro

Toto @inlinefmtifelse{tex, before comma, finish} done.
';


$result_texts{'macro_end_call_in_ignored_inlinefmtifelse'} = '
Toto finish done.
';

$result_errors{'macro_end_call_in_ignored_inlinefmtifelse'} = '';

$result_nodes_list{'macro_end_call_in_ignored_inlinefmtifelse'} = '';

$result_sections_list{'macro_end_call_in_ignored_inlinefmtifelse'} = '';

$result_sectioning_root{'macro_end_call_in_ignored_inlinefmtifelse'} = '';

$result_headings_list{'macro_end_call_in_ignored_inlinefmtifelse'} = '';

1;
