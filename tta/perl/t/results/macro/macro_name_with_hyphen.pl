use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_name_with_hyphen'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg-one|arg2}
   |macro_name:{macro-one}
    *arguments_line C3
     *argument C3
      {ignorable_leading_space: }
      {raw:macro-one}
      {ignorable_leading_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:arg-one}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg2}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:This \\arg-one\\ and that \\arg2\\.\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:This blah and that }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@macro-one C2
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:blah}
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:@code{bli-bli}}
      >{ignorable_delimiter:}}
   *normal_command@code C1 l5:@macro-one
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:bli-bli}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:1>
';


$result_texis{'macro_name_with_hyphen'} = '@macro macro-one {arg-one, arg2}
This \\arg-one\\ and that \\arg2\\.
@end macro

This blah and that @code{bli-bli}.
';


$result_texts{'macro_name_with_hyphen'} = '
This blah and that bli-bli.
';

$result_errors{'macro_name_with_hyphen'} = '';

$result_nodes_list{'macro_name_with_hyphen'} = '';

$result_sections_list{'macro_name_with_hyphen'} = '';

$result_sectioning_root{'macro_name_with_hyphen'} = '';

$result_headings_list{'macro_name_with_hyphen'} = '';

1;
