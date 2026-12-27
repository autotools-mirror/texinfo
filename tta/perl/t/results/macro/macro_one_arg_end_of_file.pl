use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_one_arg_end_of_file'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{onearg}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:onearg}
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:Arg \\arg\\.\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:Arg .}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call_line@onearg C1
     >*line_arg
   >macro_expansion<end;1><p:5>
';


$result_texis{'macro_one_arg_end_of_file'} = '@macro onearg{arg}
Arg \\arg\\.
@end macro

Arg .';


$result_texts{'macro_one_arg_end_of_file'} = '
Arg .';

$result_errors{'macro_one_arg_end_of_file'} = '';

$result_nodes_list{'macro_one_arg_end_of_file'} = '';

$result_sections_list{'macro_one_arg_end_of_file'} = '';

$result_sectioning_root{'macro_one_arg_end_of_file'} = '';

$result_headings_list{'macro_one_arg_end_of_file'} = '';

1;
