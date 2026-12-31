use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'unpaired_backslash_in_macro_body'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C4 l1
   |formal_args:A{arg}
   |macro_name:{mymacro}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:In macro \\not arg\\n}
    {raw:not paired\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   {normal_text:In macro not arg\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   {normal_text:not paired\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:10>
';


$result_texis{'unpaired_backslash_in_macro_body'} = '@macro mymacro {arg}
In macro \\not arg
not paired
@end macro

In macro not arg
not paired
';


$result_texts{'unpaired_backslash_in_macro_body'} = '
In macro not arg
not paired
';

$result_errors{'unpaired_backslash_in_macro_body'} = '';

$result_nodes_list{'unpaired_backslash_in_macro_body'} = '';

$result_sections_list{'unpaired_backslash_in_macro_body'} = '';

$result_sectioning_root{'unpaired_backslash_in_macro_body'} = '';

$result_headings_list{'unpaired_backslash_in_macro_body'} = '';

1;
