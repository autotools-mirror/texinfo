use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'alias_of_macro_before_macro'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@alias C1 l1
   |misc_args:A{new|mymacro}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:new = mymacro}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l3
   |formal_args:A{thearg}
   |macro_name:{mymacro}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:thearg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:||\\thearg||\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:||thearg||\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C1
    >|alias_of:{new}
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:tt}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:10>
';


$result_texis{'alias_of_macro_before_macro'} = '@alias new = mymacro

@macro mymacro {thearg}
||\\thearg||
@end macro

||thearg||
';


$result_texts{'alias_of_macro_before_macro'} = '

||thearg||
';

$result_errors{'alias_of_macro_before_macro'} = '';

$result_nodes_list{'alias_of_macro_before_macro'} = '';

$result_sections_list{'alias_of_macro_before_macro'} = '';

$result_sectioning_root{'alias_of_macro_before_macro'} = '';

$result_headings_list{'alias_of_macro_before_macro'} = '';

1;
