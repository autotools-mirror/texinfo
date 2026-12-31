use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_after_paragraph'} = '*document_root C1
 *before_node_section C4
  *preamble C2
   *normal_command@macro C4 l1
   |formal_args:A{}
   |macro_name:{mymacro}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_leading_space:\\n}
    {raw:\\n}
    {raw:after end of line\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:In text.\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >macro_expansion<start;1>
   >*macro_call@mymacro C1
    >*argument C2
     >{ignorable_delimiter:{}
     >{ignorable_delimiter:}}
  *paragraph C1
   {normal_text:after end of line\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:17>
';


$result_texis{'macro_after_paragraph'} = '@macro mymacro

after end of line
@end macro

In text.

after end of line
';


$result_texts{'macro_after_paragraph'} = '
In text.

after end of line
';

$result_errors{'macro_after_paragraph'} = '';

$result_nodes_list{'macro_after_paragraph'} = '';

$result_sections_list{'macro_after_paragraph'} = '';

$result_sectioning_root{'macro_after_paragraph'} = '';

$result_headings_list{'macro_after_paragraph'} = '';

1;
