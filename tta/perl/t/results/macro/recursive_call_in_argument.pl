use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'recursive_call_in_argument'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{anorecurse}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:anorecurse}
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:a\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@anorecurse C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:@anorecurse{}}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:1>
';


$result_texis{'recursive_call_in_argument'} = '@macro anorecurse{arg}
a
@end macro

a
';


$result_texts{'recursive_call_in_argument'} = '
a
';

$result_errors{'recursive_call_in_argument'} = '';

$result_nodes_list{'recursive_call_in_argument'} = '';

$result_sections_list{'recursive_call_in_argument'} = '';

$result_sectioning_root{'recursive_call_in_argument'} = '';

$result_headings_list{'recursive_call_in_argument'} = '';

1;
