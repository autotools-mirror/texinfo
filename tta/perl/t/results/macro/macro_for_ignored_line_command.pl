use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_for_ignored_line_command'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{pagemacro}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:pagemacro}
      {ignorable_leading_space:\\n}
    {raw:@page\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@pagemacro C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
  *normal_command@page C1
   *argument C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >macro_expansion<end;1>
    {raw:on the line}
    {ignorable_leading_space:\\n}
';


$result_texis{'macro_for_ignored_line_command'} = '@macro pagemacro
@page
@end macro

@page on the line
';


$result_texts{'macro_for_ignored_line_command'} = '

';

$result_errors{'macro_for_ignored_line_command'} = '* W l5:@pagemacro|remaining argument on @page line: on the line
 warning: remaining argument on @page line: on the line (possibly involving @pagemacro)

';

$result_nodes_list{'macro_for_ignored_line_command'} = '';

$result_sections_list{'macro_for_ignored_line_command'} = '';

$result_sectioning_root{'macro_for_ignored_line_command'} = '';

$result_headings_list{'macro_for_ignored_line_command'} = '';

1;
