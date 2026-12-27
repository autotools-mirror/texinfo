use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'simple_imbricated_macro_rmacro'} = '*document_root C1
 *before_node_section C4
  *preamble C2
   *normal_command@macro C6 l1
   |formal_args:A{}
   |macro_name:{truc}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:truc}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:truc.\\n}
    {raw:@rmacro bidule {}\\n}
    {raw:bidule.\\n}
    {raw:@end rmacro\\n}
    *normal_command@end C1 l6
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C2
   {normal_text:truc.\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@truc C1
     >*brace_arg
   *normal_command@rmacro C3 l8:@truc
   |formal_args:A{}
   |macro_name:{bidule}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:bidule}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:bidule.\\n}
    *normal_command@end C1 l8:@truc
    |text_arg:{rmacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:rmacro}
      >SOURCEMARKS
      >macro_expansion<end;1><p:6>
      {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:bidule.\\n}
   >SOURCEMARKS
   >macro_expansion<start;2>
    >*rmacro_call@bidule C1
     >*brace_arg
   >macro_expansion<end;2><p:7>
';


$result_texis{'simple_imbricated_macro_rmacro'} = '@macro truc {}
truc.
@rmacro bidule {}
bidule.
@end rmacro
@end macro

truc.
@rmacro bidule {}
bidule.
@end rmacro

bidule.
';


$result_texts{'simple_imbricated_macro_rmacro'} = '
truc.

bidule.
';

$result_errors{'simple_imbricated_macro_rmacro'} = '';

$result_nodes_list{'simple_imbricated_macro_rmacro'} = '';

$result_sections_list{'simple_imbricated_macro_rmacro'} = '';

$result_sectioning_root{'simple_imbricated_macro_rmacro'} = '';

$result_headings_list{'simple_imbricated_macro_rmacro'} = '';

1;
