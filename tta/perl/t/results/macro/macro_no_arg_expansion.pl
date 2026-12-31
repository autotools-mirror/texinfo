use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_no_arg_expansion'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{testone}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:testone}
      {ignorable_leading_space:\\n}
    {raw:res1\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:res1 abc\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@testone C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:4>
';


$result_texis{'macro_no_arg_expansion'} = '@macro testone
res1
@end macro

res1 abc
';


$result_texts{'macro_no_arg_expansion'} = '
res1 abc
';

$result_errors{'macro_no_arg_expansion'} = '';

$result_nodes_list{'macro_no_arg_expansion'} = '';

$result_sections_list{'macro_no_arg_expansion'} = '';

$result_sectioning_root{'macro_no_arg_expansion'} = '';

$result_headings_list{'macro_no_arg_expansion'} = '';

1;
