use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_for_verb'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{verbopen}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:verbopen}
      {ignorable_leading_space: }
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@verb{\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@verbopen C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
  *paragraph C2
   *normal_command@verb C1 l5:@verbopen
    *argument C7
     {ignorable_delimiter:{}
     >SOURCEMARKS
     >macro_expansion<end;1><p:1>
     {ignorable_delimiter:@}
     {raw: some text\\n}
     {raw:\\n}
     {raw:@code\\n}
     {ignorable_delimiter:@}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'macro_for_verb'} = '@macro verbopen {}
@verb{
@end macro

@verb{@ some text

@code
@}
';


$result_texts{'macro_for_verb'} = '
 some text

@code

';

$result_errors{'macro_for_verb'} = '';

$result_nodes_list{'macro_for_verb'} = '';

$result_sections_list{'macro_for_verb'} = '';

$result_sectioning_root{'macro_for_verb'} = '';

$result_headings_list{'macro_for_verb'} = '';

1;
