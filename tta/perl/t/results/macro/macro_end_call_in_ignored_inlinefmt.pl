use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_end_call_in_ignored_inlinefmt'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{startfmt}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:startfmt}
      {ignorable_leading_space:\\n}
    {raw:Para @inlinefmt{tex, inT\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:Para }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@startfmt C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   *normal_command@inlinefmt C2 l5:@startfmt
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:tex}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: inT\\nstill ignored}
     >SOURCEMARKS
     >macro_expansion<end;1><p:4>
     {ignorable_delimiter:}}
   {normal_text:. After.\\n}
';


$result_texis{'macro_end_call_in_ignored_inlinefmt'} = '@macro startfmt
Para @inlinefmt{tex, inT
@end macro

Para @inlinefmt{tex, inT
still ignored}. After.
';


$result_texts{'macro_end_call_in_ignored_inlinefmt'} = '
Para . After.
';

$result_errors{'macro_end_call_in_ignored_inlinefmt'} = '';

$result_nodes_list{'macro_end_call_in_ignored_inlinefmt'} = '';

$result_sections_list{'macro_end_call_in_ignored_inlinefmt'} = '';

$result_sectioning_root{'macro_end_call_in_ignored_inlinefmt'} = '';

$result_headings_list{'macro_end_call_in_ignored_inlinefmt'} = '';

1;
