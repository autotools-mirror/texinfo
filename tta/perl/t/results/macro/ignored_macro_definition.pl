use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ignored_macro_definition'} = '*document_root C1
 *before_node_section C4
  *preamble C3
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{mymacro}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:mymacro}
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:outside\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@inlinefmt C2 l6
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:tex}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw:\\n@unmacro mymacro\\n@macro mymacro{}\\nin inlinefmt tex\\n@end macro\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:outside.\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:7>
';


$result_texis{'ignored_macro_definition'} = '@macro mymacro{}
outside
@end macro


@inlinefmt{tex,
@unmacro mymacro
@macro mymacro{}
in inlinefmt tex
@end macro
}

outside.
';


$result_texts{'ignored_macro_definition'} = '



outside.
';

$result_errors{'ignored_macro_definition'} = '';

$result_nodes_list{'ignored_macro_definition'} = '';

$result_sections_list{'ignored_macro_definition'} = '';

$result_sectioning_root{'ignored_macro_definition'} = '';

$result_headings_list{'ignored_macro_definition'} = '';

1;
