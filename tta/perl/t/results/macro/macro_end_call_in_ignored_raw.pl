use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_end_call_in_ignored_raw'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@macro C4 l1
   |formal_args:A{}
   |macro_name:{startraw}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:startraw}
      {ignorable_leading_space:\\n}
    {raw:@tex\\n}
    {raw:inT\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@startraw C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   *normal_command@tex C3 l6:@startraw
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *elided_rawpreformatted C2
     {raw:inT}
     >SOURCEMARKS
     >macro_expansion<end;1><p:3>
     {raw:\\n}
    *normal_command@end C1 l7
    |text_arg:{tex}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:tex}
      {ignorable_leading_space:\\n}
';


$result_texis{'macro_end_call_in_ignored_raw'} = '@macro startraw
@tex
inT
@end macro

@tex
inT
@end tex
';


$result_texts{'macro_end_call_in_ignored_raw'} = '
';

$result_errors{'macro_end_call_in_ignored_raw'} = '';

$result_nodes_list{'macro_end_call_in_ignored_raw'} = '';

$result_sections_list{'macro_end_call_in_ignored_raw'} = '';

$result_sectioning_root{'macro_end_call_in_ignored_raw'} = '';

$result_headings_list{'macro_end_call_in_ignored_raw'} = '';

1;
