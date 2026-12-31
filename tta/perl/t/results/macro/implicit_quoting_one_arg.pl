use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'implicit_quoting_one_arg'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@macro C3 l2
   |formal_args:A{a}
   |macro_name:{FIXAME}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:FIXAME}
     *argument C4
      {ignorable_delimiter:{}
      {raw:a}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@strong{FIXAME: \\a\\}\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@FIXAME C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:Many arguments, separated by commas, are processed here}
      >{ignorable_delimiter:}}
  *paragraph C2
   *normal_command@strong C1 l6:@FIXAME
   >SOURCEMARKS
   >macro_expansion<end;1>
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:FIXAME: Many arguments, separated by commas, are processed here}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'implicit_quoting_one_arg'} = '
@macro FIXAME{a}
@strong{FIXAME: \\a\\}
@end macro

@strong{FIXAME: Many arguments, separated by commas, are processed here}
';


$result_texts{'implicit_quoting_one_arg'} = '
FIXAME: Many arguments, separated by commas, are processed here
';

$result_errors{'implicit_quoting_one_arg'} = '';

$result_nodes_list{'implicit_quoting_one_arg'} = '';

$result_sections_list{'implicit_quoting_one_arg'} = '';

$result_sectioning_root{'implicit_quoting_one_arg'} = '';

$result_headings_list{'implicit_quoting_one_arg'} = '';

1;
