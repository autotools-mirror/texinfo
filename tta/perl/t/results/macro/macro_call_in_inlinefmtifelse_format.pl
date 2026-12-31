use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_call_in_inlinefmtifelse_format'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{inlinefirstarg}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:inlinefirstarg}
      {ignorable_leading_space:\\n}
    {raw:ex, before, after\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:Toto }
   *normal_command@inlinefmtifelse C3 l5
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:tex}
     >SOURCEMARKS
     >macro_expansion<start;1><p:1>
      >*macro_call@inlinefirstarg C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw: before}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:after}
     >SOURCEMARKS
     >macro_expansion<end;1><p:5>
     {ignorable_delimiter:}}
   {normal_text: done.\\n}
';


$result_texis{'macro_call_in_inlinefmtifelse_format'} = '@macro inlinefirstarg
ex, before, after
@end macro

Toto @inlinefmtifelse{tex, before, after} done.
';


$result_texts{'macro_call_in_inlinefmtifelse_format'} = '
Toto after done.
';

$result_errors{'macro_call_in_inlinefmtifelse_format'} = '';

$result_nodes_list{'macro_call_in_inlinefmtifelse_format'} = '';

$result_sections_list{'macro_call_in_inlinefmtifelse_format'} = '';

$result_sectioning_root{'macro_call_in_inlinefmtifelse_format'} = '';

$result_headings_list{'macro_call_in_inlinefmtifelse_format'} = '';

1;
