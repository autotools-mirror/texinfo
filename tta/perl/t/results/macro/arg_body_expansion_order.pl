use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'arg_body_expansion_order'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C6
   *normal_command@macro C3 l2
   |formal_args:A{}
   |macro_name:{othermacro}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:othermacro}
      {ignorable_leading_space:\\n}
    {raw:initial\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C7 l6
   |formal_args:A{arg}
   |macro_name:{redefineothermacro}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:redefineothermacro}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@unmacro othermacro\\n}
    {raw:@macro othermacro\\n}
    {raw:different\\n}
    {raw:@end macro\\n}
    {raw:\\arg\\\\n}
    *normal_command@end C1 l12
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@redefineothermacro C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:@othermacro{}}
      >{ignorable_delimiter:}}
   *normal_command@unmacro C1
    *argument C3
     {ignorable_leading_space: }
     {raw:othermacro}
     {ignorable_leading_space:\\n}
   *normal_command@macro C3 l14:@redefineothermacro
   |formal_args:A{}
   |macro_name:{othermacro}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:othermacro}
      {ignorable_leading_space:\\n}
    {raw:different\\n}
    *normal_command@end C1 l14:@redefineothermacro
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:different\\n}
   >SOURCEMARKS
   >macro_expansion<start;2>
    >*macro_call@othermacro C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;2><p:9>
   >macro_expansion<end;1><p:9>
';


$result_texis{'arg_body_expansion_order'} = '
@macro othermacro
initial
@end macro

@macro redefineothermacro {arg}
@unmacro othermacro
@macro othermacro
different
@end macro
\\arg\\
@end macro

@unmacro othermacro
@macro othermacro
different
@end macro
different
';


$result_texts{'arg_body_expansion_order'} = '

different
';

$result_errors{'arg_body_expansion_order'} = '';

$result_nodes_list{'arg_body_expansion_order'} = '';

$result_sections_list{'arg_body_expansion_order'} = '';

$result_sectioning_root{'arg_body_expansion_order'} = '';

$result_headings_list{'arg_body_expansion_order'} = '';

1;
