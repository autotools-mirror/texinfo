use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'form_feeds'} = '*document_root C1
 *before_node_section C8
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{a|b}
   |macro_name:{mymacro}
    *arguments_line C3
     *argument C2
      {ignorable_leading_space: }
      {raw:mymacro}
     *argument C2
      {ignorable_delimiter:{}
      {raw:a}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:f \\a\\ n \\b\\\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{c}
   |macro_name:{oneargmacro}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:oneargmacro}
     *argument C4
      {ignorable_delimiter:{}
      {raw:c}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:g \\c\\ v\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:f arg1}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C3
     >{space_after_cmd_before_arg:  \\f}
     >*argument C3
      >{ignorable_delimiter:{}
      >{ignorable_leading_space: \\f }
      >{raw:arg1\\f}
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space:\\f }
      >{raw:arg2}
      >{ignorable_delimiter:}}
  {empty_line:\\f}
  {spaces_before_paragraph: }
  *paragraph C1
   {normal_text:n arg2\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:6>
  {empty_line:\\n}
  *paragraph C3
   {normal_text:g a}
   >SOURCEMARKS
   >macro_expansion<start;2>
    >*macro_call_line@oneargmacro C1
     >*argument C2
      >{ignorable_leading_space: \\f \\f }
      >{normal_text:a@{rgline}
   *normal_command@{
   {normal_text:rgline v\\n}
   >SOURCEMARKS
   >macro_expansion<end;2><p:8>
  {empty_line:\\n}
';


$result_texis{'form_feeds'} = '@macro mymacro{a, b}
f \\a\\ n \\b\\
@end macro

@macro oneargmacro{c}
g \\c\\ v
@end macro

f arg1 n arg2

g a@{rgline v

';


$result_texts{'form_feeds'} = '

f arg1n arg2

g a{rgline v

';

$result_errors{'form_feeds'} = '';

$result_nodes_list{'form_feeds'} = '';

$result_sections_list{'form_feeds'} = '';

$result_sectioning_root{'form_feeds'} = '';

$result_headings_list{'form_feeds'} = '';

1;
